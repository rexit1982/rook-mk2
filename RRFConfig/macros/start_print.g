; 0:/macros/start_print.g
; Expected parameters: B (Bed Temp), S (Extruder Temp), I (Idle Temp)

; Check if 'I' (Idle Temp) was passed. If not, set a local default.
var idleTemp = {(exists(param.IDLE) && param.IDLE > 0) ? param.IDLE : 150} ; Default to 150 if null/missing or 0


G90                                     ; use absolute coordinates
M83                                     ; extruder relative mode
M140 S{param.B}                         ; Start heating bed
M104 S{var.idleTemp}                    ; Pre-heat nozzle to 150 (prevents oozing during homing)
G4 S30                                  ; allow partial nozzle warmup
G28                                     ; home all axes
G29 S1                                  ; load saved bed mesh 
G1 X0 Y0 Z20 F6000                      ; Park at front-left, 10mm up
M104 S{param.S}                         ; set final nozzle temp
G0 X2 Y2 Z15 F4800                      ; Move away and ready for the purge (Safe hover)
M190 S{param.B}                         ; wait for bed temp to stabilize
M109 S{param.S}                         ; wait for nozzle temp to stabilize
G92 E0                                  ; Reset extruder position
; --- Preparation ---
G90                   ; Absolute positioning
M83                   ; Relative extrusion
; --- The Purge Line ---
G92 E0                ; Reset E
G1 X15 E5 Z0.2 F500   ; Initial heavy prime (Your G0 E5 X235 move)
G1 X25 E4 F500        ; Purge 2
G1 X35 E4 F650        ; Purge 3
G1 X45 E4 F800        ; Purge 4

; --- The Wipe ---
G1 X48 Z0.05 F8000    ; Pinch
G1 X51 Z0.2 F8000     ; Lift
G92 E0                ; Reset E for the print