; --- Rook MK2 SpreadCycle Speed & Sync Test ---
; Tests X/Y from 60mm/s up to 200mm/s

G28             ; Home all axes
G90             ; Absolute positioning
G1 Z10 F600     ; Lift nozzle for safety

; Unlock your firmware's speed cap for this test
M203 X15000 Y15000 

M117 Starting SpreadCycle Stress Test...

; Loop through speeds: 60, 100, 150, 200 mm/s
while iterations < 4
    var current_speed = 0
    if iterations == 0
        set var.current_speed = 3600  ; 60 mm/s
    elif iterations == 1
        set var.current_speed = 6000  ; 100 mm/s
    elif iterations == 2
        set var.current_speed = 9000  ; 150 mm/s
    elif iterations == 3
        set var.current_speed = 12000 ; 200 mm/s

    M117 Testing {var.current_speed / 60} mm/s
    
    ; Perform 5 rapid diagonal sweeps at this speed
    while iterations < 5
        G1 X10 Y10 F{var.current_speed}
        G1 X110 Y110 F{var.current_speed}
        G1 X10 Y110 F{var.current_speed}
        G1 X110 Y10 F{var.current_speed}

G1 X60 Y60 F3000 ; Return to center
M117 Test Complete! Check for gantry racking.