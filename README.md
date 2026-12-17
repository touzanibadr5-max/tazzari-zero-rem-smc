# BE Systèmes Énergétiques – Tazzari Zéro

Modélisation et commande de la chaîne de traction d'un quadricycle électrique (Tazzari Zéro) sous **MATLAB/Simulink**, avec la **Représentation Énergétique Macroscopique (REM)** et la **Structure Maximale de Commande (SMC)** par inversion.

> Projet réalisé dans le cadre du Master 1 ASE (Automatique et Systèmes Électriques), Université de Lille – BE SE 2026-2027.

## Objectifs

- Modéliser la chaîne de traction : batterie, hacheur 4 quadrants, MCC, réducteur, roues, châssis et environnement.
- Commander la vitesse du véhicule par inversion de la chaîne (régulateur PI pour le courant, IP pour la vitesse).
- Simuler le cycle **ECE-15** (4 × 195 s = 780 s, 4,059 km) pour 1 ou 2 passagers, sur route plate ou en pente de 10 %.
- Estimer les contraintes électriques sur les composants et quantifier les performances énergétiques.

## Structure du dépôt

| Fichier | Rôle |
|---|---|
| `init_M1_ASE_be_SE_Tazzari_Zero.m` | Paramètres du véhicule et gains des correcteurs. À lancer avant la simulation. |
| `M1_ASE_be_SE_R2018a.mdl` | Modèle Simulink (REM et commande). |
| `emr_library_2025_R2018a.mdl` | Bibliothèque de blocs REM. |
| `cycle_ECE.mat` | Cycle de vitesse ECE-15 (`CYCL.time_ECE`, `CYCL.velocity_ECE`). |
| `Rapport/` | Rapport au format Word ou PDF. |

## Utilisation

1. Ouvrir MATLAB et se placer dans le dossier du projet.
2. Lancer `init_M1_ASE_be_SE_Tazzari_Zero.m`.
3. Ouvrir `M1_ASE_be_SE_R2018a.mdl` et lancer la simulation.
4. Pour changer de cas, modifier dans le script d'initialisation :
   - la masse : 617 kg (1 passager) ou 692 kg (2 passagers) ;
   - la pente α : 0 % ou 10 %.

## Modèle et commande

- **Modèle** : batterie (source et capacité équivalente), hacheur 4 quadrants (u_h = m·u_bat), induit (L di/dt = u_h − R·i − e), MCC (e = KΩ, C = K·i), réducteur (k_red = 4,32), roue, châssis (M dv/dt = F_tr − F_res) et résistances à l'avancement.
- **Commande** : inversion de la chaîne, avec un PI de courant par compensation de pôle (Tr,i = 0,1 s) et un IP de vitesse (ξ = 1, Tr,v = 1 s). Le rapport cyclique m est saturé entre −1 et 1.

## Résultats (cycle ECE, simulation Simulink)

| | 617 kg, 0 % | 692 kg, 0 % | 617 kg, 10 % | 692 kg, 10 % |
|---|---|---|---|---|
| Courant MCC max (A) | 194 | 218 | 347 | 388,5 |
| Énergie batterie (Wh) | 330 | 376 | 1553 | 1807 |
| Consommation (Wh/km) | 81,3 | 92,6 | 382,6 | 445,2 |
| Autonomie (km) | 156 | 137 | 33 | 28,5 |
| SoC final (%) | 97,9 | 97,6 | 90,2 | 88,5 |
| Puissance utile max (kW) | 7,7 | 8,5 | 16,76 | 18,65 |

Le courant nominal de la MCC est dépassé en pente de 10 % (jusqu'à 1,55 In). Le véhicule est adapté à un usage urbain sur terrain plat, et l'autonomie annoncée de 140 km est cohérente avec les cas à plat. La vitesse de 90 km/h n'est pas atteignable : la f.é.m. dépasserait la tension batterie maximale (100,8 V), et la vitesse maximale est d'environ 78 km/h.

## Prérequis

- MATLAB / Simulink (modèles enregistrés au format R2018a)

## Auteur

Badr Touzani – M1 ASE, Université de Lille

## Licence

À préciser (usage académique)
