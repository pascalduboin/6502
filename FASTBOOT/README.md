# FASTBOOT

Démarrer un programme Apple II directement depuis la disquette, rapidement et sans DOS.

| Fichier | Rôle |
|---|---|
| `BOOT.S` | Secteur de démarrage et chargeur rapide, écrits pour le jeu CATS AND MOUSE |

Source assembleur au format LISA 2.5. Il faut un Apple II avec un lecteur Disk II (disquette de 16 secteurs par piste)
et une carte langage (64 Ko).

## Fonctionnement

1. La ROM du Disk II lit les premiers secteurs de la piste 0 en `$0800`, puis saute en `$0801`. Le premier octet de
   `BOOT.S` lui indique combien de secteurs lire.
2. Le secteur 0 recopie le chargeur dans la carte langage, en `$D000`, et y saute.
3. Le chargeur lit le programme à partir de `$0800`, sur les pistes 0 à 2, puis arrête le moteur, remet la ROM en
   service et saute en `$0800`, avec X = numéro de slot × 16.

Le chargeur est rapide parce qu'il lit chaque piste en un seul tour : il prend les secteurs dans l'ordre où ils
passent sous la tête, et termine leur décodage pendant que celle-ci se déplace vers la piste suivante.

## Adapter à un autre programme

- Le programme doit être assemblé pour s'exécuter en `$0800`.
- `ENDPG` est la page qui suit la dernière page à charger : `$2C` charge jusqu'à `$2BFF`. Il faut l'augmenter si le
  programme est plus long, jusqu'à `$34` au plus (44 pages, pistes 0 à 2).
- `NPAG`, la taille du chargeur en pages, est calculée à l'assemblage.

## Disposition de la disquette

| Pistes | Contenu |
|---|---|
| 0 à 2 | `BOOT.S`, puis le programme |
| 17 | Catalogue DOS 3.3 vide |

Le programme suit le chargeur dans l'ordre **physique** des secteurs, et non dans l'ordre logique du DOS 3.3.
Comme les pistes 0 à 2 sont celles que le DOS se réserve, la disquette reste utilisable comme disquette de données.
