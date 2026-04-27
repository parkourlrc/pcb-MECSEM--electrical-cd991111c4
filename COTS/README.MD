# COTS

KiCad symbols, footprints, and 3D models for off-the-shelf components
used across the MECSEM boards.

## Layout

| Path | Contents |
| --- | --- |
| `kicad-library/` | `FYDPLIB` symbol/footprint library and 3D models. See [`kicad-library/README.MD`](kicad-library/README.MD) for the per-project setup steps. |

Components that already exist in the KiCad standard library are not
duplicated here, only parts that needed to be added to `FYDPLIB`
(typically pulled in via [JLC2KiCadLib](https://github.com/TousstNicolas/JLC2KiCadLib)
using the `get_footprint.sh`/`get_footprint.bat` helpers at the
repository root).
