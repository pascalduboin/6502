 NLS
;
; ================================
; RAM Address Definitions
; Updated: 2025-08-06
; ================================
;

 EQU $3F0 ; Address of the subroutine that handles
 EQU $3F1 ; requests (normally $59, $FA).
 ;
 EQU $3F2 ; Reset vector
 EQU $3F3 ; Reset vector
 EQU $3F4 ; Power-up byte (see text).
;
 EQU $3F5 ; Jump instruction to the subroutine that handles Applesoft
 EQU $3F6 ; that handles Applesoft "&" commands
 EQU $3F7 ; "&" commands (normally $4C, $58, $FF).
;
 EQU $3F8 ; Jump instruction to the subroutine
 EQU $3F9 ; that handles user(CONTROL- Y) commands.
 EQU $3FA ; (normally $4C, $58, $FF).
;
 EQU $3FB ; Jump instruction to the subroutine that handles
 EQU $3FC ; non-maskable interrupts.
 EQU $3FD ; (normally $4C, $58, $FF).
;
 EQU $3FE ; Interrupt vector
 EQU $3FF ; (address of the subroutine handles interrupt requests)
;
; Screen line address:
;
L1 EQU $0400
L2 EQU $0480
L3 EQU $0500
L4 EQU $0580
L5 EQU $0600
L6 EQU $0680
L7 EQU $0700
L8 EQU $0780
L9 EQU $0428
L0 EQU $04A8
L1 EQU $0528
L2 EQU $05A8
L3 EQU $0628
L4 EQU $06A8
L5 EQU $0728
L6 EQU $07A8
L7 EQU $0450
L8 EQU $04D0
L9 EQU $0550
L20 EQU $05D0
L21 EQU $0650
L22 EQU $06D0
L23 EQU $0750
L24 EQU $07D0
;
 END
