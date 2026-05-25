| ====================================================================
| === Constantes et Variables globales
| ====================================================================
.section .data

.set BUTTON_UP,0x0001
.set BUTTON_DOWN,0x0002
.set BUTTON_LEFT,0x0004
.set BUTTON_RIGHT,0x0008
.set RMIN,89
.set RMAX,200

| ====================================================================
| === Instructions du programme
| ====================================================================
.section .text

.include "inc/prologue.s" | <=== Ne pas supprimer

| === DEBUT

| FCT_get_paddle_direction
| arg No 1 : pad_value (entier .W)
| valeur de retour : +1 si vers la droite, -1 si vers la gauche
FCT_get_paddle_direction:

    move.w          4(%SP), %D1             | %D1 = valeur en %A1 = pad_value

| Renvoie +1
ifRight:
    cmp.w           #BUTTON_RIGHT, %D1      | Si pad_value == BUTTON_RIGHT -> Déplacement vers la droite (renvoie +1)
    bne             ifLeft                  | Sinon -> ifLeft
    move.w          #1, %D0                 | %D0 = +1
    rts

| Renvoie -1
ifLeft:
    cmp.w           #BUTTON_LEFT, %D1       | Si pad_value == BUTTON_LEFT -> Déplacement vers la gauche (renvoie -1)
    bne             else                    | Sinon -> else
    move.w          #-1, %D0                | %D0 = -1
    rts

| Renvoie 0
else:
    move.w          #0, %D0                 | %D0 = 0
    rts                                     | Aucun bouton pressé -> Aucun déplacement


| FCT_move_paddle
| arg No 1 : paddle_x (entier .W)
| arg No 2 : pad_value  (entier .W)
| valeur de retour : nouvelle position de la raquette (abscisse)
| public int FCT_move_paddle () {
|   deplacement = FCT_get_paddle_direction(pad_value)
|   paddle_x += deplacement
| }
FCT_move_paddle:

    move.w          4(%sp), %D2                  | Récupère paddle_x = %D2
    move.w          6(%sp), %D1                  | Récupère pad_value = %D1
    
    move.w          %d1, -(%sp)                  | Empile pad_value
    jsr             FCT_get_paddle_direction     | Appel FCT_get_paddle_direction(pad_value)

    adda.l          #2, %sp                      | Nettoie la pile

    add.w           %D0, %D2                     | Déplacement de paddle_x

| Ne dépasse pas RMIN
ifBorderLeft:
	cmp.w           #RMIN, %D2                   | Si paddle_x <= RMIN -> paddle_x += 1
    bgt             ifBorderRight                | Sinon -> ifBorderRight
    add.w           #1, %D2
    bra             validX

| Ne dépasse pas RMAX
ifBorderRight:
	cmp.w          #RMAX, %D2                    | Si paddle_x >= RMAX -> paddle_x -= 1
    blt            validX                        | Sinon -> validX
    sub.w          #1, %D2
    bra            validX

| Renvoie le déplacement final
validX:
    move.w         %D2, %D0
    rts


| === FIN
.include "inc/epilogue.s" | <=== Ne pas supprimer
