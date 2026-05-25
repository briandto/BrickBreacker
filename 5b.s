.section .data
| ====================================================================
| === Constantes et Variables globales
| ====================================================================

| === Variables ===   | en mémoire à partir de 0x00FF0000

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


| FCT_is_intersecting_brick
| arg No 1 : s16 ball_x  (entier.W)
| arg No 2 : s16 ball_y  (entier.W)
| arg No 3 : s16 brick_x (entier.W)
| arg No 4 : s16 brick_y (entier.W)
|
FCT_is_intersecting_brick:
    
    move.w      %d1, -(%sp)            | Sauvegarder les données des registres
    move.w      %d2, -(%sp)
    move.w      %d3, -(%sp)
    move.w      %d4, -(%sp)
    move.w      %d6, -(%sp)
    move.w      %d7, -(%sp)

    move.w      16(%sp), %d1            | d1 = ball_x
    move.w      18(%sp), %d2            | d2 = ball_y
    move.w      20(%sp), %d3            | d3 = brick_x
    move.w      22(%sp), %d4            | d4 = brick_y

resultat1:
    sub.w       #4, %d1
    move.w      %d1, -(%sp)
    move.w      %d3, -(%sp)
    move.w      #12, -(%sp)
    jsr         FCT_is_touching
    addq.l      #6, %sp 
    move.l      %d0, %d7                | d7 = resultat1

resultat2:
    move.w      %d2, -(%sp)
    move.w      %d4, -(%sp)
    move.w      #8, -(%sp)
    jsr         FCT_is_touching
    addq.l      #6, %sp
    move.l      %d0, %d6                | d6 = resultat2

conditionsa:
    move.l      #0, %d0                | Renvoie 0 par défaut

    cmp.l       #1, %d6
    bne         suiteb
    cmp.l       #1, %d7
    bne         suiteb

    move.l      #1, %d0

suiteb:
    move.w      (%sp)+, %d7           | Rétablir les données des registres
    move.w      (%sp)+, %d6
    move.w      (%sp)+, %d4
    move.w      (%sp)+, %d3
    move.w      (%sp)+, %d2
    move.w      (%sp)+, %d1
    rts



| === FIN
.include "inc/epilogue.s" | <=== Ne pas supprimer
