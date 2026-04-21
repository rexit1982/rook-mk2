; 0:/macros/bed_mesh.g
; macro to properly generate a new height map
; Expected parameters: B (Bed Temp), S (Extruder Temp), I (Idle Temp)

M190 S60                ; Heat the bed to 60 (typical PLA temp)
G28                     ; Home all axis
G1 X60 Y60 Z5 F6000     ; move to center of the bed
G30                     ; reset absolute Z 0
G29                     ; NOW generate mesh