# ASCII-ART

Afficher un dessin ASCII compressé sur l'écran 80 colonnes de l'Apple II.

| Fichier | Rôle |
|---|---|
| `ASCII-ART.S` | Routine 6502 qui décompresse et affiche le dessin |
| `ASCII-ENCODEUR.HTM` | Page web qui transforme un dessin en lignes `HEX` pour cette routine |

## ASCII-ART.S

Source assembleur au format LISA 2.5. Il faut un Apple II avec carte 80 colonnes et mémoire auxiliaire
(IIe étendu, IIc, IIgs).

Le programme passe en 80 colonnes, efface l'écran, puis affiche le dessin d'exemple `ASCII_1`. La routine écrit
directement dans la mémoire écran : colonnes paires en mémoire auxiliaire, colonnes impaires en mémoire principale.

### Utiliser la routine

`PTR` reçoit l'adresse du dessin, puis on appelle `ASCII_PRT`, une fois l'affichage 80 colonnes activé (`JSR $C300`) :

```asm
             LDA #ASCII_1      ; OCTET BAS DE L'ADRESSE
             STA PTR
             LDA /ASCII_1      ; OCTET HAUT
             STA PTR+1
             JSR ASCII_PRT
```

- `PTR` avance pendant la lecture : il faut le recharger avant chaque appel.
- A, X et Y ne sont pas conservés.
- Les interruptions sont masquées pendant l'affichage, puis l'état d'origine est rétabli.
- Page zéro utilisée : `$06` à `$0B`, `$28`, `$29`, `$87` et `$88`.

### Format des données

Les deux premiers octets donnent la position du dessin : `VTAB` (0-23), puis `HTAB` (0-79). Viennent ensuite :

| Octet | Effet |
|---|---|
| `$00` | Fin du dessin |
| `$01` à `$1F` | Ligne suivante, puis saut de N-1 colonnes depuis la marge |
| `$20` à `$7E` | Un caractère |
| `$80` à `$BF`, suivi d'un caractère | Répète ce caractère N - `$80` fois |
| `$C0` à `$FF` | Saute N - `$C0` colonnes sans rien écrire |

Ce qui dépasse la colonne 79 n'est pas écrit, et l'affichage s'arrête après la ligne 23.

## ASCII-ENCODEUR.HTM

Page autonome, à ouvrir dans un navigateur : rien à installer, aucune connexion nécessaire.

1. Coller le dessin dans le pavé de gauche.
2. Choisir le nom de l'étiquette et la position à l'écran (`VTAB`, `HTAB`).
3. Cliquer sur « Copier les lignes HEX » et coller le résultat dans le source.

Exemple de résultat :

```asm
ASCII_1:
 HEX 072C
 HEX C82C852D27C17CC35FC33C275F5F6029
```

- Les numéros autour du dessin indiquent les lignes et les colonnes de l'écran.
- La page affiche la taille obtenue et le gain : 437 caractères deviennent 239 octets pour le dessin d'exemple (45 %).
- Avec « Espaces = saut », les espaces du dessin laissent intact ce qui est déjà à l'écran. Sans cette option, les
  espaces placés après le premier caractère d'une ligne sont écrits et effacent le fond.
- Un avertissement signale les caractères non ASCII, remplacés par « ? », et ce qui dépasse de l'écran.
- La marge calculée peut différer du `HTAB` saisi : l'encodeur choisit celle qui donne le moins d'octets.
