#!/bin/bash
if ! command -v JLC2KiCadLib --help  &> /dev/null
then
    echo "JLC2KiCadLib needs to be installed!"
    exit 1
fi

(cd COTS/kicad-library ; JLC2KiCadLib $@ -dir ../../COTS/kicad-library -symbol_lib FYDPLIB -footprint_lib FYDPLIB.pretty)
