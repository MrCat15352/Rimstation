"""Join DreamDaemon's resolved types with source locations, donor mappings and DMI frames."""
import csv
import json
import re
from collections import defaultdict, Counter
from pathlib import Path

from atlas import atlas, OUT, ROOT

DOCS = Path('docs/shiptest_weapon_port')
SRC = ROOT.parent / 'code'
WEAR_SLOTS = [(512, 'belt'), (1024, 'back'), (16384, 'belt_mirror')]


def definitions():
    found = defaultdict(list)
    assets = defaultdict(set)
    for path in sorted(SRC.rglob("*.dm")):
        active = None
        for line, text in enumerate(path.read_text(encoding="utf-8-sig").splitlines(), 1):
            if text.startswith('/'):
                active = None
                if re.fullmatch(r"/(?:obj|datum|mob|atom)(?:/\w+)+\s*", text):
                    active = text.strip()
                    found[active].append(f"{path.as_posix()}:{line}")
            if active:
                assets[active].update(re.findall(r"'([^']+\.(?:dmi|ogg|wav))'", text))
    return found, assets


def check(row):
    if not row.get("created"):
        return []
    problems = []
    if not row.get("deleted"):
        problems.append("failed to delete")
    if "actions" in row:
        if len(row["actions"]) != len(set(row["actions"])):
            problems.append("duplicate actions")
        if not (row.get("hand1") and row.get("hand2")):
            problems.append("cannot equip both hands independently")
        if not row.get("dropdel") and not row.get("second_holder"):
            problems.append("cannot transfer")
        for key in ("insert", "load_round", "recharged", "mag_cycle", "rate_cycle", "beam_cycle"):
            if key in row and not row[key]:
                problems.append("failed " + key)
        for bit, name in WEAR_SLOTS:
            if row.get("equip"+str(bit)) == 0:
                problems.append("cannot equip " + name)

    def test(path, state, role, size=None):
        if not path or not state:
            return
        if not Path(path).is_file():
            problems.append(f"{role} file {path}")
            return
        actual, states = atlas(path)
        if size and actual != size:
            problems.append(f"{role} dimensions {actual} != {size}")
        if (state, 0) not in states:
            problems.append(f"{role} state {state}")
        elif not any(im.getbbox() for im in states[state, 0][1]) and role != 'layer':
            problems.append(f"{role} blank {state}")
    icon = row.get("icon")
    test(icon, row.get("icon_state"), "floor")
    for layer in row.get("layers", []):
        test(layer[0] or icon, layer[1], "layer")
    for side in ('left', 'right'):
        test(row.get(side+"hand_file"), row.get("inhand_icon_state"), side,
             (row.get("inhand_x_dimension"), row.get("inhand_y_dimension")))
    slots = row.get("slot_flags", 0)
    if slots:
        worn = row.get("worn_icon_state") or row.get("icon_state")
        size = (row.get("worn_x_dimension"), row.get("worn_y_dimension"))
        if row.get("worn_icon"):
            test(row["worn_icon"], worn, "worn", size)
        elif "actions" in row:
            for bit, sheet in WEAR_SLOTS:
                if slots & bit:
                    test(f"icons/mob/clothing/{sheet}.dmi", worn, sheet, size)
    return problems


def main():
    found, assets = definitions()
    rows = json.loads((OUT/'snapshot.json').read_text(encoding="utf-8-sig"))
    donor = defaultdict(list)
    with (DOCS/'WEAPON_MATRIX.csv').open(encoding='utf-8-sig') as stream:
        for entry in csv.DictReader(stream):
            donor[entry["target_equivalent"]].append(entry["type_path"])
    catalog = []
    for path, files in sorted(found.items()):
        row = rows.get(path, {})
        if "deleted" in row:
            row["deleted"] = int(bool(row["deleted"]))  # QDELETED can return a world timestamp.
        inherited = set()
        parent = path
        while parent in rows:
            inherited.update(assets[parent])
            parent = rows[parent]['parent']
        if "actions" in row:
            for bit, sheet in WEAR_SLOTS:
                if row.get("slot_flags", 0) & bit:
                    row[sheet+"_file"] = row.get("worn_icon") or f"icons/mob/clothing/{sheet}.dmi"
        for action in row.get("actions", []):
            inherited.update(assets[action])
        resources = list(row.values()) + [layer[0] for layer in row.get("layers", [])]
        for resource in resources:
            if isinstance(resource, str) and resource.endswith((".dmi", ".ogg", ".wav")):
                inherited.add(resource)
        catalog.append(dict(path=path, definitions=" | ".join(files), donor=" | ".join(donor[path]),
                            assets=" | ".join(sorted(inherited)), issues=" | ".join(check(row)), **row))
    columns = list(dict.fromkeys(key for record in catalog for key in record))
    with (DOCS/'AUDIT_INVENTORY.csv').open('w', newline='', encoding='utf-8') as stream:
        writer = csv.DictWriter(stream, columns, lineterminator='\n')
        writer.writeheader()
        for record in catalog:
            writer.writerow({k:json.dumps(v, ensure_ascii=False) if isinstance(v, (list, dict)) else v
                             for k,v in record.items()})
    print(len(found), 'types,', len(rows), 'resolved,', sum(r.get('created',0) for r in catalog), 'created')
    print('gun variants',sum(r['path'].startswith('/obj/item/gun/') and r.get('created',0) for r in catalog))
    print('missing', found.keys()-rows.keys())
    issues = Counter(r["issues"] for r in catalog if r["issues"])
    print("issues", issues)
    if issues or found.keys() - rows.keys():
        raise SystemExit(1)


if __name__ == '__main__':
    main()
