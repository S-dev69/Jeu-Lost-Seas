DROP SCHEMA IF EXISTS données_jeu;
CREATE SCHEMA données_jeu;
SET search_path TO données_jeu;

/* Création de la table Grille */
CREATE TABLE Grille (
    idGrille INTEGER,
    num_ligne INTEGER,
    num_colonne INTEGER,
    PRIMARY KEY (idGrille)
);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,0,1);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,0,2);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,0,3);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,0,4);

INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,1,0);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,2,0);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,3,0);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,4,0);


INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,1,1);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,1,2);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,1,3);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,1,4);

INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,2,1);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,2,2);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,2,3);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,2,4);

INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,3,1);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,3,2);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,3,3);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,3,4);

INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,4,1);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,4,2);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,4,3);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1,4,4);


/* Création de la table Classement */
CREATE TABLE Classement (
    idCl INTEGER AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    date_Creation DATE,
    date_mise_a_jour DATE,
    taille_grille_associee INTEGER,
    niveau VARCHAR(100)
);

INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (1, 'BJ1998', '01/01/2025', '05/01/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (2, 'HR1999', '02/01/2025', '07/01/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (3, 'OC1998', '03/01/2025', '10/01/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (4, 'OM1988', '04/01/2025', '12/01/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (5, 'TK1988', '05/01/2025', '15/01/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (6, 'DC2010', '06/01/2025', '20/01/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (7, 'IR1991', '07/01/2025', '25/01/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (8, 'FT1990', '08/01/2025', '30/01/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (9, 'LP1983', '09/01/2025', '01/02/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (10, 'TT2000', '10/01/2025', '05/02/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (11, 'AM1985', '11/01/2025', '10/02/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (12, 'HA1984', '12/01/2025', '15/02/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (13, 'PS1991', '13/01/2025', '20/02/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (14, 'SS1999', '14/01/2025', '25/02/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (15, 'LS1983', '15/01/2025', '01/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (16, 'FA1984', '16/01/2025', '05/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (17, 'AM1988', '17/01/2025', '10/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (18, 'AY1987', '18/01/2025', '15/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (19, 'FM2009', '19/01/2025', '20/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (20, 'OP2003', '20/01/2025', '25/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (21, 'FR1990', '21/01/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (22, 'NP1997', '22/01/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (23, 'TG1998', '23/01/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (24, 'CH2003', '24/01/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (25, 'RB1988', '25/01/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (26, 'DS2010', '26/01/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (27, 'HE1981', '27/01/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (28, 'PE1993', '28/01/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (29, 'MY2004', '29/01/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (30, 'ME2010', '30/01/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (31, 'VE1984', '31/01/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (32, 'CL1995', '01/02/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (33, 'CO1989', '02/02/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (34, 'LE1981', '03/02/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (35, 'CS1998', '04/02/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (36, 'GL2003', '05/02/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (37, 'AO2009', '06/02/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (38, 'LM2008', '07/02/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (39, 'MS1984', '08/02/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (40, 'PT1997', '09/02/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (41, 'FJ1994', '10/02/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (42, 'AL1986', '11/02/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (43, 'OP2004', '12/02/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (44, 'PI2005', '13/02/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (45, 'PJ2006', '14/02/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (46, 'FJ1989', '15/02/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (47, 'VJ1982', '16/02/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (48, 'TC2008', '17/02/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (49, 'AA2000', '18/02/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (50, 'BA1998', '19/02/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (51, 'VA1980', '20/02/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (52, 'FC1989', '21/02/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (53, 'FP1984', '22/02/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (54, 'HH1984', '23/02/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (55, 'RP2000', '24/02/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (56, 'FL2004', '25/02/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (57, 'RS2003', '26/02/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (58, 'FK1991', '27/02/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (59, 'HM1980', '28/02/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (60, 'HA2005', '01/03/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (61, 'HC1993', '02/03/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (62, 'AJ1985', '03/03/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (63, 'DM1994', '04/03/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (64, 'JC2008', '05/03/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (65, 'GH1990', '06/03/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (66, 'PL1980', '07/03/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (67, 'LG1982', '08/03/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (68, 'PE1992', '09/03/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (69, 'HC1993', '02/03/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (70, 'AJ1985', '03/03/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (71, 'DM1994', '04/03/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (72, 'JC2008', '05/03/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (73, 'GH1990', '06/03/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (74, 'PL1980', '07/03/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (75, 'LG1982', '08/03/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (76, 'PE1992', '09/03/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (77, 'LG1982', '08/03/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (78, 'PE1992', '09/03/2025', '26/03/2025', 6, 'Difficile');

/* Création de la table Joueur */
CREATE TABLE Joueur (
    idJoueur INTEGER AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    prenom VARCHAR(100),
    pseudo VARCHAR(100),
    annee_naissance INTEGER,
    idCl INTEGER, 
    FOREIGN KEY (idCl) REFERENCES Classement(idCl)
);

INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (11, 'BONO', 'Jean', 'BJ1998', 1998, 1);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (12, 'HETTE', 'Rose', 'HR1999', 1999, 2);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (13, 'ONETTE', 'Camille', 'OC1998', 1998, 3);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (14, 'ONETTE', 'Marie', 'OM1988', 1988, 4);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (15, 'TARTINE', 'Kimberley', 'TK1988', 1988, 5);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (16, 'DABITUDE', 'Côme', 'DC2010', 2010, 6);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (17, 'INE', 'Ruth', 'IR1991', 1991, 7);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (18, 'FERRAND', 'Teddy', 'FT1990', 1990, 8);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (19, 'LAIZOTRES', 'Pâcome', 'LP1983', 1983, 9);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (20, 'TOP', 'Théo', 'TT2000', 2000, 10);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (21, 'ACOOL', 'Meg', 'AM1985', 1985, 11);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (22, 'HERE', 'Axel', 'HA1984', 1984, 12);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (23, 'PELLE', 'Sarah', 'PS1991', 1991, 13);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (24, 'SURE', 'Sarah', 'SS1999', 1999, 14);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (25, 'LEFRIGO', 'Steve, Eudes, Hubert, Yann, Adam', 'LS1983', 1983, 15);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (26, 'FELAMOTO', 'Abraham', 'FA1984', 1984, 16);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (27, 'AIGRE-DENLASAUCE', 'Melvyn', 'AM1988', 1988, 17);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (28, 'APOURTOUCE', 'Yann', 'AY1987', 1987, 18);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (29, 'FACTURE', 'Manu', 'FM2009', 2009, 19);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (30, 'OCHON', 'Paul', 'OP2003', 2003, 20);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (31, 'FASSOL', 'Rémi', 'FR1990', 1990, 21);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (32, 'NAUH', 'Pia', 'NP1997', 1997, 22);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (33, 'TARE', 'Guy', 'TG1998', 1998, 23);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (34, 'CAS', 'Harmony', 'CH2003', 2003, 24);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (35, 'RIE', 'Brad', 'RB1988', 1988, 25);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (36, 'DIE', 'Sam', 'DS2010', 2010, 26);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (37, 'HOL', 'Ethan', 'HE1981', 1981, 27);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (38, 'PABIEN', 'Eva', 'PE1993', 1993, 28);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (39, 'MALADE', 'Yles', 'MY2004', 2004, 29);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (40, 'MALOPIET', 'Ella', 'ME2010', 2010, 30);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (41, 'VA-AREUCULON', 'Ellie', 'VE1984', 1984, 31);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (42, 'CAMAIS', 'Léon', 'CL1995', 1995, 32);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (43, 'CROC', 'Odile', 'CO1989', 1989, 33);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (44, 'LANGLAIS', 'Elodie', 'LE1981', 1981, 34);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (45, 'CATTE', 'Suri', 'CS1998', 1998, 35);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (46, 'GAROU', 'Lou', 'GL2003', 2003, 36);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (47, 'ABBET', 'Oscar', 'AO2009', 2009, 37);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (48, 'LOUPE', 'Macha', 'LM2008', 2008, 38);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (49, 'ME', 'Sarah', 'MS1984', 1984, 39);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (50, 'PELET-TAMERE', 'Tara', 'PT1997', 1997, 40);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (51, 'FROINICHO', 'Jenny', 'FJ1994', 1994, 41);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (52, 'AIHAIRE', 'Line', 'AL1986', 1986, 42);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (53, 'OMIALE', 'Pauline', 'OP2004', 2004, 43);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (54, 'PERET', 'Ines', 'PI2005', 2005, 44);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (55, 'PLURIEN', 'Jonathan', 'PJ2006', 2006, 45);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (56, 'FRUIT', 'Jude', 'FJ1989', 1989, 46);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (57, 'VERRE', 'Justin', 'VJ1982', 1982, 47);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (58, 'TINE', 'Clément', 'TC2008', 2008, 48);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (59, 'ANASSE', 'Anne', 'AA2000', 2000, 49);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (60, 'BANNE', 'Anne', 'BA1998', 1998, 50);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (61, 'VERSAIRE', 'Annie', 'VA1980', 1980, 51);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (62, 'FETE', 'Célia', 'FC1989', 1989, 52);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (63, 'FEUILLE-CIZO', 'Pierre', 'FP1984', 1984, 53);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (64, 'HAINE', 'Hervé', 'HH1984', 1984, 54);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (65, 'ROHIDE', 'Paula', 'RP2000', 2000, 55);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (66, 'FAIBIEN-LAICHOSE', 'Lazard', 'FL2004', 2004, 56);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (67, 'RIVE-DOUBLIER', 'Sama', 'RS2003', 2003, 57);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (68, 'FAIRELA', 'Kate', 'FK1991', 1991, 58);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (69, 'HIET', 'Mendy', 'HM1980', 1980, 59);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (70, 'HUSSE', 'Angèle', 'HA2005', 2005, 60);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (71, 'HION', 'Carry', 'HC1993', 1993, 61);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (72, 'AUL', 'Jenny, Diane, Beth, Nicole, Esther', 'AJ1985', 1985, 62);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (73, 'DENTS', 'Malo', 'DM1994', 1994, 63);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (74, 'JAIDAIS', 'Carry', 'JC2008', 2008, 64);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (75, 'GAULET', 'Henri', 'GH1990', 1990, 65);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (76, 'PLEURET', 'Louan', 'PL1980', 1980, 66);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (77, 'LIGUILY', 'Guy', 'LG1982', 1982, 67);
INSERT INTO Joueur (idJoueur, nom, prenom, pseudo, annee_naissance, idCl) VALUES (78, 'PAHENPLEURER', 'Eva', 'PE1992', 1992, 68);




/* Création de la table A_Pour_Grille */
CREATE TABLE A_Pour_Grille (
    idJoueur INTEGER,
    idGrille INTEGER,
    PRIMARY KEY (idJoueur, idGrille),
    FOREIGN KEY (idGrille) REFERENCES Grille(idGrille),
    FOREIGN KEY (idJoueur) REFERENCES Joueur(idJoueur)
);

INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (11, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (12, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (13, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (14, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (15, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (16, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (17, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (18, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (19, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (20, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (21, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (22, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (23, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (24, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (25, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (26, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (27, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (28, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (29, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (30, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (31, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (32, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (33, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (34, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (35, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (36, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (37, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (38, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (39, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (40, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (41, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (42, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (43, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (44, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (45, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (46, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (47, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (48, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (49, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (50, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (51, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (52, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (53, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (54, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (55, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (56, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (57, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (58, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (59, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (60, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (61, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (62, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (63, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (64, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (65, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (66, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (67, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (68, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (69, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (70, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (71, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (72, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (73, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (74, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (75, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (76, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (77, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille) VALUES (78, 1);


/* Création de la table Partie */
CREATE TABLE Partie (
    idPartie INTEGER AUTO_INCREMENT PRIMARY KEY,
    date_Debut DATE,
    etat VARCHAR(100),
    score INTEGER,
    idGrille INTEGER,
    idJoueur INTEGER,
    FOREIGN KEY (idGrille) REFERENCES Grille(idGrille),
    FOREIGN KEY (idJoueur) REFERENCES Joueur(idJoueur)
);

INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (1, '01/01/2025', 'Terminée', 85, 1, 11);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (2, '02/01/2025', 'En cours', 45, 1, 12);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (3, '03/01/2025', 'Terminée', 92, 1, 13);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (4, '04/01/2025', 'En cours', 60, 1, 14);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (5, '05/01/2025', 'Terminée', 78, 1, 15);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (6, '06/01/2025', 'En cours', 55, 1, 16);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (7, '07/01/2025', 'Terminée', 95, 1, 17);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (8, '08/01/2025', 'En cours', 70, 1, 18);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (9, '09/01/2025', 'Terminée', 88, 1, 19);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (10, '10/01/2025', 'En cours', 50, 1, 20);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (11, '11/01/2025', 'Terminée', 90, 1, 21);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (12, '12/01/2025', 'En cours', 65, 1, 22);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (13, '13/01/2025', 'Terminée', 82, 1, 23);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (14, '14/01/2025', 'En cours', 75, 1, 24);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (15, '15/01/2025', 'Terminée', 87, 1, 25);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (16, '16/01/2025', 'En cours', 40, 1, 26);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (17, '17/01/2025', 'Terminée', 93, 1, 27);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (18, '18/01/2025', 'En cours', 68, 1, 28);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (19, '19/01/2025', 'Terminée', 89, 1, 29);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (20, '20/01/2025', 'En cours', 52, 1, 30);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (21, '21/01/2025', 'Terminée', 91, 1, 31);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (22, '22/01/2025', 'En cours', 62, 1, 32);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (23, '23/01/2025', 'Terminée', 84, 1, 33);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (24, '24/01/2025', 'En cours', 58, 1, 34);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (25, '25/01/2025', 'Terminée', 86, 1, 35);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (26, '26/01/2025', 'En cours', 47, 1, 36);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (27, '27/01/2025', 'Terminée', 94, 1, 37);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (28, '28/01/2025', 'En cours', 72, 1, 38);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (29, '29/01/2025', 'Terminée', 83, 1, 39);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (30, '30/01/2025', 'En cours', 66, 1, 40);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (31, '31/01/2025', 'Terminée', 88, 1, 41);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (32, '01/02/2025', 'En cours', 53, 1, 42);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (33, '02/02/2025', 'Terminée', 90, 1, 43);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (34, '03/02/2025', 'En cours', 64, 1, 44);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (35, '04/02/2025', 'Terminée', 85, 1, 45);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (36, '05/02/2025', 'En cours', 59, 1, 46);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (37, '06/02/2025', 'Terminée', 92, 1, 47);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (38, '07/02/2025', 'En cours', 71, 1, 48);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (39, '08/02/2025', 'Terminée', 87, 1, 49);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (40, '09/02/2025', 'En cours', 48, 1, 50);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (41, '10/02/2025', 'Terminée', 89, 1, 51);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (42, '11/02/2025', 'En cours', 63, 1, 52);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (43, '12/02/2025', 'Terminée', 91, 1, 53);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (44, '13/02/2025', 'En cours', 67, 1, 54);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (45, '14/02/2025', 'Terminée', 86, 1, 55);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (46, '15/02/2025', 'En cours', 54, 1, 56);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (47, '16/02/2025', 'Terminée', 93, 1, 57);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (48, '17/02/2025', 'En cours', 69, 1, 58);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (49, '18/02/2025', 'Terminée', 88, 1, 59);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (50, '19/02/2025', 'En cours', 61, 1, 60);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (51, '20/02/2025', 'Terminée', 90, 1, 61);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (52, '21/02/2025', 'En cours', 56, 1, 62);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (53, '22/02/2025', 'Terminée', 87, 1, 63);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (54, '23/02/2025', 'En cours', 73, 1, 64);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (55, '24/02/2025', 'Terminée', 84, 1, 65);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (56, '25/02/2025', 'En cours', 49, 1, 66);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (57, '26/02/2025', 'Terminée', 92, 1, 67);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (58, '27/02/2025', 'En cours', 66, 1, 68);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (59, '28/02/2025', 'Terminée', 89, 1, 69);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (60, '01/03/2025', 'En cours', 57, 1, 70);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (61, '02/03/2025', 'Terminée', 91, 1, 71);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (62, '03/03/2025', 'En cours', 62, 1, 72);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (63, '04/03/2025', 'Terminée', 88, 1, 73);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (64, '05/03/2025', 'En cours', 74, 1, 74);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (65, '06/03/2025', 'Terminée', 85, 1, 75);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (66, '07/03/2025', 'En cours', 58, 1, 76);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (67, '08/03/2025', 'Terminée', 93, 1, 77);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (68, '09/03/2025', 'En cours', 70, 1, 78);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (69, '10/03/2025', 'Terminée', 87, 1, 11);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (70, '11/03/2025', 'En cours', 53, 1, 12);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (71, '12/03/2025', 'Terminée', 90, 1, 13);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (72, '13/03/2025', 'En cours', 65, 1, 14);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (73, '14/03/2025', 'Terminée', 88, 1, 15);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (74, '15/03/2025', 'En cours', 60, 1, 16);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (75, '16/03/2025', 'Terminée', 91, 1, 17);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (76, '17/03/2025', 'En cours', 67, 1, 18);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (77, '18/03/2025', 'Terminée', 86, 1, 19);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, idJoueur) VALUES (78, '19/03/2025', 'En cours', 54, 1, 20);


/* Création de la table Pioche */
CREATE TABLE Pioche (
    idP INTEGER AUTO_INCREMENT PRIMARY KEY,
    idPartie INTEGER,
    FOREIGN KEY (idPartie) REFERENCES Partie(idPartie)
);
INSERT INTO Pioche (idPartie) VALUES (1);
INSERT INTO Pioche (idPartie) VALUES (1);
INSERT INTO Pioche (idPartie) VALUES (1);
INSERT INTO Pioche (idPartie) VALUES (1);
INSERT INTO Pioche (idPartie) VALUES (1);



/* Création de la table Tuile */
CREATE TABLE Tuile (
    idT INTEGER AUTO_INCREMENT PRIMARY KEY,
    typeT VARCHAR(100),
    fichierT VARCHAR(100)
);
INSERT INTO tuile (id, typeT, fichier) VALUES (1, 'jeu', 'tj01.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (2, 'jeu', 'tj02.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (3, 'jeu', 'tj03.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (4, 'jeu', 'tj04.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (5, 'jeu', 'tj05.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (6, 'jeu', 'tj06.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (7, 'jeu', 'tj07.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (8, 'jeu', 'tj08.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (9, 'jeu', 'tj09.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (10, 'jeu', 'tj10.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (11, 'jeu', 'tj11.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (12, 'jeu', 'tj12.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (13, 'jeu', 'tj13.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (14, 'jeu', 'tj14.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (15, 'jeu', 'tj15.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (16, 'jeu', 'tj16.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (17, 'jeu', 'tj17.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (18, 'jeu', 'tj18.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (19, 'jeu', 'tj19.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (20, 'jeu', 'tj20.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (21, 'jeu', 'tj21.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (22, 'jeu', 'tj22.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (23, 'jeu', 'tj23.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (24, 'jeu', 'tj24.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (25, 'jeu', 'tj25.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (26, 'jeu', 'tj26.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (27, 'jeu', 'tj27.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (28, 'jeu', 'tj28.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (29, 'jeu', 'tj29.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (30, 'jeu', 'tj30.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (31, 'jeu', 'tj31.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (32, 'jeu', 'tj32.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (33, 'jeu', 'tj33.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (34, 'jeu', 'tj34.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (35, 'jeu', 'tj35.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (36, 'jeu', 'tj36.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (37, 'jeu', 'tj37.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (38, 'jeu', 'tj38.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (39, 'jeu', 'tj39.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (40, 'jeu', 'tj40.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (41, 'jeu', 'tj41.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (42, 'jeu', 'tj42.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (43, 'jeu', 'tj43.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (44, 'jeu', 'tj44.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (45, 'jeu', 'tj45.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (46, 'jeu', 'tj46.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (47, 'jeu', 'tj47.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (48, 'jeu', 'tj48.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (49, 'jeu', 'tj49.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (50, 'jeu', 'tj50.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (51, 'jeu', 'tj51.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (52, 'jeu', 'tj52.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (53, 'jeu', 'tj53.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (54, 'jeu', 'tj54.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (55, 'jeu', 'tj55.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (56, 'jeu', 'tj56.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (57, 'jeu', 'tj57.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (58, 'jeu', 'tj58.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (59, 'jeu', 'tj59.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (60, 'jeu', 'tj60.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (61, 'jeu', 'tj61.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (62, 'jeu', 'tj62.png');
INSERT INTO tuile (id, typeT, fichier) VALUES (63, 'jeu', 'tj63.png');

INSERT INTO Tuile (idT, typeT, fichierT) VALUES (101, 'contrainte', 'tc101.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (102, 'contrainte', 'tc102.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (103, 'contrainte', 'tc103.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (104, 'contrainte', 'tc104.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (105, 'contrainte', 'tc105.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (106, 'contrainte', 'tc106.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (107, 'contrainte', 'tc107.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (108, 'contrainte', 'tc108.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (109, 'contrainte', 'tc109.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (110, 'contrainte', 'tc110.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (111, 'contrainte', 'tc111.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (112, 'contrainte', 'tc112.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (113, 'contrainte', 'tc113.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (114, 'contrainte', 'tc114.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (115, 'contrainte', 'tc115.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (116, 'contrainte', 'tc116.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (117, 'contrainte', 'tc117.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (118, 'contrainte', 'tc118.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (119, 'contrainte', 'tc119.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (120, 'contrainte', 'tc120.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (121, 'contrainte', 'tc121.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (122, 'contrainte', 'tc122.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (123, 'contrainte', 'tc123.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (124, 'contrainte', 'tc124.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (125, 'contrainte', 'tc125.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (126, 'contrainte', 'tc126.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (127, 'contrainte', 'tc127.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (128, 'contrainte', 'tc128.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (129, 'contrainte', 'tc129.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (130, 'contrainte', 'tc130.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (131, 'contrainte', 'tc131.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (132, 'contrainte', 'tc132.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (133, 'contrainte', 'tc133.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (134, 'contrainte', 'tc134.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (135, 'contrainte', 'tc135.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (136, 'contrainte', 'tc136.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (137, 'contrainte', 'tc137.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (138, 'contrainte', 'tc138.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (139, 'contrainte', 'tc139.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (140, 'contrainte', 'tc140.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (141, 'contrainte', 'tc141.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (142, 'contrainte', 'tc142.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (143, 'contrainte', 'tc143.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (144, 'contrainte', 'tc144.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (145, 'contrainte', 'tc145.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (146, 'contrainte', 'tc146.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (147, 'contrainte', 'tc147.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (148, 'contrainte', 'tc148.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (149, 'contrainte', 'tc149.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (150, 'contrainte', 'tc150.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (151, 'contrainte', 'tc151.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (152, 'contrainte', 'tc152.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (153, 'contrainte', 'tc153.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (154, 'contrainte', 'tc154.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (155, 'contrainte', 'tc155.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (156, 'contrainte', 'tc156.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (157, 'contrainte', 'tc157.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (158, 'contrainte', 'tc158.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (159, 'contrainte', 'tc159.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (160, 'contrainte', 'tc160.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (161, 'contrainte', 'tc161.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (162, 'contrainte', 'tc162.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (163, 'contrainte', 'tc163.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (164, 'contrainte', 'tc164.png');

/* Création de la table Tuile-Contrainte */
CREATE TABLE Tuile_Contrainte (
    idT INTEGER PRIMARY KEY,
    nb_points INTEGER,
    niveau VARCHAR(100),
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (101, 'Facile', 4);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (102, 'Facile', 4);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (103, 'Facile', 4);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (104, 'Facile', 4);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (105, 'Facile', 4);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (106, 'Facile', 4);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (107, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (108, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (109, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (110, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (111, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (112, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (113, 'Difficile', 8);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (114, 'Difficile', 8);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (115, 'Difficile', 8);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (116, 'Difficile', 8);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (117, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (118, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (119, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (120, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (121, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (122, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (123, 'Facile', 6);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (124, 'Facile', 6);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (125, 'Facile', 6);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (126, 'Facile', 6);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (127, 'Facile', 6);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (128, 'Facile', 6);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (129, 'Facile', 6);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (130, 'Facile', 6);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (131, 'Facile', 6);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (132, 'Facile', 6);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (133, 'Facile', 6);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (134, 'Facile', 6);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (135, 'Difficile', 8);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (136, 'Difficile', 8);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (137, 'Difficile', 8);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (138, 'Difficile', 8);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (139, 'Difficile', 8);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (140, 'Difficile', 8);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (141, 'Difficile', 7);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (142, 'Difficile', 7);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (143, 'Difficile', 7);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (144, 'Difficile', 7);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (145, 'Facile', 4);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (146, 'Facile', 4);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (147, 'Facile', 4);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (148, 'Facile', 4);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (149, 'Facile', 4);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (150, 'Facile', 4);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (151, 'Difficile', 8);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (152, 'Difficile', 10);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (153, 'Difficile', 11);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (154, 'Difficile', 11);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (155, 'Difficile', 11);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (156, 'Difficile', 11);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (157, 'Difficile', 11);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (158, 'Difficile', 11);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (159, 'Difficile', 11);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (160, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (161, 'Facile', 5);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (162, 'Difficile', 12);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (163, 'Difficile', 13);
INSERT INTO Tuile_Contrainte (idT, niveau, nb_points) VALUES (164, 'Difficile', 14);
/* Création de la table Tuile-Jeu */
CREATE TABLE Tuile_Jeu (
    idT INTEGER PRIMARY KEY,
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);
INSERT INTO Tuile_Jeu (idT) VALUES (1);
INSERT INTO Tuile_Jeu (idT) VALUES (2);
INSERT INTO Tuile_Jeu (idT) VALUES (3);
INSERT INTO Tuile_Jeu (idT) VALUES (4);
INSERT INTO Tuile_Jeu (idT) VALUES (5);
INSERT INTO Tuile_Jeu (idT) VALUES (6);
INSERT INTO Tuile_Jeu (idT) VALUES (7);
INSERT INTO Tuile_Jeu (idT) VALUES (8);
INSERT INTO Tuile_Jeu (idT) VALUES (9);
INSERT INTO Tuile_Jeu (idT) VALUES (10);
INSERT INTO Tuile_Jeu (idT) VALUES (11);
INSERT INTO Tuile_Jeu (idT) VALUES (12);
INSERT INTO Tuile_Jeu (idT) VALUES (13);
INSERT INTO Tuile_Jeu (idT) VALUES (14);
INSERT INTO Tuile_Jeu (idT) VALUES (15);
INSERT INTO Tuile_Jeu (idT) VALUES (16);
INSERT INTO Tuile_Jeu (idT) VALUES (17);
INSERT INTO Tuile_Jeu (idT) VALUES (18);
INSERT INTO Tuile_Jeu (idT) VALUES (19);
INSERT INTO Tuile_Jeu (idT) VALUES (20);
INSERT INTO Tuile_Jeu (idT) VALUES (21);
INSERT INTO Tuile_Jeu (idT) VALUES (22);
INSERT INTO Tuile_Jeu (idT) VALUES (23);
INSERT INTO Tuile_Jeu (idT) VALUES (24);
INSERT INTO Tuile_Jeu (idT) VALUES (25);
INSERT INTO Tuile_Jeu (idT) VALUES (26);
INSERT INTO Tuile_Jeu (idT) VALUES (27);
INSERT INTO Tuile_Jeu (idT) VALUES (28);
INSERT INTO Tuile_Jeu (idT) VALUES (29);
INSERT INTO Tuile_Jeu (idT) VALUES (30);
INSERT INTO Tuile_Jeu (idT) VALUES (31);
INSERT INTO Tuile_Jeu (idT) VALUES (32);
INSERT INTO Tuile_Jeu (idT) VALUES (33);
INSERT INTO Tuile_Jeu (idT) VALUES (34);
INSERT INTO Tuile_Jeu (idT) VALUES (35);
INSERT INTO Tuile_Jeu (idT) VALUES (36);
INSERT INTO Tuile_Jeu (idT) VALUES (37);
INSERT INTO Tuile_Jeu (idT) VALUES (38);
INSERT INTO Tuile_Jeu (idT) VALUES (39);
INSERT INTO Tuile_Jeu (idT) VALUES (40);
INSERT INTO Tuile_Jeu (idT) VALUES (41);
INSERT INTO Tuile_Jeu (idT) VALUES (42);
INSERT INTO Tuile_Jeu (idT) VALUES (43);
INSERT INTO Tuile_Jeu (idT) VALUES (44);
INSERT INTO Tuile_Jeu (idT) VALUES (45);
INSERT INTO Tuile_Jeu (idT) VALUES (46);
INSERT INTO Tuile_Jeu (idT) VALUES (47);
INSERT INTO Tuile_Jeu (idT) VALUES (48);
INSERT INTO Tuile_Jeu (idT) VALUES (49);
INSERT INTO Tuile_Jeu (idT) VALUES (50);
INSERT INTO Tuile_Jeu (idT) VALUES (51);
INSERT INTO Tuile_Jeu (idT) VALUES (52);
INSERT INTO Tuile_Jeu (idT) VALUES (53);
INSERT INTO Tuile_Jeu (idT) VALUES (54);
INSERT INTO Tuile_Jeu (idT) VALUES (55);
INSERT INTO Tuile_Jeu (idT) VALUES (56);
INSERT INTO Tuile_Jeu (idT) VALUES (57);
INSERT INTO Tuile_Jeu (idT) VALUES (58);
INSERT INTO Tuile_Jeu (idT) VALUES (59);
INSERT INTO Tuile_Jeu (idT) VALUES (60);
INSERT INTO Tuile_Jeu (idT) VALUES (61);
INSERT INTO Tuile_Jeu (idT) VALUES (62);
INSERT INTO Tuile_Jeu (idT) VALUES (63);
/* Création de la table Element */
CREATE TABLE Element (
    idE INTEGER AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    couleur VARCHAR(100)
);

INSERT INTO Element (idE, nom, couleur) VALUES (1, 'Kraken', 'rouge');
INSERT INTO Element (idE, nom, couleur) VALUES (2, 'Dragon', 'vert');
INSERT INTO Element (idE, nom, couleur) VALUES (3, 'Maelstrom', 'bleu');
INSERT INTO Element (idE, nom, couleur) VALUES (4, 'Epave', 'marron');
INSERT INTO Element (idE, nom, couleur) VALUES (5, 'Sable', 'jaune');
INSERT INTO Element (idE, nom, couleur) VALUES (6, 'Rocher', 'gris');

/* Création de la table Contrainte_Element */
CREATE TABLE Contrainte_Element (
    idT INTEGER PRIMARY KEY,
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

INSERT INTO Contrainte_Element (idT) VALUES (1);
INSERT INTO Contrainte_Element (idT) VALUES (2);
INSERT INTO Contrainte_Element (idT) VALUES (3);
INSERT INTO Contrainte_Element (idT) VALUES (4);
INSERT INTO Contrainte_Element (idT) VALUES (5);
INSERT INTO Contrainte_Element (idT) VALUES (6);
INSERT INTO Contrainte_Element (idT) VALUES (7);
INSERT INTO Contrainte_Element (idT) VALUES (8);
INSERT INTO Contrainte_Element (idT) VALUES (9);
INSERT INTO Contrainte_Element (idT) VALUES (10);
INSERT INTO Contrainte_Element (idT) VALUES (11);
INSERT INTO Contrainte_Element (idT) VALUES (12);
INSERT INTO Contrainte_Element (idT) VALUES (13);
INSERT INTO Contrainte_Element (idT) VALUES (14);
INSERT INTO Contrainte_Element (idT) VALUES (15);
INSERT INTO Contrainte_Element (idT) VALUES (16);
INSERT INTO Contrainte_Element (idT) VALUES (17);
INSERT INTO Contrainte_Element (idT) VALUES (18);
INSERT INTO Contrainte_Element (idT) VALUES (19);
INSERT INTO Contrainte_Element (idT) VALUES (20);
INSERT INTO Contrainte_Element (idT) VALUES (21);
INSERT INTO Contrainte_Element (idT) VALUES (22);
INSERT INTO Contrainte_Element (idT) VALUES (23);
INSERT INTO Contrainte_Element (idT) VALUES (24);
INSERT INTO Contrainte_Element (idT) VALUES (25);
INSERT INTO Contrainte_Element (idT) VALUES (26);
INSERT INTO Contrainte_Element (idT) VALUES (27);
INSERT INTO Contrainte_Element (idT) VALUES (28);
INSERT INTO Contrainte_Element (idT) VALUES (29);
INSERT INTO Contrainte_Element (idT) VALUES (30);
INSERT INTO Contrainte_Element (idT) VALUES (31);
INSERT INTO Contrainte_Element (idT) VALUES (32);
INSERT INTO Contrainte_Element (idT) VALUES (33);
INSERT INTO Contrainte_Element (idT) VALUES (34);                        
INSERT INTO Contrainte_Element (idT) VALUES (35);
INSERT INTO Contrainte_Element (idT) VALUES (36);
INSERT INTO Contrainte_Element (idT) VALUES (37);
INSERT INTO Contrainte_Element (idT) VALUES (38);
INSERT INTO Contrainte_Element (idT) VALUES (39);
INSERT INTO Contrainte_Element (idT) VALUES (40);
INSERT INTO Contrainte_Element (idT) VALUES (41);
INSERT INTO Contrainte_Element (idT) VALUES (42);

/* Création de la table Contrainte_Nombre */
CREATE TABLE Contrainte_Nombre (
    idT INTEGER PRIMARY KEY,
    typeCN VARCHAR(100),
    libelle VARCHAR(100),
    nb_elements INTEGER,
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

INSERT INTO Contrainte_Nombre (idT, typeCN, libelle, nb_elements) VALUES (43, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 5);
INSERT INTO Contrainte_Nombre (idT, typeCN, libelle, nb_elements) VALUES (44, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 6);
INSERT INTO Contrainte_Nombre (idT, typeCN, libelle, nb_elements) VALUES (45, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 7);
INSERT INTO Contrainte_Nombre (idT, typeCN, libelle, nb_elements) VALUES (46, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 8);
INSERT INTO Contrainte_Nombre (idT, typeCN, libelle, nb_elements) VALUES (47, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 9);
INSERT INTO Contrainte_Nombre (idT, typeCN, libelle, nb_elements) VALUES (48, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 10);
INSERT INTO Contrainte_Nombre (idT, typeCN, libelle, nb_elements) VALUES (49, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 11);

INSERT INTO Contrainte_Nombre (idT, typeCN, libelle, nb_elements) VALUES (50, 'NB_Diff_Elts', 'Nombre exact d''éléments différents sur la ligne/colonne', 5);
INSERT INTO Contrainte_Nombre (idT, typeCN, libelle, nb_elements) VALUES (51, 'NB_Diff_Elts', 'Nombre exact d''éléments différents sur la ligne/colonne', 6);

INSERT INTO Contrainte_Nombre (idT, typeCN, libelle, nb_elements) VALUES (52, 'NB_Elt_Fix_Exact', 'Nombre exact pour 1 élément au choix sur la ligne/colonne', 5);
INSERT INTO Contrainte_Nombre (idT, typeCN, libelle, nb_elements) VALUES (53, 'NB_Elt_Fix_Exact', 'Nombre exact pour 1 élément au choix sur la ligne/colonne', 6);
INSERT INTO Contrainte_Nombre (idT, typeCN, libelle, nb_elements) VALUES (54, 'NB_Elt_Fix_Exact', 'Nombre exact pour 1 élément au choix sur la ligne/colonne', 7);

/* Création de la table Contient */
CREATE TABLE Contient (
    idT INTEGER,
    idGrille INTEGER,
    PRIMARY KEY (idT, idGrille),
    FOREIGN KEY (idGrille) REFERENCES Grille(idGrille),
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

-- Tuiles de jeu (1 à 63)
INSERT INTO Contient (idT, idGrille) VALUES (1, 1);
INSERT INTO Contient (idT, idGrille) VALUES (2, 1);
INSERT INTO Contient (idT, idGrille) VALUES (3, 1);
INSERT INTO Contient (idT, idGrille) VALUES (4, 1);
INSERT INTO Contient (idT, idGrille) VALUES (5, 1);
INSERT INTO Contient (idT, idGrille) VALUES (6, 1);
INSERT INTO Contient (idT, idGrille) VALUES (7, 1);
INSERT INTO Contient (idT, idGrille) VALUES (8, 1);
INSERT INTO Contient (idT, idGrille) VALUES (9, 1);
INSERT INTO Contient (idT, idGrille) VALUES (10, 1);
INSERT INTO Contient (idT, idGrille) VALUES (11, 1);
INSERT INTO Contient (idT, idGrille) VALUES (12, 1);
INSERT INTO Contient (idT, idGrille) VALUES (13, 1);
INSERT INTO Contient (idT, idGrille) VALUES (14, 1);
INSERT INTO Contient (idT, idGrille) VALUES (15, 1);
INSERT INTO Contient (idT, idGrille) VALUES (16, 1);
INSERT INTO Contient (idT, idGrille) VALUES (17, 1);
INSERT INTO Contient (idT, idGrille) VALUES (18, 1);
INSERT INTO Contient (idT, idGrille) VALUES (19, 1);
INSERT INTO Contient (idT, idGrille) VALUES (20, 1);
INSERT INTO Contient (idT, idGrille) VALUES (21, 1);
INSERT INTO Contient (idT, idGrille) VALUES (22, 1);
INSERT INTO Contient (idT, idGrille) VALUES (23, 1);
INSERT INTO Contient (idT, idGrille) VALUES (24, 1);
INSERT INTO Contient (idT, idGrille) VALUES (25, 1);
INSERT INTO Contient (idT, idGrille) VALUES (26, 1);
INSERT INTO Contient (idT, idGrille) VALUES (27, 1);
INSERT INTO Contient (idT, idGrille) VALUES (28, 1);
INSERT INTO Contient (idT, idGrille) VALUES (29, 1);
INSERT INTO Contient (idT, idGrille) VALUES (30, 1);
INSERT INTO Contient (idT, idGrille) VALUES (31, 1);
INSERT INTO Contient (idT, idGrille) VALUES (32, 1);
INSERT INTO Contient (idT, idGrille) VALUES (33, 1);
INSERT INTO Contient (idT, idGrille) VALUES (34, 1);
INSERT INTO Contient (idT, idGrille) VALUES (35, 1);
INSERT INTO Contient (idT, idGrille) VALUES (36, 1);
INSERT INTO Contient (idT, idGrille) VALUES (37, 1);
INSERT INTO Contient (idT, idGrille) VALUES (38, 1);
INSERT INTO Contient (idT, idGrille) VALUES (39, 1);
INSERT INTO Contient (idT, idGrille) VALUES (40, 1);
INSERT INTO Contient (idT, idGrille) VALUES (41, 1);
INSERT INTO Contient (idT, idGrille) VALUES (42, 1);
INSERT INTO Contient (idT, idGrille) VALUES (43, 1);
INSERT INTO Contient (idT, idGrille) VALUES (44, 1);
INSERT INTO Contient (idT, idGrille) VALUES (45, 1);
INSERT INTO Contient (idT, idGrille) VALUES (46, 1);
INSERT INTO Contient (idT, idGrille) VALUES (47, 1);
INSERT INTO Contient (idT, idGrille) VALUES (48, 1);
INSERT INTO Contient (idT, idGrille) VALUES (49, 1);
INSERT INTO Contient (idT, idGrille) VALUES (50, 1);
INSERT INTO Contient (idT, idGrille) VALUES (51, 1);
INSERT INTO Contient (idT, idGrille) VALUES (52, 1);
INSERT INTO Contient (idT, idGrille) VALUES (53, 1);
INSERT INTO Contient (idT, idGrille) VALUES (54, 1);
INSERT INTO Contient (idT, idGrille) VALUES (55, 1);
INSERT INTO Contient (idT, idGrille) VALUES (56, 1);
INSERT INTO Contient (idT, idGrille) VALUES (57, 1);
INSERT INTO Contient (idT, idGrille) VALUES (58, 1);
INSERT INTO Contient (idT, idGrille) VALUES (59, 1);
INSERT INTO Contient (idT, idGrille) VALUES (60, 1);
INSERT INTO Contient (idT, idGrille) VALUES (61, 1);
INSERT INTO Contient (idT, idGrille) VALUES (62, 1);
INSERT INTO Contient (idT, idGrille) VALUES (63, 1);

-- Tuiles de contrainte (101 à 164)
INSERT INTO Contient (idT, idGrille) VALUES (101, 1);
INSERT INTO Contient (idT, idGrille) VALUES (102, 1);
INSERT INTO Contient (idT, idGrille) VALUES (103, 1);
INSERT INTO Contient (idT, idGrille) VALUES (104, 1);
INSERT INTO Contient (idT, idGrille) VALUES (105, 1);
INSERT INTO Contient (idT, idGrille) VALUES (106, 1);
INSERT INTO Contient (idT, idGrille) VALUES (107, 1);
INSERT INTO Contient (idT, idGrille) VALUES (108, 1);
INSERT INTO Contient (idT, idGrille) VALUES (109, 1);
INSERT INTO Contient (idT, idGrille) VALUES (110, 1);
INSERT INTO Contient (idT, idGrille) VALUES (111, 1);
INSERT INTO Contient (idT, idGrille) VALUES (112, 1);
INSERT INTO Contient (idT, idGrille) VALUES (113, 1);
INSERT INTO Contient (idT, idGrille) VALUES (114, 1);
INSERT INTO Contient (idT, idGrille) VALUES (115, 1);
INSERT INTO Contient (idT, idGrille) VALUES (116, 1);
INSERT INTO Contient (idT, idGrille) VALUES (117, 1);
INSERT INTO Contient (idT, idGrille) VALUES (118, 1);
INSERT INTO Contient (idT, idGrille) VALUES (119, 1);
INSERT INTO Contient (idT, idGrille) VALUES (120, 1);
INSERT INTO Contient (idT, idGrille) VALUES (121, 1);
INSERT INTO Contient (idT, idGrille) VALUES (122, 1);
INSERT INTO Contient (idT, idGrille) VALUES (123, 1);
INSERT INTO Contient (idT, idGrille) VALUES (124, 1);
INSERT INTO Contient (idT, idGrille) VALUES (125, 1);
INSERT INTO Contient (idT, idGrille) VALUES (126, 1);
INSERT INTO Contient (idT, idGrille) VALUES (127, 1);
INSERT INTO Contient (idT, idGrille) VALUES (128, 1);
INSERT INTO Contient (idT, idGrille) VALUES (129, 1);
INSERT INTO Contient (idT, idGrille) VALUES (130, 1);
INSERT INTO Contient (idT, idGrille) VALUES (131, 1);
INSERT INTO Contient (idT, idGrille) VALUES (132, 1);
INSERT INTO Contient (idT, idGrille) VALUES (133, 1);
INSERT INTO Contient (idT, idGrille) VALUES (134, 1);
INSERT INTO Contient (idT, idGrille) VALUES (135, 1);
INSERT INTO Contient (idT, idGrille) VALUES (136, 1);
INSERT INTO Contient (idT, idGrille) VALUES (137, 1);
INSERT INTO Contient (idT, idGrille) VALUES (138, 1);
INSERT INTO Contient (idT, idGrille) VALUES (139, 1);
INSERT INTO Contient (idT, idGrille) VALUES (140, 1);
INSERT INTO Contient (idT, idGrille) VALUES (141, 1);
INSERT INTO Contient (idT, idGrille) VALUES (142, 1);
INSERT INTO Contient (idT, idGrille) VALUES (143, 1);
INSERT INTO Contient (idT, idGrille) VALUES (144, 1);
INSERT INTO Contient (idT, idGrille) VALUES (145, 1);
INSERT INTO Contient (idT, idGrille) VALUES (146, 1);
INSERT INTO Contient (idT, idGrille) VALUES (147, 1);
INSERT INTO Contient (idT, idGrille) VALUES (148, 1);
INSERT INTO Contient (idT, idGrille) VALUES (149, 1);
INSERT INTO Contient (idT, idGrille) VALUES (150, 1);
INSERT INTO Contient (idT, idGrille) VALUES (151, 1);
INSERT INTO Contient (idT, idGrille) VALUES (152, 1);
INSERT INTO Contient (idT, idGrille) VALUES (153, 1);
INSERT INTO Contient (idT, idGrille) VALUES (154, 1);
INSERT INTO Contient (idT, idGrille) VALUES (155, 1);
INSERT INTO Contient (idT, idGrille) VALUES (156, 1);
INSERT INTO Contient (idT, idGrille) VALUES (157, 1);
INSERT INTO Contient (idT, idGrille) VALUES (158, 1);
INSERT INTO Contient (idT, idGrille) VALUES (159, 1);
INSERT INTO Contient (idT, idGrille) VALUES (160, 1);
INSERT INTO Contient (idT, idGrille) VALUES (161, 1);
INSERT INTO Contient (idT, idGrille) VALUES (162, 1);
INSERT INTO Contient (idT, idGrille) VALUES (163, 1);
INSERT INTO Contient (idT, idGrille) VALUES (164, 1);

/* Création de la table A_Pioche */
CREATE TABLE A_Pioche (
    idP INTEGER,
    idT INTEGER,
    nb_tuiles_decouverte INTEGER,
    PRIMARY KEY (idP, idT),
    FOREIGN KEY (idP) REFERENCES Pioche(idP),
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 1, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 2, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 3, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 4, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 5, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 6, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 7, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 8, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 9, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 10, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 11, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 12, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 13, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 14, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 15, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 16, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 17, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 18, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 19, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 20, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 21, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 22, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 23, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 24, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 25, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 26, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 27, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 28, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 29, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 30, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 31, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 32, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 33, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 34, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 35, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 36, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 37, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 38, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 39, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 40, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 41, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 42, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 43, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 44, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 45, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 46, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 47, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 48, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 49, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 50, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 51, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 52, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 53, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 54, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 55, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 56, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 57, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 58, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 59, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 60, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 61, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 62, 0);
INSERT INTO A_Pioche (idP, idT, nb_tuiles_decouverte) VALUES (1, 63, 0);

/* Création de la table A_Pour_Element */
CREATE TABLE A_Pour_Element (
    idE INTEGER,
    idT INTEGER,
    nb_instances INTEGER,
    PRIMARY KEY (idE, idT),
    FOREIGN KEY (idE) REFERENCES Element(idE),
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 1, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 2, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 3, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 4, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 5, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 6, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 7, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 8, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 9, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 10, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 11, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 12, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 13, 3);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 14, 3);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 15, 3);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 16, 3);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 17, 3);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 18, 3);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 19, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 19, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 20, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 20, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 21, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 21, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 22, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 22, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 23, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 23, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 24, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 24, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 25, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 25, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 26, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 26, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 27, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 27, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 28, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 28, 1); -- Correction : id 26 remplacé par 28 (coquille dans le script original)
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 29, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 29, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 30, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 30, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 31, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 31, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 32, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 32, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 33, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 33, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 34, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 34, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 35, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 35, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 36, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 36, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 37, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 37, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 38, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 38, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 39, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 39, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 40, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 40, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 41, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 41, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 42, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 42, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 43, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 43, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 44, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 44, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 45, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 45, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 46, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 46, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 47, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 47, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 48, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 48, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 49, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 49, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 50, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 50, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 51, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 51, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 52, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 52, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 53, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 53, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 54, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 54, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 55, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 55, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 56, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 56, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 57, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 57, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 58, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 58, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 59, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (1, 59, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 60, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (2, 60, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 61, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (3, 61, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 62, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 62, 2);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (6, 63, 1);
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (5, 63, 2);

/* Création de la table Concerne */
CREATE TABLE Concerne (
    idE INTEGER,
    idT INTEGER,
    nb_instances_element INTEGER,
    PRIMARY KEY (idE, idT),
    FOREIGN KEY (idE) REFERENCES Element(idE),
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (1, 101, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (2, 102, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (3, 103, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (4, 104, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (5, 105, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (6, 106, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (1, 107, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (2, 107, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (3, 108, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (4, 108, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (5, 109, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (6, 109, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (1, 110, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (6, 110, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (2, 111, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (5, 111, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (3, 112, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (4, 112, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (1, 113, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (3, 113, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (5, 113, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (2, 114, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (4, 114, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (6, 114, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (1, 115, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (2, 115, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (3, 115, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (4, 116, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (5, 116, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (6, 116, 0);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (1, 117, 3);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (2, 118, 3);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (3, 119, 3);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (4, 120, 3);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (5, 121, 3);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (6, 122, 3);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (1, 123, 1);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (2, 123, 2);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (3, 124, 1);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (4, 124, 2);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (5, 125, 1);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (6, 125, 2);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (1, 126, 4);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (2, 127, 4);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (3, 128, 4);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (4, 129, 4);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (5, 130, 4);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (6, 131, 4);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (1, 132, 2);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (2, 132, 2);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (3, 133, 2);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (4, 133, 2);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (5, 134, 2);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (6, 134, 2);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (1, 135, 5);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (2, 136, 5);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (3, 137, 5);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (4, 138, 5);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (5, 139, 5);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (6, 140, 5);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (1, 141, 3);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (3, 141, 2);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (2, 142, 3);
INSERT INTO Concerne (idE, idT, nb_instances_element) VALUES (4, 142, 2);

/* Création de la table Tour */
CREATE TABLE Tour (
    idPartie INTEGER,
    num_tour INTEGER,
    ligne_grille INTEGER,
    colonne_grille INTEGER,
    idT INTEGER,
    PRIMARY KEY (idPartie, num_tour),
    FOREIGN KEY (idPartie) REFERENCES Partie(idPartie),
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

-- Ligne 1 (indice 1)
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 1, 1, 1, 1);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 2, 1, 2, 2);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 3, 1, 3, 3);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 4, 1, 4, 4);

-- Ligne 2 (indice 2)
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 5, 2, 1, 5);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 6, 2, 2, 6);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 7, 2, 3, 7);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 8, 2, 4, 8);

-- Ligne 3 (indice 3)
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 9, 3, 1, 9);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 10, 3, 2, 10);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 11, 3, 3, 11);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 12, 3, 4, 12);

-- Ligne 4 (indice 4)
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 13, 4, 1, 13);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 14, 4, 2, 14);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 15, 4, 3, 15);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 16, 4, 4, 16);



