"""Pixel ownership masks for static Rimstation gun sprites. No game files are written."""

import base64
import json
import re
from dataclasses import dataclass, field, replace
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw

from tools.dmi import Dmi

from .models import PRESETS, merge_layers, select_parts

ROOT = Path(__file__).resolve().parents[2]
ICONS = ROOT / "modular_rimstation/shiptest_weapons/icons"
VIEWS = {"world": (48, 32, 1), "left": (32, 32, 4), "right": (32, 32, 4)}
FORMAT = "rim-slicer-1"
LAYERED_FORMAT = "rim-slicer-2"


def check_name(name):
    if not isinstance(name, str) or not re.fullmatch(r"[A-Za-z0-9_]{1,64}", name):
        raise ValueError("ID должен содержать 1–64 латинских буквы, цифры или _.")
    return name


def opaque(image):
    """Binary mask, including every nonzero alpha without changing its value."""
    return image.getchannel("A").point([0] + [255] * 255)


def decode_layers(view, encoded):
    """Validate the stored RGBA bytes against the expected DMI frame size."""
    if not isinstance(encoded, list) or not 1 <= len(encoded) <= 256:
        raise ValueError("Неверное число слоёв в проекте.")
    width, height, _ = VIEWS[view]
    images = []
    for value in encoded:
        pixels = base64.b64decode(value, validate=True)
        if len(pixels) != 4 * width * height:
            raise ValueError(f"Повреждён кадр {view}.")
        images.append(Image.frombytes("RGBA", (width, height), pixels))
    return images


@dataclass
class Frame:
    source: Image.Image
    mask: Image.Image
    originals: tuple[Image.Image, ...] = ()
    initial_mask: Image.Image | None = None
    working: tuple[Image.Image, ...] = ()
    offsets: dict[int, tuple[int, int]] = field(default_factory=dict)

    @classmethod
    def from_layers(cls, originals, working=None):
        images = working or originals
        frame = cls.blank(images[0])
        frame.originals = tuple(originals)
        frame.working = tuple(images)
        for i, image in enumerate(images[1:], 1):
            frame.source.alpha_composite(image)
            frame.mask.paste(i, mask=opaque(image))
        frame.initial_mask = frame.mask.copy()
        return frame

    @classmethod
    def blank(cls, image):
        return cls(image.convert("RGBA"), Image.new("L", image.size))

    def snapshot(self):
        # Only the ownership mask is ever painted in place.
        return replace(self, mask=self.mask.copy())

    def shifted(self, index, dx, dy):
        """Move one whole layer, including the pixels hidden behind other parts."""
        if not self.originals or not index:
            raise ValueError("Выберите съёмную деталь оружия из билда.")
        if not dx and not dy:
            return self
        layer = self.edited_layer(index)
        box = layer.getbbox()
        if not box:
            raise ValueError("В этом направлении слой пуст.")
        x0, y0, x1, y1 = box
        if x0 + dx < 0 or y0 + dy < 0 or x1 + dx > layer.width or y1 + dy > layer.height:
            raise ValueError("Сдвиг за край кадра обрежет деталь.")
        count = max(len(self.working), self.mask.getextrema()[1] + 1)
        shifted = Image.new("RGBA", layer.size)
        shifted.paste(layer, (dx, dy))
        images = [shifted if i == index else self.edited_layer(i) for i in range(count)]
        moved = Frame.from_layers(self.originals, images)
        x, y = self.offsets.get(index, (0, 0))
        moved.offsets = {**self.offsets, index: (x + dx, y + dy)}
        return moved

    def assign(self, start, end, index, rectangle=False):
        draw = ImageDraw.Draw(self.mask)
        if rectangle:
            x1, x2 = sorted((start[0], end[0]))
            y1, y2 = sorted((start[1], end[1]))
            draw.rectangle((x1, y1, x2, y2), fill=index)
        else:
            draw.line([start, end], fill=index)
        self.mask.paste(0, mask=ImageChops.invert(opaque(self.source)))

    def layer(self, index, invert=False):
        if self.originals:
            if not invert:
                return self.edited_layer(index)
            result = Image.new("RGBA", self.source.size)
            count = max(len(self.working), self.mask.getextrema()[1] + 1)
            for i in range(count):
                if i != index:
                    result.alpha_composite(self.edited_layer(i))
            return result
        select = self.mask.point([255 if (i == index) != invert else 0 for i in range(256)])
        result = Image.new("RGBA", self.source.size)
        result.paste(self.source, mask=select)
        return result

    def edited_layer(self, index):
        # Hidden parts of the receiver and other layers survive outside the edit.
        result = (self.working[index].copy() if index < len(self.working)
                  else Image.new("RGBA", self.source.size))
        if self.mask == self.initial_mask:
            return result
        before = self.initial_mask.tobytes()
        for offset, owner in enumerate(self.mask.tobytes()):
            old = before[offset]
            if owner == old:
                continue
            xy = offset % result.width, offset // result.width
            if index == owner:
                result.putpixel(xy, self.source.getpixel(xy))
            elif index == old or (index > owner and result.getpixel(xy)[3]):
                # Clear the donor and any higher layer that would obscure the new owner.
                result.putpixel(xy, (0, 0, 0, 0))
        return result


def read_source(path):
    """Return state objects so the editor can distinguish repeated state names."""
    if path.suffix.lower() == ".dmi":
        atlas = Dmi.from_file(path)
        if not atlas.states:
            raise ValueError("В DMI нет состояний.")
        return atlas.states
    with Image.open(path) as image:
        if image.format != "PNG" or getattr(image, "n_frames", 1) != 1:
            raise ValueError("Нужен статичный PNG или DMI.")
        atlas = Dmi(*image.size)
        atlas.state(path.stem).frame(image.convert("RGBA"))
        return atlas.states


def frames_for(state, view):
    width, height, count = VIEWS[view]
    if state.framecount != 1 or state.movement:
        raise ValueError("Для анимации сначала сохраните один статичный кадр.")
    images = state.frames
    if view == "world" and state.dirs == 1 and images[0].size == (32, 32):
        canvas = Image.new("RGBA", (48, 32))
        canvas.paste(images[0], (8, 0))
        images = [canvas]
    if count == 4 and state.dirs == 1 and images[0].size == (128, 32):
        images = [images[0].crop((x, 0, x + 32, 32)) for x in range(0, 128, 32)]
    if len(images) != count or any(im.size != (width, height) for im in images):
        if count == 4:
            raise ValueError("Нужны четыре направления DMI 32×32 или полоса PNG 128×32 (S N E W).")
        raise ValueError("Нужен один кадр 48×32 или 32×32.")
    return [Frame.blank(image) for image in images]


def template(model, view):
    """Flatten a reference gun. The topmost visible piece owns a shared pixel."""
    atlas = Dmi.from_file(ICONS / f"parts_{view}.dmi")
    frames = [Frame.blank(image) for image in atlas.get_state(model).frames]
    for index, finish in enumerate(PRESETS[model], 1):
        part = atlas.get_state(f"{model}_{finish}")
        if len(part.frames) != len(frames):
            raise ValueError(f"Не совпадают направления у {part.name}.")
        for frame, layer in zip(frames, part.frames):
            frame.source.alpha_composite(layer)
            frame.mask.paste(index, mask=opaque(layer))
    return frames


@dataclass
class Project:
    model: str
    layers: list[str]  # mask value 1 = layers[0], 0 always denotes the receiver
    views: dict[str, list[Frame]]

    @property
    def original_count(self):
        return len(self.views["world"][0].originals)

    @classmethod
    def from_game(cls, model, selection=None):
        layers = select_parts(ICONS, model, selection)
        names = [model, *(f"{model}_{finish}" for finish in layers)]
        views = {}
        for view, (w, h, count) in VIEWS.items():
            atlas = Dmi.from_file(ICONS / f"parts_{view}.dmi")
            states = [atlas.get_state(name) for name in names]
            if (atlas.width, atlas.height) != (w, h) or any(
                    s.dirs != count or s.framecount != 1 or s.movement for s in states):
                raise ValueError(f"Неверный формат слоёв {model} в parts_{view}.dmi.")
            views[view] = [Frame.from_layers([s.frames[i] for s in states]) for i in range(count)]
        return cls(model, layers, views)

    @classmethod
    def example(cls, preset):
        views = {view: template(preset, view) for view in VIEWS}
        return cls(preset + "_demo", list(PRESETS[preset]), views)

    def apply_template(self, preset):
        """Transfer silhouette masks to matching views without copying sprite colours."""
        if self.original_count:
            raise ValueError("Для модели из билда уже загружены исходные границы.")
        if len(set(self.layers) | set(PRESETS[preset])) > 255:
            raise ValueError("Слишком много слоёв.")
        refs = {view: template(preset, view) for view in self.views}
        mapping = [0] * 256
        for i, name in enumerate(PRESETS[preset], 1):
            if name not in self.layers:
                self.layers.append(name)
            mapping[i] = self.layers.index(name) + 1
        for view, frames in self.views.items():
            for dst, ref in zip(frames, refs[view]):
                mask = ref.mask.point(mapping)
                dst.mask = ImageChops.multiply(mask, opaque(dst.source))

    def validate(self):
        check_name(self.model)
        if not isinstance(self.layers, list) or len(self.layers) > 255:
            raise ValueError("У проекта может быть до 255 съёмных деталей.")
        names = [check_name(name).lower() for name in self.layers]
        if len(set(names)) != len(names):
            raise ValueError("ID деталей должны быть уникальны.")
        if "world" not in self.views:
            raise ValueError("Сначала загрузите спрайт оружия для мира.")
        if self.original_count and (
            self.original_count > len(self.layers) + 1 or self.views.keys() != VIEWS.keys()
        ):
            raise ValueError("Неполный набор слоёв модели из билда.")
        for view, frames in self.views.items():
            w, h, dirs = VIEWS[view]
            if len(frames) != dirs:
                raise ValueError(f"Неверное число направлений для {view}.")
            for frame in frames:
                if (
                    len(frame.originals) != self.original_count
                    or not self.original_count <= len(frame.working) <= len(self.layers) + 1
                ):
                    raise ValueError("Разное число исходных слоёв в кадрах.")
                for index, offset in frame.offsets.items():
                    if not (
                        0 < index < len(frame.working)
                        and len(offset) == 2
                        and all(isinstance(n, int) for n in offset)
                    ):
                        raise ValueError("Некорректный сдвиг детали.")
                if frame.source.size != (w, h) or frame.mask.size != (w, h):
                    raise ValueError(f"Неверный размер кадра для {view}.")
                if frame.mask.getextrema()[1] > len(self.layers):
                    raise ValueError("В маске есть неизвестная деталь.")

    def save(self, path):
        self.validate()
        views = {}
        for view, frames in self.views.items():
            views[view] = []
            for frame in frames:
                images = frame.originals or (frame.source,)
                rgba = [base64.b64encode(image.tobytes()).decode("ascii") for image in images]
                entry = {"rgba": rgba if frame.originals else rgba[0], "mask": frame.mask.tobytes().hex()}
                if frame.working != frame.originals:
                    entry["working"] = [base64.b64encode(im.tobytes()).decode("ascii") for im in frame.working]
                if frame.offsets:
                    entry["offsets"] = frame.offsets
                views[view].append(entry)
        version = LAYERED_FORMAT if self.original_count else FORMAT
        data = {"format": version, "model": self.model, "layers": self.layers, "views": views}
        path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")

    @classmethod
    def load(cls, path):
        data = json.loads(path.read_text(encoding="utf-8-sig"))
        if data["format"] not in (FORMAT, LAYERED_FORMAT):
            raise ValueError("Неизвестный формат проекта.")
        layered = data["format"] == LAYERED_FORMAT
        views = {}
        for view, entries in data["views"].items():
            if view not in VIEWS:
                raise ValueError(f"Неизвестный вид оружия: {view}.")
            w, h, count = VIEWS[view]
            if len(entries) != count:
                raise ValueError(f"Неверное число кадров для {view}.")
            views[view] = []
            for entry in entries:
                images = decode_layers(view, entry["rgba"] if layered else [entry["rgba"]])
                mask = bytes.fromhex(entry["mask"])
                if len(mask) != w * h:
                    raise ValueError(f"Повреждён кадр {view}.")
                if layered:
                    working = decode_layers(view, entry["working"]) if "working" in entry else None
                    frame = Frame.from_layers(images, working)
                    frame.offsets = {int(i): tuple(xy) for i, xy in entry.get("offsets", {}).items()}
                else:
                    frame = Frame.blank(images[0])
                frame.mask = Image.frombytes("L", (w, h), mask)
                views[view].append(frame)
        project = cls(data["model"], data["layers"], views)
        project.validate()
        return project

    def export(self, target):
        """Create a new directory of standalone atlases. Never patch a live atlas."""
        self.validate()
        used = set()
        for frames in self.views.values():
            for frame in frames:
                used.update(frame.mask.tobytes())
                for i in range(self.original_count, len(frame.working)):
                    if frame.layer(i).getbbox():
                        used.add(i)
        indices = [
            i for i in range(1, len(self.layers) + 1)
            if i < self.original_count or i in used
        ]
        if not indices and not self.original_count:
            raise ValueError("Выделите хотя бы одну деталь на спрайте.")
        if not self.views["world"][0].layer(0).getbbox():
            raise ValueError("У оружия не осталось корпуса. Верните ему часть пикселей.")

        states = {0: self.model}
        states.update({i: f"{self.model}_{self.layers[i - 1]}" for i in indices})
        warnings = []
        outputs = {}
        for view, (w, h, dirs) in VIEWS.items():
            if view not in self.views:
                warnings.append(f"{view} — вид не загружен.")
                continue
            frames = self.views[view]
            if self.original_count:
                atlas = Dmi.from_file(ICONS / f"parts_{view}.dmi")
                merge_layers(atlas, states, self.original_count, frames)
            else:
                atlas = Dmi(w, h)
                for i, name in states.items():
                    state = atlas.state(name, dirs=dirs)
                    for frame in frames:
                        state.frame(frame.layer(i))
            for name in states.values():
                if not any(image.getbbox() for image in atlas.get_state(name).frames):
                    warnings.append(f"{view} — пустой слой {name}.")
            outputs[view] = atlas

        # Inventory artwork is shared between models. Only create icons for new IDs.
        items = Dmi.from_file(ICONS / "parts_items.dmi") if self.original_count else Dmi(32, 32)
        existing = {s.name.lower() for s in items.states}
        for i in indices:
            layer = outputs["world"].get_state(states[i]).frames[0]
            if i < self.original_count or not layer.getbbox():
                continue
            key = self.layers[i - 1]
            if key.lower() in existing:
                warnings.append(f"{key} — сохранена общая иконка из билда.")
                continue
            piece = layer.crop(layer.getbbox())
            if piece.width <= 32 and piece.height <= 32:
                icon = Image.new("RGBA", (32, 32))
                icon.paste(piece, ((32 - piece.width) // 2, (32 - piece.height) // 2))
                items.state(key).frame(icon)
            else:
                warnings.append(f"{key} — иконка больше 32×32, нарисуйте её отдельно.")

        target.mkdir(parents=True, exist_ok=False)
        self.save(target / "project.json")
        for view, atlas in outputs.items():
            path = target / f"parts_{view}.dmi"
            atlas.to_file(path)
            verify(path, self.views[view], states.values())
        for name in states.values():
            outputs["world"].get_state(name).frames[0].save(target / f"world_{name}.png")
        if items.states:
            items.to_file(target / "parts_items.dmi")
        return warnings


def verify(path, frames, names=None):
    """Check the actual DMI on disk, including direction order and alpha."""
    atlas = Dmi.from_file(path)
    states = [atlas.get_state(name) for name in names] if names else atlas.states
    if not states or any(len(s.frames) != len(frames) for s in states):
        raise ValueError(f"Ошибка числа кадров в {path.name}.")
    for direction, frame in enumerate(frames):
        result = states[0].frames[direction].copy()
        for state in states[1:]:
            result.alpha_composite(state.frames[direction])
        if result.tobytes() != frame.source.tobytes():
            raise ValueError(f"Сборка {path.name}, кадр {direction+1} отличается от исходника.")
