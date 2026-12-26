 NLS
;
; ===================================
; Apple II Soft Switch Definitions
; Updated: 06 August 2025
; ===================================
;
; KBD - JOYSTICK
;
KBD  EQU $C000 ; R - Keyboard
STROBE EQU $C010 ; Strobe (unlatch) keyboard data
SPKR EQU $C030 ; Toggle speaker
;
POMO  EQU $C061 ; Open apple (command) key data
POMF  EQU $C062 ; Closed apple (option) key data
POM3  EQU $C063
JOY1X EQU $C064 ; Etat de sortie du monostable R relié è la manette de jeux n°0 (bit 7)
JOY1Y EQU $C065 ; Etat de sortie du monostable R relié è la manette de jeux n°1 (bit 7)
JOY2X EQU $C066 ; Etat de sortie du monostable R relié è la manette de jeux n°3 (bit 7)
JOY2Y EQU $C067 ; Etat de sortie du monostable R relié è la manette de jeux n°3 (bit 7)
JOYRD EQU $C070 ; R — then read JOY1X..JOY2Y
PDLRD EQU $C070 ; Trigger paddles
;
; Memory
;
ST80OFF EQU $C000 ; W - Disable 80 column store
ST80ON  EQU $C001 ; W - Enable 80 column store
ST80ST  EQU $C018 ; R - Reads 80COL state - > 7F if 80 column store enabled
;
RDMAIN  EQU $C002 ; W - Read RAM on mainboard
RDAUX  EQU $C003 ; W - Read RAM on card
WRMAIN  EQU $C004 ; W - Write RAM on mainboard
WRAUX  EQU $C005 ; W - Write RAM on card
SETCX  EQU $C007 ; W - Set internal CX00 ROM
;
ZPMAIN  EQU $C008 ; W - Set standard zero page/stack
ZPAUX  EQU $C009 ; W - Set alternate zero page/stack
ZPRDST EQU $C016 ; R - Reads ZP State
;
C3ROMOF EQU $C00A ; W - Disable C300 slot ROM
C3ROMON EQU $C00B ; W - Enable C300 slot ROM
;
CLRALT EQU $C00E ; W - Normal lower case, flash upper case
SETALT EQU $C00F ; W - Normal/inverse lower case, no flash
;
RDLCBNK2 EQU $C011 ; R - Reads language card bank 2 - > 7F if LC bank 2 in use
RDLCRAM EQU $C012 ; R - Reads language card RAM enable - > 7F if LC is read enabled
RDRAMRD EQU $C013 ; R - Reads RAMREAD state
RDRAMWRT EQU $C014 ; R - Reads BANKWRT state
;
RDCXROM EQU $C015 ; Using external slot ROM
RDC3ROM EQU $C017 ; Using external slot C3 ROM
;
;
; Video mode
;
RDVBL EQU $C019 ; R - Reads VBL signal
RDTEXT EQU $C01A ; R - Reads text mode
RDPAGE2 EQU $C01C ; R - Reads page 1/2 status
;
CLR80 EQU $C00C ; W - Disable 80 column video
SET80 EQU $C00D ; W - Set 80 column video
ALTCHAR EQU $C01E ; R - Reads SETALTCHAR - > 7F if alt charset switched in
RD80VID EQU $C01F ; R - Reads SET80VID - > 7F if 80 column video enabled
;
TXTOFF EQU $C050 ; RW - Display graphics
TXTON EQU $C051 ; RW - Display text
TXTRD EQU $C01A ; R - Reads text mode
;
MIXOFF EQU $C052 ; RW - Mixed-mode off
MIXON EQU $C053 ; RW - Mixed-mode on
MIXRD EQU $C01B ; R - Read MIXED switch
;
PAG1ON EQU $C054 ; Page 1 on / page 2 off
PAG2ON EQU $C055 ; Page 2 on/ page 1 off
PAG2RD EQU $C01C ; R - Reads page 1/2 status
;
; Graphic
;
LORES EQU $C056 ; 1 - Hi-res mode off
HIRES EQU $C057 ; 1 - Hi-res mode on
HIRD EQU $C01D ; R - Read HIRES switch
;
SETAN0 EQU $C058 ;4-bit annunciator inputs
CLRAN0 EQU $C059
SETAN1 EQU $C05A
CLRAN1 EQU $C05B
SETAN2 EQU $C05C
CLRAN2 EQU $C05D
SETAN3 EQU $C05E
CLRAN3 EQU $C05F
;
; Cassette
;
K7OUT EQU $C020 ; R - Sortie sur cassette Envoi d'une impulsion
K7IN EQU $C060 ; R -Lecture ou entrée du signal sur cassette capté sur le bit 7
;
AN0_ON  EQU $C059 ; Annunciator 0 On
AN0_OFF EQU $C059 ; Annunciator 0 Off
AN1_ON  EQU $C05B ; Annunciator 1 On
AN1_OFF EQU $C05A ; Annunciator 1 Off
AN2_ON  EQU $C05D ; Annunciator 2 On
AN2_OFF EQU $C05C ; Annunciator 2 Off
AN3_ON  EQU $C05F ; Annunciator 3 On
AN3_OFF EQU $C05E ; Annunciator 3 Off
;
; IOU
;
IOUON  EQU $C07E ; RW - Disable IOU
IOUFF  EQU $C07F ; RW - Enable IOU
;
; Language card switches
;
BANKSEL EQU $C073 ; Bank switching selector (ramworks et compatibles)
LC_CARD EQU $C080 ;
ROMRD  EQU $C081 ; RW - Swap in D000-FFFF ROM
;  EQU $C082 ;RD ROM, WR-protect LC RAM
;
BANK2  EQU $C083 ; RW - Swap in LC bank 2
;  EQU $C084 ; Même effet que C080
;   EQU $C085 ; Même effet que C081
;   EQU $C086 ; Même effet que C082
;   EQU $C087 ; Même effet que C083
;
;   EQU $C088 ; Corn. log. de lecture seulement en MEV et éventuellement sur le banc n° 1
;   EQU $C089 ; RD ROM, WR-enable LC RAM
;   EQU $C08A ; Com. log. de sélection de la EM
;
BANK1  EQU $C08B ; RW - Swap in LC bank 1
;   EQU $C08C ; Même effet que C088
;   EQU $C08D ; Même effet que C089
;   EQU $C08E ; Même effet que C08A
;   EQU $C08F ; Même effet que C08B
;
C8ROMOF EQU $CFFF ; switch out slot C8 ROM
;
 END
