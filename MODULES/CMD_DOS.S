************************************
* *
* Recherche token commande *
* *
************************************

* In: acc = caractère ou token

SKTOKEN
 STA $46 ; sauvegarde input
 LDY #$FD ; $FD+3=0

:1 INY
 INY
 INY
 LDA COMMANDES,Y ; commande connue
 BEQ OTHER_CMD ; fin de liste

 CMP $46 ; compare avec input &
 BNE :1 ; pas le bonne. Skip token+adr pour cmd suivante

 LDA COMMANDES+2,Y ; empile adr-1 high
 PHA
 LDA COMMANDES+1,Y ; empile adr-1 low
 PHA
 JMP CHARGET ; positionne sur la suite et exécute commande

OTHER_CMD
 JMP GO_RTS ; commande inconnue. Poursuit l'analyse ailleurs.
 ; Par défaut, on ne fait rien de plus (RTS)


*--------------------------------*
* Liste des commandes RDOS 3.3 *
*--------------------------------*

DOS_CMD:
 ASC 'C'
 DA CAT-1
 DFB $B6
 DA LOAD-1
 DFB $AC
 DA RUN-1
 DFB $AB
 DA GOTO-1
 DFB $B7
 DA SAVE-1
 DFB $A8
 DA STORE-1
 DFB $A7
 DA RECALL-1
 DFB $B8
 DA DEF-1
 DFB $BA
 DA PRINT-1
 DFB $87
 DA READ-1
 DFB $80
 DA END-1
 DFB $85
 DA DEL-1
 DFB $E3
 DA LEN-1
 ASC 'D'
 DA D-1
 ASC 'S'
 DA S-1
 DFB $BF
 DA NEW-1
 DFB $D5
 DA USR-1
 BRK
;