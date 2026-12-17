%% init_BE_SE_Tazzari_Zero
% Bureau d'Etude de Systèmes Energétiques
% Master 1 ASE - Université de Lille

% Programme d'initialisation pour les paramètres de la Tazzari Zéro
% Programme réalisé par Prénoms NOMS le JJ/MM/AAAA
% Dernière modification effectuée par Prénoms NOMs le JJ/MM/AAAA

%% RAZ
clear all; clc;

%% Cycle ECE
load cycle_ECE;

%% Batteries Li-ion
BAT.Q_bat = 160;                             % Capacité de stockage d'une batterie (Ah)
BAT.U_cell_nom = 3.3;                        % Tension nominale d'une cellule
BAT.U_cell_min = 2.5;                        % Tension minimale d'une cellule (V)
BAT.U_cell_max = 4.2;                        % Tension maximale d'une cellule (V)
BAT.m_cell     = 5.6;                        % Masse d'une cellule (kg)
BAT.N_cell_mod = 6;                          % Nombre de cellules en série par module
BAT.N_mod      = 4;                          % Nombre de modules en série
BAT.N_s   = BAT.N_cell_mod*BAT.N_mod;        % Nombre total de cellules en série (24)
BAT.U_nom = BAT.N_s*BAT.U_cell_nom;          % Tension nominale batterie (79.2 V)
BAT.U_min = BAT.N_s*BAT.U_cell_min;          % Tension minimale batterie (60 V)
BAT.U_max = BAT.N_s*BAT.U_cell_max;          % Tension maximale batterie (100.8 V)
BAT.M_bat = BAT.N_s*BAT.m_cell;              % Masse de la batterie (134.4 kg)
BAT.Q_C   = BAT.Q_bat*3600;                  % Capacité en coulombs (576 000 C)
BAT.C_bat = BAT.Q_C/(BAT.U_max-BAT.U_min);   % Capacité équivalente (~14 118 F)
%% Hacheur 4 quadrants
HACH.rend_hach = 95/100;            % Rendement du hacheur 4 quadrants

%% MCC à Aimants Permanents Tazzari Zéro
MCC.P_util = 15e3;                            % Puissance utile (W)
MCC.U_nom  = 80;                              % Tension nominale (V)
MCC.I_nom  = 250;                             % Courant nominal (A)
MCC.I_max = 2*MCC.I_nom;                      % Courant maximal admissible (500 A)
MCC.N_nom  = 2000;                            % Vitesse nominale (tr/min)
MCC.R      = 80e-3;                           % Résistance de l'induit (Ohm)
MCC.L      = 1e-3;                            % Inductance de l'induit (H)
MCC.W_nom  = MCC.N_nom*2*pi/60;               % Vitesse nominale (209.4 rad/s)
MCC.E_nom  = MCC.U_nom - MCC.R*MCC.I_nom;     % Fem nominale (60 V)
MCC.k      = MCC.E_nom/MCC.W_nom;             % Constante de couple/fem (0.2865 V.s/rad)
MCC.C_nom  = MCC.k*MCC.I_nom;                 % Couple nominal (71.6 N.m)
MCC.tau    = MCC.L/MCC.R;                     % Constante de temps électrique (12.5 ms)
MCC.K_L = 1/MCC.R;                            % Gain statique de l'induit (S)
%% Transmission mécanique
TRANS.k_red = 4.32;                     % Rapport du réducteur
TRANS.rend_trans = 92/100;              % Rendement de la transmission
TRANS.l_pneu = 175e-3;                  % Largeur du pneu (m)
TRANS.h_pneu = 0.55;                    % hauteur
TRANS.d_jante = 15*25.4e-3;             % Diamètre de jante (m)
TRANS.R_roue = (TRANS.d_jante + 2*TRANS.h_pneu*TRANS.l_pneu)/2;  % Rayon de roue (0.2868 m)
%% Châssis
CHAS.M_veh_vide = 407.6;                  % Masse à vide du véhicule (kg)
CHAS.M_pass  = 75;                        % Masse d'un passager (kg)
CHAS.nb_pass=2; 
CHAS.M_veh_toutal = CHAS.M_veh_vide + CHAS.M_pass*CHAS.nb_pass+BAT.M_bat; % Masse toutale du véhicule (kg)
%% Environnement du véhicule
ENV.f = 0.02;               % Coefficient de résistance au roulement (macadam)
ENV.rho   = 1.223;          % Masse volumique de l'air à 20°C (kg/m^3)
ENV.cxS   = 0.7;            % Coefficient aérodynamique x section (m^2)
ENV.alpha = 0.10;             % Pente (0 ou 0.10)
ENV.v_vent = 0;           % Vitesse du vent de face (m/s)
ENV.g = 9.81;               % Accélération de la pesanteur (m/s^2)

%% Correcteurs
%Boucle de courant : PI par compensation du pôle 
COR.K_L =  1/MCC.R;                         % Gain statique de l'induit (S)
COR.tau_L = MCC.L/MCC.R;                    % Constante de temps électrique
COR.tr_i = 0.1;
COR.Kp_i     = 3*COR.tau_L/(COR.K_L*COR.tr_i);
COR.Ki_i     = 3/(COR.K_L*COR.tr_i);      
%Boucle de vitesse : IP par placement de pôles 
COR.xi_v = 1;                                   % Amortissement : pas de dépassement
COR.tr_v = 1;                                   % Temps de réponse 
COR.w0_v = 4.744/COR.tr_v;                      % Pulsation propre 
COR.Kp_v = 2*COR.xi_v*CHAS.M_veh_toutal*COR.w0_v;   
COR.Ki_v = COR.w0_v/(2*COR.xi_v);               