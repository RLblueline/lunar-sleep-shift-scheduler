# Tablet CAD

You don't need Python to print the tablet or open it in Fusion.

| File | Use it for |
| --- | --- |
| [`print/`](print/) | One STL per printed part, already in print orientation. Drop them into your slicer. |
| [`tablet.step`](tablet.step) | The full assembly, printed and bought parts together. Opens as an editable model in Fusion, Onshape or FreeCAD. |

## Printing

PETG, 0.4 mm nozzle, 6 perimeters, 25 % gyroid infill, no supports.

| STL | Qty | Notes |
| --- | --- | --- |
| `rear-shell.stl` | 1 | 240 × 138 mm: needs a bed of at least 250 × 210 mm |
| `front-bezel.stl` | 1 | Prints face down; the labels are on the bed side |
| `control-panel-overlay.stl` | 1 | Ream the hinge holes to 2.1 mm |
| `battery-door.stl`, `compute-hatch.stl` | 1 each | |
| `key-cap-ack.stl`, `key-cap-snooze.stl` | 1 each | Translucent PETG, so the ACK light shows through |
| `switch-cover-lights.stl`, `switch-cover-mode.stl` | 1 each | Black PETG, 100 % infill; ream the pin hole to 1.95 mm |
| `power-key-cap.stl` | 1 | |

Print the hinge first (overlay and one cover) to check the fit before the 10-hour shell. Parts list and assembly order: [docs/08-hardware-design.md](../docs/08-hardware-design.md).

## Editing the design

The STLs and STEP are generated from `tablet.py`, a parametric model where every dimension is a named value. `check.py` then rechecks the design rules (NASA-STD-3001 corners and guards, wall thickness, support-free printing, part clashes) and CI runs it on every push.

- **Small changes** (a tolerance, a hole size): edit the value in `tablet.py`, then run `python3 cad/check.py && python3 cad/build.py` and commit what changed in `cad/`. Needs `pip install cadquery trimesh rtree`.
- **Bigger redesigns in Fusion:** import `tablet.step`, make the change, and export new STLs into `print/`. Tell the Hardware lead, because the automatic checks only cover the Python model.
