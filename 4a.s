| ====================================================================
| === Constantes et Variables globales
| ====================================================================
.section .data

.set BUTTON_UP,0x0001
.set BUTTON_DOWN,0x0002
.set BUTTON_LEFT,0x0004
.set BUTTON_RIGHT,0x0008

| ====================================================================
| === Instructions du programme
| ====================================================================
.section .text

.include "inc/prologue.s" | <=== Ne pas supprimer

| === DEBUT

| FCT_get_paddle_direction
| arg No 1 : pad_value (entier .W)
| valeur de retour : +1 si vers la droite, -1 si vers la gauche
| public int FCT_get_paddle_direction () {
| 	if (BUTTON_RIGHT) {
|		return +1;
| 	}
| 	if (BUTTON_LEFT) {
|		RETURN -1;
|	}
|	return 0;
| }
FCT_get_paddle_direction:
	| move.l 0x00AABBCC,%d7 		| <=== point d'arret

	move.w 			4(%SP), %D1				| %D1 = valeur en %A1 = pad_value

| Renvoie +1
ifRight:
	cmp.w			#BUTTON_RIGHT, %D1 		| Si pad_value == BUTTON_RIGHT -> Déplacement vers la droite (renvoie +1)
	bne 			ifLeft 					| Sinon -> ifLeft
	move.w 			#1, %D0 				| %D0 = +1
	rts

| Renvoie -1
ifLeft:
	cmp.w			#BUTTON_LEFT, %D1 		| Si pad_value == BUTTON_LEFT -> Déplacement vers la gauche (renvoie -1)
	bne 			else 					| Sinon -> else
	move.w 			#-1, %D0 				| %D0 = -1
	rts

| Renvoie 0
else:
	move.w 			#0, %D0 				| %D0 = 0
	rts 			 						| Aucun bouton pressé -> Aucun déplacement


| === FIN
.include "inc/epilogue.s" | <=== Ne pas supprimer
