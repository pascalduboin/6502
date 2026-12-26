*---------------------------------------
* BOOT.S - DEMARRAGE RAPIDE (FAST LOAD)
* DE CATS AND MOUSE, SANS DOS
*
* 1. LA ROM DU DISK II LIT LES NPAG+1
*    PREMIERS SECTEURS DE LA PISTE 0 EN
*    $0800 (L'OCTET $0800 LUI EN DONNE LE
*    NOMBRE) PUIS SAUTE EN $0801 AVEC
*    X = SLOT*16.
* 2. LE SECTEUR 0 RECOPIE LE CHARGEUR
*    ($0900...) EN CARTE LANGAGE ($D000)
*    ET Y SAUTE.
* 3. LE CHARGEUR LIT LES PISTES 0 A 2
*    EN $0800-$2BFF (ENDPG) : PAGE $08+N
*    = N-IEME SECTEUR PHYSIQUE APRES LES
*    NPAG+1 DU DEMARRAGE, PISTE ENTIERE
*    (UN TOUR PAR PISTE). PUIS SAUT EN
*    $0800 AVEC X = SLOT*16 ET LA ROM EN
*    SERVICE.
*
* LA DISQUETTE : PISTES 0 A 2 = BOOT.S
* PUIS LE PROGRAMME (RESERVEES AU DOS
* SUR UNE DISQUETTE DOS 3.3), PISTE 17 =
* CATALOGUE DOS 3.3 VIDE : ELLE RESTE
* UTILISABLE COMME DISQUETTE DE DONNEES.
*---------------------------------------
;
* SOURCE.LISA VA DE $0800 A $298A
* (28/10/2026, UN SEUL BLOC, RWTS EN
* $1F00) : LE
* CHARGEUR LIT JUSQU'A $2BFF. A
* AUGMENTER SI LE PROGRAMME DEPASSE
* (WISA LE SIGNALE ; PISTES 0 A 2 : 44
* PAGES AU PLUS, ENDPG $34).
;
;
ENDPG        EQU $2C               ; PAGE APRES LA DERNIERE

S16          EPZ $2B               ; SLOT*16 (LAISSE PAR LA ROM)
PTR          EPZ $26               ; PAGE EN COURS
TMP          EPZ $3C
TRK          EPZ $40               ; PISTE COURANTE
LEFT         EPZ $41               ; SECTEURS ATTENDUS SUR LA PISTE
HT           EPZ $42               ; DEMI-PISTE DE LA TETE
PG0          EPZ $43               ; PAGE DU SECTEUR 0 DE LA PISTE
CNT          EPZ $44               ; COMPTEURS DE DELAI
CNT2         EPZ $45
AUXLO        EPZ $46               ; TAMPON DES 2 BITS BAS
AUXHI        EPZ $47
HDR          EPZ $48               ; CHAMP D'ADRESSE : CHK SEC TRK VOL
DONE         EPZ $50               ; 16 OCTETS : 0 A LIRE, 1 LU,
*                                  ; $FF RECOLLE OU HORS PROGRAMME
DECT         EQU $D356             ; NIBBLE -> 6 BITS (COMME LA ROM)
AUXS         EQU $D400             ; 16 TAMPONS DE 128 ($D400-$DBFF)
;
;
;
*---------------------------------------
* TRACK 00 - SECTEUR 0
* BOOT DISK
*---------------------------------------
;
;
             ORG $0800

BOOT:
             BYT NPAG+1            ; NBE DE SECTEURS LUS PAR LA ROM
ACCEPT       LDA $C08B
             LDA $C08B             ; CARTE LANGAGE : RAM BANQUE 1
             LDX #NPAG             ; PAGES DU CHARGEUR
             LDY #0
COPIE        LDA $0900,Y
CPDST        STA $D000,Y
             INY
             BNE COPIE
             INC COPIE+2
             INC CPDST+2
             DEX
             BNE COPIE
             JMP START
;
;
;
*---------------------------------------
* TRACK 00 - SECTEUR 1
* CHARGE EN $0900
* EXECUTE EN $D000
*---------------------------------------
;

             ORG $D000
             OBJ $0900
;
* LECTURE D'UN CHAMP DE DONNEES : 6 BITS
* HAUTS EN (PTR), 86 OCTETS DE 2 BITS EN
* AUXW+1. BOUCLES DE LA ROM, EN TETE POUR
* NE PAS CHEVAUCHER DEUX PAGES.
* RETOUR C=0 OK, C=1 ERREUR.
;
RDDATA       LDY #32
RD1          DEY
             BEQ RDERR
RD2          LDA $C08C,X
             BPL RD2
RD3          CMP #$D5
             BNE RD1
RD4          LDA $C08C,X
             BPL RD4
             CMP #$AA
             BNE RD3
RD5          LDA $C08C,X
             BPL RD5
             EOR #$AD              ;A = 0 : DEBUT DU CONTROLE
             BNE RD3
             LDY #$56
RD6          STY TMP
RD7          LDY $C08C,X
             BPL RD7
             EOR DECT-$80,Y
             LDY TMP
             DEY
AUXW         STA $FFFF,Y           ;TAMPON DU SECTEUR (RDSEC)
             BNE RD6
RD8          STY TMP
RD9          LDY $C08C,X
             BPL RD9
             EOR DECT-$80,Y
             LDY TMP
             STA (PTR),Y
             INY
             BNE RD8
RDA          LDY $C08C,X
             BPL RDA
             EOR DECT-$80,Y
             BNE RDERR
             CLC
             RTS
RDERR        SEC
             RTS
;
* CHAMP D'ADRESSE SUIVANT : HDR+1 =
* SECTEUR, HDR+2 = PISTE. C=1 ERREUR.
RDADR        LDA $C08C,X
             BPL RDADR
RA1          CMP #$D5
             BNE RDADR
RA2          LDA $C08C,X
             BPL RA2
             CMP #$AA
             BNE RA1
RA3          LDA $C08C,X
             BPL RA3
             CMP #$96              ;C=1 SI EGAL
             BNE RA1
             LDY #3
RA4          LDA $C08C,X
             BPL RA4
             ROL                   ;C=1 : BIT 7 DU NIBBLE
             STA TMP
RA5          LDA $C08C,X
             BPL RA5
             AND TMP
             STA HDR,Y
             DEY
             BPL RA4
             LDA HDR
             EOR HDR+1
             EOR HDR+2
             EOR HDR+3
             BNE RDERR
             LDA HDR+1
             CMP #16
             RTS
;
* DEPART
;
;
START:
             LDY #0                ;TABLE DE DECODAGE 6&2,
             LDX #3                ;CALCULEE COMME LA ROM
TB1          STX TMP
             TXA
             ASL
             BIT TMP
             BEQ TB3
             ORA TMP
             EOR #$FF
             AND #$7E
TB2          BCS TB3
             LSR
             BNE TB2
             TYA
             STA DECT,X
             INY
TB3          INX
             BPL TB1
             LDX S16
             LDA $C080,X           ;PHASES COUPEES
             LDA $C082,X
             LDA $C084,X
             LDA $C086,X
             LDA #0
             STA TRK
             STA HT
             STA PTR
PISTE        JSR TINIT
SECT         JSR RDSEC             ;LA PISTE EN UN TOUR
             DEC LEFT
             BNE SECT
             INC TRK
             LDA TRK               ;RESTE-T-IL UNE PISTE ?
             ASL
             ASL
             ASL
             ASL
             ADC #7-NPAG           ;PAGE DE SON SECTEUR 0
             CMP #ENDPG
             BCS FINI
             JSR STEP              ;RECOLLAGE PENDANT LE
             JSR STEP              ;DEPLACEMENT DE LA TETE
             JSR DELAY             ;ET LA STABILISATION
             JSR FLUSH
             JMP PISTE
FINI         JSR FLUSH
             LDA $C088,X           ;MOTEUR ARRETE
             LDA $C080,X
             LDA $C082,X
             LDA $C084,X
             LDA $C086,X
             LDY #5
FN1          LDA LANCE,Y
             STA $0200,Y
             DEY
             BPL FN1
             JMP $0200
LANCE        LDA $C082             ;COPIE EN $0200 : ROM
             JMP $0800
;
* SECTEURS A LIRE SUR LA PISTE TRK
TINIT        LDA TRK
             ASL
             ASL
             ASL
             ASL
             ADC #7-NPAG           ;C=0 (TRK < 16)
             STA PG0
             LDA #0
             STA LEFT
             LDY #15
TI1          TYA
             CLC
             ADC PG0
             LDX #$FF
             CMP #$08
             BCC TI2
             CMP #ENDPG
             BCS TI2
             LDX #0
             INC LEFT
TI2          STX DONE,Y
             DEY
             BPL TI1
             LDX S16
             RTS
;
* UN SECTEUR ATTENDU DE LA PISTE TRK
RDSEC        JSR RDADR
             BCS RDSEC
             LDA HDR+2
             CMP TRK
             BNE RDSEC
             LDY HDR+1
             LDA DONE,Y
             BNE RDSEC
             TYA
             CLC
             ADC PG0
             STA PTR+1
             TYA
             JSR AUXAD
             LDA AUXLO
             STA AUXW+1
             LDA AUXHI
             STA AUXW+2
             JSR RDDATA
             BCS RDSEC
             LDY HDR+1
             LDA #1                ;LU, A RECOLLER
             STA DONE,Y
             RTS
;
* A = SECTEUR : AUXLO/AUXHI = AUXS+A*128
AUXAD        LSR
             PHA
             LDA #0
             ROR
             STA AUXLO
             PLA
             CLC
             ADC /AUXS
             STA AUXHI
             RTS
;
* RECOLLE LES 2 BITS BAS D'UN SECTEUR LU
* (BOUCLE DE LA ROM, 9 MS). C=1 : AUCUN.
DECODE       LDY #15
DC1          LDA DONE,Y
             CMP #1
             BEQ DC2
             DEY
             BPL DC1
             SEC
             RTS
DC2          LDA #$FF
             STA DONE,Y
             TYA
             CLC
             ADC PG0
             STA PTR+1
             TYA
             JSR AUXAD
             LDA AUXLO
             STA AUXL1+1
             STA AUXL2+1
             LDA AUXHI
             STA AUXL1+2
             STA AUXL2+2
             LDY #0
DC3          LDX #$56
DC4          DEX
             BMI DC3
             LDA (PTR),Y
AUXL1        LSR $FFFF,X
             ROL
AUXL2        LSR $FFFF,X
             ROL
             STA (PTR),Y
             INY
             BNE DC4
             LDX S16
             CLC
             RTS
;
* TOUT CE QUI RESTE A RECOLLER
FLUSH        JSR DECODE
             BCC FLUSH
             RTS
;
* UNE DEMI-PISTE VERS L'INTERIEUR
STEP         INC HT
             LDA HT
             AND #3
             ASL
             ORA S16
             TAY
             LDA $C081,Y           ;PHASE SUIVANTE
             JSR DELAY
             LDA HT
             CLC
             ADC #3
             AND #3
             ASL
             ORA S16
             TAY
             LDA $C080,Y           ;PHASE PRECEDENTE
             JSR DELAY
             LDX S16
             RTS
;
* ENVIRON 27 MS : 3 FOIS UN SECTEUR A
* RECOLLER OU, A DEFAUT, 9 MS D'ATTENTE
DELAY        LDA #3
             STA CNT
DL1          JSR DECODE
             BCC DL3
             LDA #7
             STA CNT2
DL2          DEY                   ;256 X 5 CYCLES
             BNE DL2
             DEC CNT2
             BNE DL2
DL3          DEC CNT
             BNE DL1
             RTS
FIN          EQU *
;
* TAILLE DU CHARGEUR EN PAGES (EXPRESSIONS
* A DEUX TERMES : LISA CALCULE DE DROITE
* A GAUCHE)
LONG         EQU FIN+255
LONG2        EQU LONG-$D000
NPAG         EQU LONG2/256
             END
