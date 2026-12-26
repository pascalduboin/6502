
             NLS

;
*********************************
* ASCII ART VIEW
*********************************
;
* P.DUBOIN
* 01/01/2026
*
* DECOMPRESSE
* ET AFFICHE
* UN ASCII ART
*
* MOTIF (CODAGE C) : 
*  VTAB,HTAB PUIS LES DATAS
*  $00         FIN
*  $01-$1F     LIGNE SUIVANTE, PUIS SAUTE N-1 COLONNES
*  $20-$7E     UN CARACTERE
*  $80-$BF,CAR REPETE N (= OCTET-$80) FOIS CAR
*  $C0-$FF     SAUTE N (= OCTET-$C0) COLONNES, RIEN ECRIT
*  LIGNE >= 24 : FIN DU DESSIN ; COLONNE >= 80 : RIEN ECRIT
*  LIGNES HEX PRODUITES PAR L'ENCODEUR DE WISA 2.5
;

PTR          EPZ 6
CHARBUF      EPZ 8
SAVEDY       EPZ 9
ASC_LEFT     EPZ 10
ASC_CHAR     EPZ 11
ROW          EPZ $28
COL          EPZ $29
SCREEN       EPZ $87

PAGE1        EQU $C054
PAGE2        EQU $C055

TEXT         EQU $FB39
C3ROM        EQU $C300
HOME         EQU $FC58


BEGIN:
             JSR TEXT          ; MODE TEXTE  
             JSR C3ROM         ; PASSAGE 80 COLONNES  
             JSR HOME          ; EFFACE ECRAN

             LDA #ASCII_1      ; ADRESSE ASCII_ART  
             STA PTR
             LDA /ASCII_1
             STA PTR+1

ASCII_PRT:
             PHP
             SEI
             JSR ASC_GET
             STA ROW               ; PREMIER OCTET : VTAB
             JSR ASC_GET
             STA COL               ; DEUXIEME OCTET : HTAB
             STA ASC_LEFT
             JMP ASC_LINE          ; ASC_LINE REPART SUR ASC_NXT
;
ASC_OUT      JSR PUTCHAR           ; CARACTERE ORDINAIRE
ASC_NXT      LDY #0                ; ASC_GET RECOPIE ICI
             LDA (PTR),Y
             INC PTR
             BNE >1
             INC PTR+1
^1           TAX                   ; N ET Z DE L'OCTET
             BEQ ASC_END           ; $00 : FIN
             BMI ASC_CODE          ; $80-$FF : REPETITION OU SAUT
             CMP #$20
             BCS ASC_OUT           ; $20-$7E : CARACTERE
;
             DEX                   ; $01-$1F : LIGNE SUIVANTE + SAUT N-1
             TXA
             CLC
             ADC ASC_LEFT
             STA COL
             INC ROW
ASC_LINE     LDY ROW               ; SCREEN = ADRESSE DE LA LIGNE ROW
             CPY #24
             BCS ASC_END           ; HORS ECRAN : FINI (ROW NE FAIT QUE CROITRE)
             LDA LGN_L,Y
             STA SCREEN
             LDA LGN_H,Y
             STA SCREEN+1
             BNE ASC_NXT           ; TOUJOURS PRIS ($04-$07)
ASC_END      PLP
             RTS
;
;
ASC_CODE     CMP #$C0              ; C = 1 : SAUT
             AND #$3F              ; N (AND GARDE C)
             BCC ASC_REPEAT
             CLC                   ; SAUT : COL = COL + N
             ADC COL
             STA COL
             JMP ASC_NXT
;
ASC_REPEAT   TAX                   ; N
             JSR ASC_GET
             ORA #$80              ; CARACTERE PREPARE UNE FOIS
             STA CHARBUF
             TXA
             BEQ ASC_NXT           ; N = 0 : RIEN
^0           JSR PUTCHAR2
             DEX
             BNE <0
             BEQ ASC_NXT
;
ASC_GET:
             LDY #0
             LDA (PTR),Y
             INC PTR
             BNE ASC_GETEND
             INC PTR+1
ASC_GETEND   RTS
;
PUTCHAR:                           ; A = CARACTERE ; X CONSERVE
             ORA #$80
             STA CHARBUF
PUTCHAR2     LDA COL               ; CHARBUF PRET
             CMP #80
             BCS CHAR_SKIP
             LSR A                 ; Y = COL / 2, C = COLONNE IMPAIRE
             TAY
             LDA CHARBUF
             BCS MAINCHAR
             BIT PAGE2             ; PAIRE : MEMOIRE AUXILIAIRE
MAINCHAR     STA (SCREEN),Y
             BIT PAGE1
CHAR_SKIP    INC COL
             RTS
;

*
* ASCII_1 : 13 LIGNES, 239 OCTETS
* VTAB : 7 - HTAB 42
*

ASCII_1      HEX 072A
             HEX CA2C852D27C17CC35FC33C275F5F6029
             HEX 0B7CC12F2FC23AC17CC12D27C5296FC1
             HEX 5C5C0B7CC12F2FC23AC17CC2832DC35C
             HEX 5F5F3B600B7CC12F2FC23AC17CC12D2E
             HEX 5FC67C5C605CC17C0B60852D2E5F7CC5
             HEX 5F5FC22F2FC128C15C7C0C5F2F835F5C
             HEX 5FC42F2F295F602F2FC27CC17C7C5D06
             HEX 855F5B875F5D5F5B7E7E2D5FC1282E4C
             HEX 5F2FC27C7C055B945F5D27C1605C5F2C
             HEX 2F272F07837CC12FCA837CC22C835F2C
             HEX 272E2F07837CC15CCA837C2C27865F7C
             HEX 07837CC12FCA2F7C7CC1493D3D7C7C07
             HEX 837CC15CC75F5F2F5F7C7CC25F5F7C7C
             HEX 5F5F03852D7C7C2D2F862D602D2E5F2F
             HEX 7C7C2D6F2D2D6F832D6F832D00


*
* ADRESSES HAUTES ET BASES
* DES LIGNE ECRAN
*

LGN_H        HEX 040405050606070704040505060607070404050506060707
LGN_L        HEX 008000800080008028A828A828A828A850D050D050D050D0


             END
