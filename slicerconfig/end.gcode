END:


DISABLE_BOX_HEATER
M141 S0
M140 S0
BUFFER_MONITORING ENABLE=0
DISABLE_ALL_SENSOR
G1 E-3 F1800
G0 Z{max_layer_z + 3} F600
; Cuts and retracts filament out of the hotend (keeps the box's own
; auto-retract-on-connect routine safe across power cycles) WITHOUT the
; flush/ooze-clear steps that UNLOAD_FILAMENT used to run unconditionally
; on every print. Also saves last_used_slot so the next PRINT_START can
; skip the full purge chain if it reuses this same slot. See CUT_AND_RETRACT
; in box.cfg.
CUT_AND_RETRACT T=[current_extruder]
G0 Y270 F12000
G0 X90 Y270 F12000
{if max_layer_z < max_print_height / 2}G1 Z{max_print_height / 2 + 10} F600{else}G1 Z{min(max_print_height, max_layer_z + 3)}{endif}
M104 S0
