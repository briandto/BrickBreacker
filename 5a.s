| ====================================================================
| === Constantes et Variables globales
| ====================================================================
.section .data

| ====================================================================
| === Instructions du programme
| ====================================================================
.section .text

.include "inc/prologue.s" | <=== Ne pas supprimer

| === DEBUT

| FCT_is_touching
| contexte : %d1
| arg No 1 : s16 x1      (entier.W)
| arg No 2 : s16 x2      (entier.W)
| arg No 3 : s16 seuil   (entier.W)
|
FCT_is_touching:

    move.w      %d2, -(%sp)            | Sauvegarder les données des registres
    
    move.w      10(%sp), %d2            | d2 = x1
    sub.w       8(%sp), %d2           | d2 = x1 - x2

    tst.w       %d2                | Prendre la valeur absolue de d2 si négatif
    bge         .positif
    neg.w       %d2

.positif:
    move.w      6(%sp), %d0       | d0 = seuil
    cmp.w       %d0, %d2           | d2 - d0 = |x1 - x2| - seuil
    blt         .touche            | si |x1 - x2| < seuil

    moveq       #0, %d0            | pas touché
    bra         .fin

.touche:
    moveq       #1, %d0            | touché

.fin:
    move.w      (%sp)+, %d2            | Rétablir les données des registres
    rts

| === FIN
.include "inc/epilogue.s" | <=== Ne pas supprimer
