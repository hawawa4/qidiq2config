START:

; Homes, waits on temps, and (if a slot change is detected vs the last print)
; runs the box's full purge/cut/flush chain. See PRINT_START in gcode_macro.cfg.
PRINT_START BED=[bed_temperature_initial_layer_single] HOTEND=[nozzle_temperature_initial_layer] CHAMBER=[chamber_temperatures] EXTRUDER=[initial_no_support_extruder]
SET_PRINT_STATS_INFO TOTAL_LAYER=[total_layer_count]
M83
; Loads the requested slot; PRINT_START above already decided whether a
; full reload/purge was needed based on the last slot used (see box.cfg
; CUT_AND_RETRACT / gcode_macro.cfg PRINT_START same_slot check).
T[initial_tool]
M140 S[bed_temperature_initial_layer_single]
M104 S[nozzle_temperature_initial_layer]
M141 S[chamber_temperatures]
G4 P3000
; Priming line 1: lay down a purge/wipe strip before the first real layer.
G1 X108 Y1 F30000
G0 Z[initial_layer_print_height] F600
G0 X128 E8 F{outer_wall_volumetric_speed/(24/20) * 60}
G0 X133 E.3742 F{outer_wall_volumetric_speed/(0.3*0.5)/4 * 60}
G0 X138 E.3742 F{outer_wall_volumetric_speed/(0.3*0.5) * 60}
G0 X143 E.3742 F{outer_wall_volumetric_speed/(0.3*0.5)/4 * 60}
G0 X148 E.3742 F{outer_wall_volumetric_speed/(0.3*0.5) * 60}
G0 X153 E.3742 F{outer_wall_volumetric_speed/(0.3*0.5)/4  * 60}
G1 X154 Z-0.1
G1 X158
G1 Z1 F600
; Priming line 2: second purge/wipe strip, same pattern as above.
G1 X108 Y2.5 F30000
G0 Z[initial_layer_print_height] F600
G0 X128 E10 F{outer_wall_volumetric_speed/(24/20) * 60}
G0 X133 E.3742 F{outer_wall_volumetric_speed/(0.3*0.5)/4 * 60}
G0 X138 E.3742 F{outer_wall_volumetric_speed/(0.3*0.5) * 60}
G0 X143 E.3742 F{outer_wall_volumetric_speed/(0.3*0.5)/4 * 60}
G0 X148 E.3742 F{outer_wall_volumetric_speed/(0.3*0.5) * 60}
G0 X153 E.3742 F{outer_wall_volumetric_speed/(0.3*0.5)/4 * 60}
G1 X154 Z-0.1
G1 X158
G1 Z1 F600

