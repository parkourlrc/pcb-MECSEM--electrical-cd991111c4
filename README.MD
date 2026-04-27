# MECSEM Electrical

KiCad sources for all the PCBs in the microscope.

This repository contains only the electrical design: schematics, PCB
layouts, and KiCad symbol/footprint library.

## System overview

A Linux Mint host PC inside the chassis (powered by the in-chassis
**PicoPSU**) commands two central RP2350 controllers over USB:

* **HV Controller**: the master optics-column controller. Drives source
  bias, lenses, deflectors, the scintillator detector, raster scan, and
  the PMT readout. Bridges the floating cathode side onto USB.
* **LV Controller**: the vacuum subsystem state machine: roughing pump,
  turbopump VFD (RS-485), isolation valve, and Pirani gauge.

A battery-powered **Source (Cathode) Controller** floats at the source
filament potential and heats the tungsten filament while reading emission
current. It is bridged to the HV Controller through a custom LED/photodiode
HV optoisolator carrying a UART link.

The −6 kV source rail and +5 kV scintillator-bias rail are produced by
COTS arc-generator modules whose input power is buck-regulated by the
**Inverter5000**. Per-element setpoints (source, lenses, electrostatic deflectors)
are produced by 5 kV vacuum-tetrode (6E15P) **Amplifier5000** boards
modulating the −6 kV rail. Magnetic beam alignment and raster-scan coils
are driven by the precision transconductance boards **Beam Alignment Controller**
and **Beam Deflector Board**.

## Repository layout

| Path | Contents |
| --- | --- |
| `Base Project/` | KiCad project skeleton + design rules used as the starting point for new boards. |
| `COTS/` | Vendor KiCad libraries (`COTS/kicad-library/`). |
| `HVDC/` | Boards that touch kV-level potentials, float at HV, or otherwise sit in the HV cage (inverters, tetrode amps, optoisolator, transformer driver, source controller, HV Controller, etc.). |
| `HVDC Test Board/` | Standalone benchtop bring-up board: an OPA593 + TIP41C/TIP42C BJT-buffered linear HV amplifier driven from a TPS5430 buck network (24 V → 3V3 / 3.3VA / −5V), plus an RP2350B + STM32H723 control stack with USB hub, isolated CAN-FD, and Ethernet. Predates the split into the per-function HVDC boards and is not part of the shipping instrument. |
| `LV-Misc/` | ≤24 V chassis-rail digital and control boards (vacuum controller, beam alignment, deflector, isolation, LV power). |
| `PicoPSU/` | Custom small-form-factor PC PSU running the host computer off the 24 V chassis rail. |
| `get_footprint.sh`, `get_footprint.bat` | Helper to import JLCPCB parts into `FYDPLIB` via [JLC2KiCadLib](https://github.com/TousstNicolas/JLC2KiCadLib). |
| `export_documentation.sh` | Builds a per-board PDF combining hierarchical schematic, 2D layer view, and top/bottom/isometric 3D renders. Output goes to `schematics_pdf/`. |
| `requirements.txt` | Python deps for the helpers (`numpy`, `matplotlib`, `JLC2KiCadLib`, `img2pdf`). |

## Board catalog

| Project | Group | Function | Type/Active IC |
| --- | --- | --- | --- |
| **HV Controller** | HVDC | Master optics-column controller; raster, PMT ADC, cathode UART bridge. Lives in the HV cage but is itself a 3.3 V/5 V digital board that *commands* HV gear. | RP2350 |
| **LV Controller** | LV-Misc | Vacuum state machine (pumps, valve, Pirani, VFD over RS-485) | RP2350 |
| **Beam Alignment Controller** | LV-Misc | ±0.5 A precision transconductance amp pair for X/Y alignment | RP2350 |
| **Beam Deflector Board** | LV-Misc | Magnetic raster-scan amplifier (replaces the deprecated electrostatic path) | analog, driven by HV Controller |
| **Isolation Board** | LV-Misc | E-Stop board for DC and AC devices | passive |
| **LV Power Board** | LV-Misc | Positive or negative rail buck converter | DC-DC |
| **Source Controller** | HVDC | Floating filament heater current source + emission readout (battery powered, sits at source bias) | RP2350 |
| **Inverter5000** | HVDC | ±6 kV arc-generator buck driver with soft start and arc detection | RP2350 |
| **Sketchverter5000** | HVDC | Old iteration of the Inverter5000, analog control | analog |
| **Inverter200** | HVDC | ±200 V flyback inverter for electrostatic deflectors (deprecated after the magnetic-optics pivot) | analog |
| **Amplifier5000** | HVDC | 5 kV 6E15P vacuum-tetrode HV amp; one per optics element | analog, opto-driven grid |
| **Amplifier600**, **Amplifier200** | HVDC | Lower-voltage BJT transistor amp variants (deprecated alongside Inverter200) | analog |
| **HV Optoisolator** | HVDC | Custom LED + photodiode pair in a Delrin enclosure rated for continuous >5 kV isolation; carries both the cathode UART and the tetrode grid drive | analog optical |
| **HV Probe** | HVDC | Custom 10 kV, 1 GΩ, 1000:1 active oscilloscope probe | analog |
| **Transformer Driver** | HVDC | Drives the isolation transformer producing the 16 V rail floating at −6 kV (powers tetrode heaters + opto driver) | analog |
| **Tube Board** | HVDC | Carrier / socket PCB for the 6E15P tetrode | passive |
| **Faraday Cup** | HVDC | Beam-current measurement from Faraday cup | analog |
| **PicoPSU** | top&nbsp;level | PC PSU, powered off the 24 V chassis rail | DC-DC |
| **HVDC Test Board** | top level | Early integrated bring-up board: OPA593 HV op-amp output stage with TIP41C/TIP42C BJT push-pull buffer running off a TPS5430-based buck rail tree, AD9744 DAC drive, ADS127L01/ADS7046 feedback ADCs and a REF6025 reference. Carries an RP2350B controller plus an STM32H723 link MCU with USB 2.0 hub (FE1.1s), isolated CAN-FD (ISO1044), and Ethernet (LAN8742A + RJ45). Used to characterise the HV stage before splitting into the per-function HVDC boards; not part of the shipping instrument. | RP2350 + STM32H723 |

## KiCad setup

Everything was made in **KiCad 9.0**.

For new boards spawned from `Base Project/`, see
[`COTS/kicad-library/README.MD`](COTS/kicad-library/README.MD) for the
two paths to add to KiCad's project-specific library tables.

## Documentation export

`export_documentation.sh` builds a single multi-page PDF per board into
`schematics_pdf/<board>.pdf` containing, in order:

1. The hierarchical schematic (one page per sheet).
2. A 2D PCB layer view at 50 % per-element opacity so all copper
   (including inner layers on 4-layer boards), silkscreen, soldermask,
   paste, courtyards, board outline, and user layers are visible at
   once. Centered with a 10 mm margin on the binding axis.
3. High-quality raytraced renders of the **top**, **bottom**, and an
   **isometric** view, each scaled to the same 10 mm margin.

Pages are matched to the schematic's paper size (A3 or A4 detected
per board) so the document flows uniformly. Tunables live at the top
of the script: `PCB_LAYERS`, `PCB_ALPHA`, `PCB_MARGIN_MM`,
`RENDER_W`/`RENDER_H`. Dependencies (one-time setup):

```bash
sudo apt install kicad librsvg2-bin poppler-utils
pip install -r requirements.txt   # for img2pdf
./export_documentation.sh
```

The renders use KiCad's `--quality high` raytracer; expect the full
sweep over every board to take **one to two hours** end-to-end. Drop
to `--quality basic` while iterating on layout if you don't need
photorealistic output.

## Validation

* **DRC** is run on every board before fab. Boards
  in this repo carry several known-noise categories that we accept:
  - `silk_over_copper`, `silk_edge_clearance`, `silk_overlap`: purely
    cosmetic silkscreen reports.
  - `lib_footprint_mismatch`: diff between an instance of a footprint
    on the board and the current library copy.
  - `items_not_allowed`: typically tooling holes placed within THT footprints.
  - `courtyards_overlap`: sometimes acceptable when the courtyard is not accurate.

* **ERC is not used.** Auto-generated symbols do not pass ERC's pin-type checks.
  Verify connectivity by reading the schematic rather than by ERC.

## Pulling new components

The `get_footprint.sh` / `get_footprint.bat` wrappers around
[JLC2KiCadLib](https://github.com/TousstNicolas/JLC2KiCadLib) drop new
parts directly into `FYDPLIB` by JLCPCB part number:

```bash
./get_footprint.sh C1234567   # JLCPCB LCSC code
```

Install the Python dependency first: `pip install -r requirements.txt`.