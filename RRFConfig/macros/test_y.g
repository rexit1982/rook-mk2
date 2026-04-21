; --- Rook MK2 Fast Y-Axis Stutter Test ---

G28 X Y         ; Home X and Y first so the printer knows where it is
G90             ; Switch to Absolute Positioning
G1 Z10 F600     ; Lift the toolhead 10mm so the Dragon Burner doesn't hit the bed

M117 Starting Fast Y Test...

; The High-Speed Sweeps (F6000 = 100 mm/s)
G1 X60 Y10 F6000   ; Center X, move to the front
G1 Y110 F6000      ; Fast sweep to the back
G1 Y10 F6000       ; Fast sweep to the front
G1 Y110 F6000      ; Fast sweep to the back
G1 Y60 F6000       ; Park dead center

M117 Y-Axis Test Complete!