 NLS
;
; ===================================
; Apple II Soft Switch Definitions
; Updated: 06 August 2025
; ===================================
;
;
KBD EQU $C000 ; R - Keyboard
STROBE EQU $C010 ; Strobe (unlatch) keyboard data
SPKR EQU $C030 ; Toggle speaker
BUTN0 EQU $C061 ; Open apple (command) key data
BUTN1 EQU $C062 ; Closed apple (option) key data
PDLRD EQU $C070 ; Trigger paddles
;
; Memory
;
ST80OFF EQU $C000 ; W - Disable 80 column store
ST80ON EQU $C001 ; W - Enable 80 column store
ST80RD EQU $C018 ; R - Reads SET80COL - > 7F if 80 column store enabled
;
RDMAIN EQU $C002 ; W - Read RAM on mainboard
RDCARD EQU $C003 ; W - Read RAM on card
WRMAIN EQU $C004 ; W - Write RAM on mainboard
WRCARD EQU $C005 ; W - Write RAM on card
SETCX EQU $C007 ; W - Set internal CX00 ROM
;
ZPAUXOF EQU $C008 ; W - Set standard zero page/stack
ZPAUXON EQU $C009 ; W - Set alternate zero page/stack
C3ROMOF EQU $C00A ; W - Disable C300 slot ROM
C3ROMOM EQU $C00B ; W - Enable C300 slot ROM
;
CLRALTCH EQU $C00E ; W - Normal lower case, flash upper case
SETALTCH EQU $C00F ; W - Normal/inverse lower case, no flash
;
RDLCBNK2 EQU $C011 ; R - Reads language card bank 2 - > 7F if LC bank 2 in use
RDLCRAM EQU $C012 ; R - Reads language card RAM enable - > 7F if LC is read enabled
RDRAMRD EQU $C013 ; R - Reads RAMREAD state
RDRAMWRT EQU $C014 ; R - Reads BANKWRT state
;
RDCXROM  EQU $C015 ; using external slot ROM
RDAUXZP  EQU $C016 ; using auxilliary ZP, stack, & LC
RDC3ROM  EQU $C017 ; using external slot C3 ROM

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
PAG2OFF EQU $C054 ;  Page 2 off
PAG2ON EQU $C055 ; Page 2 on
PAG2RD EQU $C01C ; R - Reads page 1/2 status
;
; Graphic
;
HIOFF EQU $C056 ; 1 - Hi-res mode off
HION EQU $C057 ; 1 - Hi-res mode on
HIRD EQU $C01D ; R - Read HIRES switch
;
SETAN0  EQU $C058 ;4-bit annunciator inputs
CLRAN0  EQU $C059
SETAN1  EQU $C05A
CLRAN1  EQU $C05B
SETAN2  EQU $C05C
CLRAN2  EQU $C05D
SETAN3  EQU $C05E
CLRAN3  EQU $C05F
;
; Cassette
;
K7OUT EQU $C020 ; R -
K7IN EQU $C060 ; R -
;
AN0_ON EQU $C059 ; Annunciator 0 On
AN0_OFF EQU $C059 ; Annunciator 0 Off
AN1_ON EQU $C05B ; Annunciator 1 On
AN1_OFF EQU $C05A ; Annunciator 1 Off
AN2_ON EQU $C05D ; Annunciator 2 On
AN2_OFF EQU $C05C ; Annunciator 2 Off
AN3_ON EQU $C05F ; Annunciator 3 On
AN3_OFF EQU $C05E ; Annunciator 3 Off
;
; IOU
;
IOUON EQU $C07E ; RW - Disable IOU
IOUFF EQU $C07F ; RW - Enable IOU
;
; Language card switches
;
ROMIN EQU $C081 ; RW - Swap in D000-FFFF ROM
$C082 ;RD ROM, WR-protect LC RAM
;
BANK2 EQU $C083 ; RW - Swap in LC bank 2
;	$C084 ; RD LC RAM bank2, WR-protect LC RAM
; 	$C085 ; RD ROM, WR-enable LC RAM
; 	$C086 ; RD ROM, WR-protect LC RAM
; 	$C087 ; RD LC RAM bank2, WR-enable LC RAM
;
; 	$C088 ; RD LC RAM bank1, WR-protect LC RAM
; 	$C089 ; RD ROM, WR-enable LC RAM
; 	$C08A ; RD ROM, WR-protect LC RAM
;
BANK1 EQU $C08B ; RW - Swap in LC bank 1
; 	$C08C ; RD LC RAM bank1, WR-protect LC RAM
; 	$C08D ; RD ROM, WR-enable LC RAM
; 	$C08E ; RD ROM, WR-protect LC RAM
; 	$C08F ; RD LC RAM bank1, WR-enable LC RAM
;
CLRC8ROM EQU $CFFF ;switch out slot C8 ROM
;
; DISK + SLOT*16
;
PH_0OFF EQU $C080 ; Phase 0 OFF
PH_0ON EQU $C081 ; Phase 0 ON
PH_1OFF EQU $C082 ; Phase 1 OFF
PH_1ON EQU $C083 ; Phase 1 ON
PH_2OFF EQU $C084 ; Phase 2 OFF
PH_2ON EQU $C085 ; Phase 2 ON
PH_3OFF EQU $C086 ; Phase 3 OFF
PH_3ON EQU $C087 ; Phase 3 ON
DRV_OFF EQU $C088 ; Drive OFF
;
DRV_ON EQU $C089 ; Drive ON
DRIVE1 EQU $C08A ; Seledt Drive 1
DRIVE2 EQU $C08B ; SeledtDrive 2
SH_BYT EQU $C08C ; LOAD DATA
RD_BYT EQU $C08D ; RD SYNCHRO
SH_BYT EQU $C08E ; LOAD DATA
RD_PRT EQU $C08F ; Protect DATA
;
 END
