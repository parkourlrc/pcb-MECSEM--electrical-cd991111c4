# Required Interfaces

## Amplifier 5000 (done)
 - (GPIO + ADC CH) x8
 - SPI bus with high current driver

## Amplifier 600
 - SPI bus?
 - FB

## LiPo Feedback (done)
 - ADC ch

## Inverter 200 (done)
 - (4-20 mA + 2x GPIO) x2

## Amplifier 200
 - LVDS SPI x4 (fast over 2 PIO channels, slow over another bus)
 - Slow variant over separate bus, another 8 CHs? (high current driver)

## PMT interface (Done)

## Source controller (Done)
 - UART interfaces

## Peripheral Mapping
SPI1: Amp5000 + 12ch ADC + Amp600

SPI0: PMT ADC, Amp200 slow

PIO1/2: Amp200 fast

no isoUSB, just good TVS