| ====================================================================
| === Constantes et Variables globales
| ====================================================================
.section .data

| === Variables ===   | en mémoire à partir de 0x00FF0000

| /!\ ATTENTION : ce sont des variables non initialisées
| Les valeurs seront affectées par le programme appelant
| NE PAS MODIFIER LES VARIABLES 

nb_row: ds.w  1       | nombre de lignes de briques
nb_col: ds.w  1       | nombre de colonnes de briques

x_bricks:  ds.w  100  | tableau de coordonnees des briques (abscisse)
y_bricks:  ds.w  100  | tableau de coordonnees des briques (ordonnee)

| ====================================================================
| === Instructions du programme
| ====================================================================
.section .text

.include "inc/prologue.s" | <=== Ne pas supprimer
	
	move.l 0x00AABBCC,%d7 | <=== point arret
| === DEBUT
.debut:


| vx = 88
| vy = 30
| Boucle for y de 0 à nb_row
|		Boucle for x de 0 à nb_col
|				x_bricks[x] := vx
|				y_bricks[y] := vy
| 				vx += 16
|		vy += 8
|		vx = 88


initialisation:
	move.w 			#88, %d0 				| vx := 88
	move.w 			#30, %d1 				| vy := 30
	move.w 			#0, %d2 				| x := 0
	move.w 			#0, %d3 				| y := 0
	lea 			x_bricks, %a0
	lea 			y_bricks, %a1

boucleY:
	cmp.w 			nb_row, %d3				| Si y>=nb_row -> fin
	bge				fin

boucleX:
	cmp.w 			nb_col, %d2 			| Si x>=nb_col -> changementLigne
	bge				changementLigne
	
	move.w 			%d0, (%a0)+ 			| Ajoute x à x_bricks
	move.w 			%d1, (%a1)+ 			| Ajoute y à y_bricks
 
	add.w 			#16, %d0				| vx := vx+16
	add.w 			#1, %d2 				| x++
	bra 			boucleX

changementLigne:
	move.w 			#88, %d0				| vx := x+16
	add.w 			#8, %d1 				| vy := y+8
	add.w 			#1, %d3 				| y++
	move.w 			#0, %d2 				| x = 0
	bra 			boucleY


fin:
	

	
| === FIN
.include "inc/epilogue.s" | <=== Ne pas supprimer
