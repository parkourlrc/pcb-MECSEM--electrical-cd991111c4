# FYDPLIB

MECSEM KiCad library used by every board in this repository.
Contains symbols, footprints, and 3D models for parts that are not in
the KiCad standard library: primarily JLCPCB / LCSC parts pulled via
[JLC2KiCadLib](https://github.com/TousstNicolas/JLC2KiCadLib) plus a
handful of hand-drawn symbols (vacuum tubes, custom mechanical parts,
etc.).

## Layout

| Path | Contents |
| --- | --- |
| `symbol/FYDPLIB.kicad_sym` | All schematic symbols. |
| `FYDPLIB.pretty/` | All footprints (`*.kicad_mod`). |
| `FYDPLIB.pretty/packages3d/` | STEP / WRL 3D models, organised by vendor where applicable. |

## Per-project setup

`Base Project/` is preconfigured. For a project copied from elsewhere,
add the library to the **project-specific** symbol and footprint tables
(KiCad → Preferences → Manage Symbol/Footprint Libraries → Project
Specific Libraries):

* Symbol library — path
  `${KIPRJMOD}/../COTS/kicad-library/symbol/FYDPLIB.kicad_sym`,
  nickname `FYDPLIB`.
* Footprint library — path
  `${KIPRJMOD}/../COTS/kicad-library/FYDPLIB.pretty`,
  nickname `FYDPLIB`.

The relative paths assume the project lives one directory below the
repository root (e.g. `HVDC/<Board>/`). For projects nested two levels
deep, add another `../`.

## Adding a new component

For JLCPCB parts the fastest path is the helper script at the repo
root, which wraps JLC2KiCadLib and drops the symbol, footprint, and
3D model straight into `FYDPLIB`:

```bash
# from the repository root
./get_footprint.sh C1234567        # Linux / macOS
get_footprint.bat C1234567         # Windows
```

`C1234567` is the LCSC part number (visible on the JLCPCB parts page).
Install the Python dependencies once with `pip install -r requirements.txt`
from the repo root.

For parts that are not on JLCPCB, draw the symbol in the KiCad symbol
editor against `FYDPLIB.kicad_sym`, draw or import the footprint into
`FYDPLIB.pretty`, and drop the 3D model into `FYDPLIB.pretty/packages3d/`.