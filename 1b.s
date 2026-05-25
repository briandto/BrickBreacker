| ====================================================================
| === Constantes et Variables globales
| ====================================================================
.section .data

| === Constantes ===
.set XMIN,87        | coordonnees des murs
.set XMAX,228       |
.set YMIN,5         |
.set YMAX,220       |

| === Variables === | en mémoire à partir de 0x00FF0000

| Variables non initialisées
| Les valeurs sont mises à jour par le code appelant
x:  ds.w 1          | coordonnee de la balle
y:  ds.w 1          |

vx: ds.w 1          | vecteur direction de la balle
vy: ds.w 1          |

| ====================================================================
| === Instructions du programme
| ====================================================================


.section .text

.include "inc/prologue.s" | <=== Ne pas supprimer

|	move.l 0x00AABBCC,%d7 | <=== point d'arret



| === DEBUT 

| Vérification du x
ifXMIN:			CMP.W	#XMIN,x		| Si x >= min on ne dépasse pas OUEST
				BGE		ifXMAX
			 	MOVE.W	#1,vx		| Rebond vers EST
				BRA 	ifYMIN

ifXMAX:			CMP.W	#XMAX,x		| Si x <= max on ne dépasse pas EST
				BLE 	ifYMIN
			 	MOVE.W	#-1,vx		| Rebond vers OUEST

				
| Vérification du y
ifYMIN:			CMP.W	#YMIN,y		| Si y >= ymin on ne dépasse pas SUD
				BGE		ifYMAX
			 	MOVE.W	#1,vy		| Rebond vers NORD
				BRA 	suite

ifYMAX:			CMP.W	#YMAX,y		| Si y <= ymax on ne dépasse pas NORD
				BLE 	suite
			 	MOVE.W	#-1,vy		| Rebond vers SUD

| Fin des vérifications
suite: 			MOVE.W #0,%D0



| === FIN
.include "inc/epilogue.s" | <=== Ne pas supprimer
	
