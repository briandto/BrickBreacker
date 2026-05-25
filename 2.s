| ====================================================================
| === Constantes et Variables globales
| ====================================================================
.section .data

| === Variables === | en mémoire à partir de 0x00FF0000

| /!\ ATTENTION : ce sont des variables non initialisées
| Les valeurs seront affectées par le programme appelant
| NE PAS MODIFIER LES VARIABLES 
 
nb_bricks: ds.w  1    | nombre elements du tableau
id_bricks: ds.w  100  | tableau de couleurs des briques (id des sprites)

| ====================================================================
| === Instructions du programme
| ====================================================================
.section .text

.include "inc/prologue.s" | <=== Ne pas supprimer

	move.l 0x00AABBCC,%d7 | <=== point arret

| === DEBUT === |


| ==================== |
| ===== PARTIE A ===== |
| ==================== |
|.debut:
|
|    lea		id_bricks, %a0		| a0 = base du tableau
|    move.w		nb_bricks, %d0		| d0 = nb_bricks
|    move.w		#3, %d1				| d1 = couleur = 3
|    move.w		#0, %d2				| d2 = i = 0
|
|
|boucle:
|
|    cmp.w 		%d2, %d0			| i == nb_bricks ?
|    beq 		fin
|
|    move.w 	%d2, %d3			| d3 = i
|    add.w 		%d3, %d3			| d3 = i * 2 (taille d’un mot)
|
|    move.w 	%d1, (%a0,%d3.w)	| id_bricks[i] = 3
|
|    addq.w		#1, %d2				| i++
|    bra 		boucle


| ==================== |
| ===== PARTIE B ===== |
| ==================== |
.debut:

    lea 		id_bricks, %a0		| a0 = base du tableau
    move.w 		nb_bricks, %d0		| d0 = nb_bricks
    move.w		#0, %d1				| d1 = couleur = 0
    move.w 		#0, %d2				| d2 = i = 0


boucle:

	| Quitte la boucle si l'index = nombre de briques
    cmp.w 		%d2, %d0			| i == nb_bricks ?
    beq 		fin

    | Prendre la brique suivante et change sa couleur
    move.w 		%d2, %d3			| d3 = i
    add.w 		%d3, %d3			| d3 = i * 2 (taille d’un mot)
    move.w 		%d1, (%a0,%d3.w)	| id_bricks[i] = 0 - 1 - 2 - 3
	
    | Repasse la couleur à 0 s'il a ateint la couleur 3 ou l'incrémente de 1
	addi.w 		#1, %d1				| d1 = d1 + 1
    cmpi		#4,	%d1				| i < 4 ?
    bne 		boucle_check
    move.w 		#0, %d1				| d1 = 0

boucle_check:
    addq.w 		#1, %d2				| i++
    bra 		boucle


fin:
    
	
| === FIN
.include "inc/epilogue.s" | <=== Ne pas supprimer
