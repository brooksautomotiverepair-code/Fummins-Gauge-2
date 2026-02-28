# Fummins Digital Cluster Agent Rules

## Screen
- Resolution: 1920x480 ultra-wide display

## Global Gauge Rules
- ALL round gauges must use an upside-down U automotive sweep.
- 0 = bottom-left
- Mid sweep = top-center
- Max = bottom-right
- No C-style arcs allowed anywhere.

## Gauge Scale Requirements
- Oil Pressure: 0–110, with 40 at mid-sweep.
- Coolant Temp: 140–245, with 200 at mid-sweep.
- Volts: 8–18, with 14 at mid-sweep.
- Fuel: 1/8 tick system:
  - Empty / Half / Full = largest ticks
  - 1/4 and 3/4 = medium ticks
  - 1/8 increments = smallest ticks

## Mapping Rules
- Support minValue, midValue, maxValue mapping.
- MidValue must visually align at top-center of sweep.

## Map Mode
- No permanent warning boxes or outlines.
- Warning lights appear only when active.
- Warning lights must include subtle background plate for visibility.
- Map surface must look clean and OEM-like.

## Camera Mode
- Reuse Map layout structure.
- Gauges remain visible while camera is shown.
- No second screen.

## Styling Architecture
- Use a central Theme or GaugeStyle file.
- All gauges read defaults from Theme.
- Angles and appearance must not be hardcoded per instance.
