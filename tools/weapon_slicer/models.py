"""Available layer combinations in the game's parts_* atlases."""

from tools.dmi import Dmi

# First choice is the default. Order matches rim_gun_build/layers().
PROFILES = {
    "skm": {
        "Приклад": ("factory", "skeleton", "polymer"),
        "Рукоять": ("grip", "gripAlt"),
        "Ствол": ("barrel", "barrelAlt"),
        "Затвор": ("bolt", "boltAlt"),
        "Магазин": ("plain", "curved", "drum"),
        "Прицел": ("", "short", "long"),
        "Обвес": ("", "light"),
        "Сошки": ("bipod_shut", "bipod_open"),
        "Опора": ("", "support"),
    },
    "pistol": {
        "Ствол": ("tube", "tubeAlt"),
        "Затвор": ("slide", "slideAlt"),
        "Накладки": ("brown", "grey"),
        "Магазин": ("flush", "orange"),
        "Обвес": ("", "quiet", "lamp"),
    },
    "e80": {
        "Приклад": ("tail", "tailAlt"),
        "Рукоять": ("egrip", "egripAlt"),
        "Контроллер": ("control", "controlAlt"),
        "Ячейка": ("cell", "cellAlt"),
        "Излучатель": ("blue", "red", "gold"),
        "Прицел": ("", "short", "long"),
    },
}


# Only the LMG has a built-in bipod. It isn't part of the base SKM template.
PRESETS = {
    model: tuple(
        choices[0] for choices in profile.values()
        if choices[0] and choices[0] != "bipod_shut"
    )
    for model, profile in PROFILES.items()
}


def catalog(icons):
    """Use exact state names: skm, skm_inteq and skm_inteqsmg share prefixes."""
    states = [s.name for s in Dmi.from_file(icons / "parts_world.dmi").states]
    available = set(states)
    models = {}
    for model in states:
        if not model:
            continue
        for family, profile in PROFILES.items():
            if not all(f"{model}_{name}" in available for name in PRESETS[family]):
                continue
            slots = {}
            for label, choices in profile.items():
                if label == "Приклад":
                    choices = (*choices, *(name + "_folded" for name in choices))
                names = [name for name in choices if not name or f"{model}_{name}" in available]
                if any(names):
                    slots[label] = names if "" in names else [*names, ""]
            models[model] = slots
            break
    return models


def select_parts(icons, model, selection=None):
    slots = list(catalog(icons)[model].values())
    if selection is None:
        selection = [choices[0] for choices in slots]
    if len(selection) != len(slots) or any(part not in options for part, options in zip(selection, slots)):
        raise ValueError("Неизвестная комбинация деталей.")
    return [part for part in selection if part]


def merge_layers(atlas, states, original_count, frames):
    """Apply visible edits to an in-memory copy. Reject stale changes and ID collisions."""
    names = {s.name.lower() for s in atlas.states}
    for i, name in states.items():
        images = [frame.layer(i) for frame in frames]
        if i < original_count:
            state = atlas.get_state(name)
            if len(state.frames) != len(images):
                raise ValueError(f"Изменилось число направлений {name}. Откройте модель заново.")
            for n, image in enumerate(images):
                original = frames[n].originals[i]
                if state.frames[n].tobytes() not in (original.tobytes(), image.tobytes()):
                    raise ValueError(f"Слой {name} изменился в билде. Откройте модель заново.")
            state.frames = images
        else:
            if name.lower() in names:
                raise ValueError(f"Состояние {name} уже существует. Задайте другой ID новой области.")
            names.add(name.lower())
            state = atlas.state(name, dirs=len(frames))
            for image in images:
                state.frame(image)
