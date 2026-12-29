"""Run with python -m unittest tools.weapon_slicer.test_slicer."""

import json
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase

from PIL import Image

from tools.dmi import Dmi

from .core import ICONS, PRESETS, VIEWS, Frame, Project, frames_for, read_source, verify
from .models import catalog


class SlicerTests(TestCase):
    def setUp(self):
        temp = TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.folder = Path(temp.name)

    def test_examples_are_complete_and_reconstruct_all_nine_views(self):
        for preset, finishes in PRESETS.items():
            with self.subTest(preset=preset):
                project = Project.example(preset)
                folder = self.folder / preset
                self.assertEqual(project.export(folder), [])
                for view, (w, h, dirs) in VIEWS.items():
                    atlas = Dmi.from_file(folder / f"parts_{view}.dmi")
                    self.assertEqual((atlas.width, atlas.height), (w, h))
                    self.assertEqual([s.name for s in atlas.states], [
                        project.model, *(f"{project.model}_{name}" for name in finishes)])
                    original = Dmi.from_file(ICONS / f"parts_{view}.dmi")
                    for n in range(dirs):
                        expected = original.get_state(preset).frames[n].copy()
                        for finish in finishes:
                            expected.alpha_composite(original.get_state(f"{preset}_{finish}").frames[n])
                        actual = Image.new("RGBA", (w, h))
                        for state in atlas.states:
                            self.assertEqual((state.dirs, state.framecount), (dirs, 1))
                            actual.alpha_composite(state.frames[n])
                        self.assertEqual(actual.tobytes(), expected.tobytes())
                icons = Dmi.from_file(folder / "parts_items.dmi")
                self.assertEqual([s.name for s in icons.states], list(finishes))
                self.assertEqual((icons.width, icons.height), (32, 32))

    def test_import_real_unsliced_skm_and_reopen_project(self):
        inputs = {"world": "field_weapons_48", "left": "field_left_32", "right": "field_right_32"}
        project = Project("sample", [], {})
        for view, name in inputs.items():
            states = read_source(ICONS / f"{name}.dmi")
            project.views[view] = frames_for(next(s for s in states if s.name == "skm"), view)
        project.apply_template("skm")
        project.save(self.folder / "skm.json")
        restored = Project.load(self.folder / "skm.json")
        for view in inputs:
            for src, dst in zip(project.views[view], restored.views[view]):
                self.assertEqual(src.source.tobytes(), dst.source.tobytes())
                self.assertEqual(src.mask.tobytes(), dst.mask.tobytes())
        output = self.folder / "out"
        restored.export(output)
        for view in inputs:
            verify(output / f"parts_{view}.dmi", project.views[view])
        with self.assertRaises(FileExistsError):
            restored.export(output)

    def test_replace_erase_and_partial_alpha(self):
        sprite = Image.new("RGBA", (48, 32), (9, 7, 4, 0))
        for x in range(3, 9):
            sprite.putpixel((x, 7), (91, 70, 33, 120))
        frame = Frame.blank(sprite)
        frame.assign((7, 8), (2, 6), 1, rectangle=True)
        self.assertEqual(frame.mask.tobytes().count(1), 5)
        frame.assign((5, 7), (7, 7), 2)
        frame.assign((6, 7), (6, 7), 0)
        self.assertEqual([frame.mask.getpixel((x, 7)) for x in range(3, 9)], [1, 1, 2, 0, 2, 0])
        self.assertEqual(frame.layer(2, invert=True).getpixel((5, 7))[3], 0)
        self.assertEqual(frame.layer(1).getpixel((4, 7)), (91, 70, 33, 120))
        project = Project("test", ["grip", "bolt", "unused"], {"world": [frame]})
        output = self.folder / "out"
        self.assertEqual(len(project.export(output)), 2)
        self.assertFalse((output / "parts_left.dmi").exists())
        self.assertFalse((output / "world_test_unused.png").exists())
        verify(output / "parts_world.dmi", [frame])

    def test_png_padding_and_direction_order(self):
        image = Image.new("RGBA", (128, 32))
        for n in range(4):
            image.putpixel((32*n, 7), (n, 16, 28, 255))
        image.save(self.folder / "strip.png")
        state, = read_source(self.folder / "strip.png")
        frames = frames_for(state, "left")
        self.assertEqual([f.source.getpixel((0, 7))[0] for f in frames], list(range(4)))
        image.crop((0, 0, 32, 32)).save(self.folder / "small.png")
        state, = read_source(self.folder / "small.png")
        self.assertEqual(frames_for(state, "world")[0].source.getbbox(), (8, 7, 9, 8))
        with self.assertRaises(ValueError):
            frames_for(state, "right")

    def test_invalid_names_and_broken_masks(self):
        project = Project.example("e80")
        path = self.folder / "input.json"
        project.save(path)
        data = json.loads(path.read_text())
        data["views"]["world"][0]["mask"] = "ff" * (48*32)
        path.write_text(json.dumps(data))
        with self.assertRaises(ValueError):
            Project.load(path)
        for model in ("../broken", "", "a/b"):
            project.model = model
            with self.assertRaises(ValueError):
                project.export(self.folder / "out")
        self.assertFalse((self.folder / "out").exists())

    def test_rejects_corrupted_layers_in_saved_projects(self):
        path = self.folder / "layers.json"
        Project.from_game("pistol").save(path)
        saved = path.read_text(encoding="utf-8")
        for key in ("rgba", "working"):
            for invalid in ([], ["AA=="]):
                with self.subTest(key=key, invalid=invalid):
                    data = json.loads(saved)
                    data["views"]["right"][0][key] = invalid
                    path.write_text(json.dumps(data), encoding="utf-8")
                    with self.assertRaises(ValueError):
                        Project.load(path)

    def test_animation_and_damaged_output_fail(self):
        state = Dmi(48, 32).state("movement")
        state.frame(Image.new("RGBA", (48, 32)))
        state.frame(Image.new("RGBA", (48, 32)))
        with self.assertRaises(ValueError):
            frames_for(state, "world")
        project = Project.example("pistol")
        output = self.folder / "out"
        project.export(output)
        file = output / "parts_right.dmi"
        atlas = Dmi.from_file(file)
        atlas.default_state.frames[1].putpixel((0, 0), (125, 0, 0, 255))
        atlas.to_file(file)
        with self.assertRaisesRegex(ValueError, "parts_right.dmi"):
            verify(file, project.views["right"])

    def test_load_build_models_and_optional_layers(self):
        available = catalog(ICONS)
        self.assertTrue({"pistol", "skm", "skm_inteq", "skm_pirate", "skm_lmg",
                         "skm_carbine", "skm_inteqsmg", "e80"}.issubset(available))
        for model in available:
            with self.subTest(model=model):
                project = Project.from_game(model)
                self.assertEqual(sum(map(len, project.views.values())), 9)
                self.assertGreater(project.original_count, 1)
        parts = ["factory_folded", "gripAlt", "barrel", "bolt", "drum", "long", "light", ""]
        carbine = Project.from_game("skm_carbine", parts)
        self.assertEqual(carbine.layers, parts[:-1])
        self.assertNotIn("factory_folded", available["skm"]["Приклад"])
        with self.assertRaises(ValueError):
            Project.from_game("skm", parts)

    def test_unmodified_project_preserves_every_frame_including_overlaps(self):
        project = Project.from_game("pistol")
        path = self.folder / "project.json"
        project.save(path)
        restored = Project.load(path)
        target = self.folder / "copy"
        self.assertEqual(restored.export(target), [])
        for view in (*VIEWS, "items"):
            filename = f"parts_{view}.dmi"
            original = Dmi.from_file(ICONS / filename)
            exported = Dmi.from_file(target / filename)
            self.assertEqual(original._assemble_comment(), exported._assemble_comment())
            for a, b in zip(original.states, exported.states):
                self.assertEqual([i.tobytes() for i in a.frames], [i.tobytes() for i in b.frames])

    def test_reassign_boundary_and_show_underlying_layer(self):
        project = Project.from_game("pistol")
        frame = project.views["world"][0]
        grip = project.layers.index("brown") + 1
        underneath = frame.layer(grip, invert=True)
        point = next((x, y) for x in range(48) for y in range(32)
                     if frame.mask.getpixel((x, y)) == grip and frame.originals[0].getpixel((x, y))[3])
        self.assertEqual(underneath.getpixel(point), frame.originals[0].getpixel(point))
        frame.assign(point, point, 0)
        self.assertEqual(frame.layer(grip).getpixel(point)[3], 0)
        self.assertEqual(frame.layer(0).getpixel(point), frame.source.getpixel(point))
        project.export(self.folder / "edited")
        frame.assign(point, point, grip)
        for i, original in enumerate(frame.originals):
            self.assertEqual(frame.layer(i).tobytes(), original.tobytes())

    def test_extra_area_survives_reload_and_does_not_change_unselected_variants(self):
        project = Project.from_game("e80")
        project.layers.append("panel")
        frame = project.views["world"][0]
        frame.assign((3, 11), (6, 12), len(project.layers), rectangle=True)
        frame = project.views["right"][2]
        pixel = next((x, y) for x in range(32) for y in range(32) if frame.mask.getpixel((x, y)) == 1)
        frame.assign(pixel, pixel, len(project.layers))
        path = self.folder / "edited.json"
        project.save(path)
        target = self.folder / "edit"
        loaded = Project.load(path)
        self.assertIn("left — пустой слой e80_panel.", loaded.export(target))
        for view in VIEWS:
            filename = f"parts_{view}.dmi"
            before = Dmi.from_file(ICONS / filename)
            after = Dmi.from_file(target / filename)
            for state in before.states:
                if state.name == "e80_tail" and view in ("world", "right"):
                    continue
                self.assertEqual([f.tobytes() for f in state.frames],
                                 [f.tobytes() for f in after.get_state(state.name).frames])
            panel = after.get_state("e80_panel")
            self.assertEqual(panel.dirs, VIEWS[view][2])
            if view == "right":
                self.assertEqual([bool(im.getbbox()) for im in panel.frames], [False, False, True, False])
        self.assertTrue(Dmi.from_file(target / "parts_items.dmi").get_state("panel").frames[0].getbbox())

    def test_reject_collision_or_stale_changes_before_export(self):
        project = Project.from_game("e80")
        project.layers.append("tailAlt")
        frame = project.views["world"][0]
        frame.assign((5, 12), (5, 12), len(project.layers))
        target = self.folder / "conflict"
        with self.assertRaisesRegex(ValueError, "уже существует"):
            project.export(target)
        project.layers[-1] = "custom"
        frame.originals[1].putpixel((5, 12), (90, 64, 3, 255))
        with self.assertRaisesRegex(ValueError, "изменился"):
            project.export(target)
        self.assertFalse(target.exists())

    def test_move_attachment_and_keep_independent_directions_after_reload(self):
        project = Project.from_game("skm", ["factory", "grip", "barrel", "bolt", "plain",
                                           "long", "light", ""])
        i = project.layers.index("light") + 1
        world = project.views["world"][0]
        prior = world.layer(i).getbbox()
        project.views["world"][0] = world.shifted(i, 2, 1)
        project.views["left"][3] = project.views["left"][3].shifted(i, 0, -1)
        project.save(self.folder / "light.json")
        restored = Project.load(self.folder / "light.json")
        frame = restored.views["world"][0]
        self.assertEqual(frame.offsets[i], (2, 1))
        self.assertEqual(frame.shifted(i, -2, -1).source.tobytes(), world.source.tobytes())
        self.assertEqual(frame.layer(i, invert=True).tobytes(), world.layer(i, invert=True).tobytes())
        out = self.folder / "result"
        restored.export(out)
        for view in VIEWS:
            before = Dmi.from_file(ICONS / f"parts_{view}.dmi")
            after = Dmi.from_file(out / f"parts_{view}.dmi")
            for state in before.states:
                for n, image in enumerate(state.frames):
                    result = after.get_state(state.name).frames[n]
                    if state.name == "skm_light" and view == "world":
                        x, y, right, bottom = prior
                        self.assertEqual(result.getbbox(), (x+2, y+1, right+2, bottom+1))
                    elif state.name == "skm_light" and view == "left" and n == 3:
                        self.assertEqual(result.getbbox()[1], image.getbbox()[1]-1)
                    else:
                        self.assertEqual(result.tobytes(), image.tobytes())

    def test_moves_reject_clipping_and_preserve_boundary_edits(self):
        project = Project.from_game("pistol", ["tube", "slide", "brown", "flush", "quiet"])
        frame = project.views["world"][0]
        snapshot = frame.snapshot()
        with self.assertRaisesRegex(ValueError, "за край"):
            frame.shifted(5, 1, 0)
        self.assertEqual(frame.source.tobytes(), snapshot.source.tobytes())
        xy = next((x, y) for x in range(48) for y in range(32) if frame.mask.getpixel((x, y)) == 3)
        frame.assign(xy, xy, 0)
        moved = frame.shifted(5, -2, 0)
        self.assertEqual(moved.layer(3).getpixel(xy)[3], 0)
        self.assertEqual(snapshot.mask.getpixel(xy), 3)
        self.assertEqual(moved.layer(0).getpixel(xy), frame.source.getpixel(xy))
        project.views["world"][0] = moved
        project.export(self.folder / "out")
