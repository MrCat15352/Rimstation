"""Run with python -m tools.weapon_slicer from the repository root."""

import argparse
from pathlib import Path

from .core import PRESETS, Project


def main():
    parser = argparse.ArgumentParser(description="Rimstation · Нарезка спрайтов оружия")
    src = parser.add_mutually_exclusive_group()
    src.add_argument("--example", choices=PRESETS, default="skm", help="пример из атласов билда")
    src.add_argument("--project", type=Path, help="сохранённый проект JSON")
    src.add_argument("--model", help="модель из игровых DMI, например pistol, skm или e80")
    parser.add_argument("--export", type=Path, help="создать новый каталог с DMI без запуска окна")
    args = parser.parse_args()
    try:
        if args.model:
            project = Project.from_game(args.model)
        elif args.project:
            project = Project.load(args.project)
        else:
            project = Project.example(args.example)
        if not args.export:
            from .editor import run
            run(project)
            return
        for warning in project.export(args.export):
            print(warning)
        print(f"{args.export} — проверено кадров: {sum(map(len, project.views.values()))}")
    except (OSError, ValueError, KeyError, TypeError) as error:
        parser.error(str(error))


if __name__ == "__main__":
    main()
