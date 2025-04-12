DROP SCHEMA IF EXISTS données_jeu;
CREATE SCHEMA données_jeu;
SET search_path TO données_jeu;

/* Création de la table Grille */
CREATE TABLE Grille (
    idGrille INTEGER,
    num_ligne INTEGER,
    num_colonne INTEGER,
    PRIMARY KEY (idGrille, num_ligne, num_colonne)
);

INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 0, 1);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 0, 2);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 0, 3);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 0, 4);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 1, 0);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 2, 0);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 3, 0);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 4, 0);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 1, 1);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 1, 2);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 1, 3);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 1, 4);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 2, 1);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 2, 2);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 2, 3);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 2, 4);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 3, 1);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 3, 2);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 3, 3);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 3, 4);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 4, 1);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 4, 2);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 4, 3);
INSERT INTO Grille (idGrille, num_ligne, num_colonne) VALUES (1, 4, 4);


/* Création de la table Classement */
CREATE TABLE Classement (
    idCl INTEGER PRIMARY KEY,
    nom VARCHAR(100),
    date_Creation VARCHAR(100),
    date_mise_a_jour VARCHAR(100),
    taille_grille_associee INTEGER,
    niveau VARCHAR(100)
);

INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (1, 'BONO', '01/01/2025', '05/01/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (2, 'HETTE', '02/01/2025', '07/01/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (3, 'ONETTE', '03/01/2025', '10/01/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (4, 'ONETTE', '04/01/2025', '12/01/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (5, 'TARTINE', '05/01/2025', '15/01/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (6, 'DABITUDE', '06/01/2025', '20/01/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (7, 'INE', '07/01/2025', '25/01/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (8, 'FERRAND', '08/01/2025', '30/01/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (9, 'LAIZOTRES', '09/01/2025', '01/02/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (10, 'TOP', '10/01/2025', '05/02/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (11, 'ACOOL', '11/01/2025', '10/02/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (12, 'HERE', '12/01/2025', '15/02/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (13, 'PELLE', '13/01/2025', '20/02/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (14, 'SURE', '14/01/2025', '25/02/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (15, 'LEFRIGO', '15/01/2025', '01/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (16, 'FELAMOTO', '16/01/2025', '05/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (17, 'AIGRE-DENLASAUCE', '17/01/2025', '10/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (18, 'APOURTOUCE', '18/01/2025', '15/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (19, 'FACTURE', '19/01/2025', '20/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (20, 'OCHON', '20/01/2025', '25/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (21, 'FASSOL', '21/01/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (22, 'NAUH', '22/01/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (23, 'TARE', '23/01/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (24, 'CAS', '24/01/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (25, 'RIE', '25/01/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (26, 'DIE', '26/01/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (27, 'HOL', '27/01/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (28, 'PABIEN', '28/01/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (29, 'MALADE', '29/01/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (30, 'MALOPIET', '30/01/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (31, 'VA-AREUCULON', '31/01/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (32, 'CAMAIS', '01/02/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (33, 'CROC', '02/02/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (34, 'LANGLAIS', '03/02/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (35, 'CATTE', '04/02/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (36, 'GAROU', '05/02/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (37, 'ABBET', '06/02/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (38, 'LOUPE', '07/02/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (39, 'ME', '08/02/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (40, 'PELET-TAMERE', '09/02/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (41, 'FROINICHO', '10/02/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (42, 'AIHAIRE', '11/02/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (43, 'OMIALE', '12/02/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (44, 'PERET', '13/02/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (45, 'PLURIEN', '14/02/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (46, 'FRUIT', '15/02/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (47, 'VERRE', '16/02/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (48, 'TINE', '17/02/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (49, 'ANASSE', '18/02/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (50, 'BANNE', '19/02/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (51, 'VERSAIRE', '20/02/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (52, 'FETE', '21/02/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (53, 'FEUILLE-CIZO', '22/02/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (54, 'HAINE', '23/02/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (55, 'ROHIDE', '24/02/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (56, 'FAIBIEN-LAICHOSE', '25/02/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (57, 'RIVE-DOUBLIER', '26/02/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (58, 'FAIRELA', '27/02/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (59, 'HIET', '28/02/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (60, 'HUSSE', '01/03/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (61, 'HION', '02/03/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (62, 'AUL', '03/03/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (63, 'DENTS', '04/03/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (64, 'JAIDAIS', '05/03/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (65, 'GAULET', '06/03/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (66, 'PLEURET', '07/03/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (67, 'LIGUILY', '08/03/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (68, 'PAHENPLEURER', '09/03/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (69, 'HION', '02/03/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (70, 'AUL', '03/03/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (71, 'DENTS', '04/03/2025', '26/03/2025', 7, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (72, 'JAIDAIS', '05/03/2025', '26/03/2025', 5, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (73, 'GAULET', '06/03/2025', '26/03/2025', 6, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (74, 'PLEURET', '07/03/2025', '26/03/2025', 7, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (75, 'LIGUILY', '08/03/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (76, 'PAHENPLEURER', '09/03/2025', '26/03/2025', 6, 'Difficile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (77, 'LIGUILY', '08/03/2025', '26/03/2025', 5, 'Facile');
INSERT INTO Classement (idCl, nom, date_Creation, date_mise_a_jour, taille_grille_associee, niveau) VALUES (78, 'PAHENPLEURER', '09/03/2025', '26/03/2025', 6, 'Difficile');


/* Création de la table Joueur */
CREATE TABLE Joueur (
    idJoueur INTEGER  PRIMARY KEY,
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
    num_ligne INTEGER,
    num_colonne INTEGER,
    PRIMARY KEY (idJoueur, idGrille, num_ligne, num_colonne),
    FOREIGN KEY (idGrille, num_ligne, num_colonne) REFERENCES Grille(idGrille, num_ligne, num_colonne),
    FOREIGN KEY (idJoueur) REFERENCES Joueur(idJoueur)
);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (11, 1, 0, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (12, 1, 0, 2);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (13, 1, 0, 3);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (14, 1, 0, 4);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (15, 1, 1, 0);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (16, 1, 2, 0);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (17, 1, 3, 0);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (18, 1, 4, 0);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (19, 1, 1, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (20, 1, 1, 2);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (21, 1, 1, 3);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (22, 1, 1, 4);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (23, 1, 2, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (24, 1, 2, 2);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (25, 1, 2, 3);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (26, 1, 2, 4);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (27, 1, 3, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (28, 1, 3, 2);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (29, 1, 3, 3);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (30, 1, 3, 4);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (31, 1, 4, 1);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (32, 1, 4, 2);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (33, 1, 4, 3);
INSERT INTO A_Pour_Grille (idJoueur, idGrille, num_ligne, num_colonne) VALUES (34, 1, 4, 4);

/* Création de la table Partie */
CREATE TABLE Partie (
    idPartie INTEGER PRIMARY KEY,
    date_Debut VARCHAR(100),
    etat VARCHAR(100),
    score INTEGER,
    idGrille INTEGER,
    num_ligne INTEGER,
    num_colonne INTEGER,
    idJoueur INTEGER,
    FOREIGN KEY (idGrille, num_ligne, num_colonne) REFERENCES Grille(idGrille, num_ligne, num_colonne),
    FOREIGN KEY (idJoueur) REFERENCES Joueur(idJoueur)
);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (1, '2025-01-01', 'Terminée', 85, 1, 0, 1, 11);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (2, '2025-01-02', 'En cours', 45, 1, 0, 2, 12);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (3, '2025-01-03', 'Terminée', 92, 1, 0, 3, 13);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (4, '2025-01-04', 'En cours', 60, 1, 0, 4, 14);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (5, '2025-01-05', 'Terminée', 78, 1, 1, 0, 15);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (6, '2025-01-06', 'En cours', 55, 1, 2, 0, 16);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (7, '2025-01-07', 'Terminée', 95, 1, 3, 0, 17);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (8, '2025-01-08', 'En cours', 70, 1, 4, 0, 18);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (9, '2025-01-09', 'Terminée', 88, 1, 1, 1, 19);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (10, '2025-01-10', 'En cours', 50, 1, 1, 2, 20);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (11, '2025-01-11', 'Terminée', 90, 1, 1, 3, 21);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (12, '2025-01-12', 'En cours', 65, 1, 1, 4, 22);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (13, '2025-01-13', 'Terminée', 82, 1, 2, 1, 23);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (14, '2025-01-14', 'En cours', 75, 1, 2, 2, 24);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (15, '2025-01-15', 'Terminée', 87, 1, 2, 3, 25);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (16, '2025-01-16', 'En cours', 40, 1, 2, 4, 26);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (17, '2025-01-17', 'Terminée', 93, 1, 3, 1, 27);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (18, '2025-01-18', 'En cours', 68, 1, 3, 2, 28);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (19, '2025-01-19', 'Terminée', 89, 1, 3, 3, 29);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (20, '2025-01-20', 'En cours', 52, 1, 3, 4, 30);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (21, '2025-01-21', 'Terminée', 91, 1, 4, 1, 31);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (22, '2025-01-22', 'En cours', 62, 1, 4, 2, 32);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (23, '2025-01-23', 'Terminée', 84, 1, 4, 3, 33);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (24, '2025-01-24', 'En cours', 58, 1, 4, 4, 34);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (25, '2025-01-25', 'Terminée', 86, 1, 0, 1, 35);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (26, '2025-01-26', 'En cours', 47, 1, 0, 2, 36);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (27, '2025-01-27', 'Terminée', 94, 1, 0, 3, 37);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (28, '2025-01-28', 'En cours', 72, 1, 0, 4, 38);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (29, '2025-01-29', 'Terminée', 83, 1, 1, 0, 39);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (30, '2025-01-30', 'En cours', 66, 1, 2, 0, 40);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (31, '2025-01-31', 'Terminée', 88, 1, 3, 0, 41);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (32, '2025-02-01', 'En cours', 53, 1, 4, 0, 42);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (33, '2025-02-02', 'Terminée', 90, 1, 1, 1, 43);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (34, '2025-02-03', 'En cours', 64, 1, 1, 2, 44);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (35, '2025-02-04', 'Terminée', 85, 1, 1, 3, 45);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (36, '2025-02-05', 'En cours', 59, 1, 1, 4, 46);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (37, '2025-02-06', 'Terminée', 92, 1, 2, 1, 47);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (38, '2025-02-07', 'En cours', 71, 1, 2, 2, 48);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (39, '2025-02-08', 'Terminée', 87, 1, 2, 3, 49);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (40, '2025-02-09', 'En cours', 48, 1, 2, 4, 50);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (41, '2025-02-10', 'Terminée', 89, 1, 3, 1, 51);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (42, '2025-02-11', 'En cours', 63, 1, 3, 2, 52);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (43, '2025-02-12', 'Terminée', 91, 1, 3, 3, 53);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (44, '2025-02-13', 'En cours', 67, 1, 3, 4, 54);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (45, '2025-02-14', 'Terminée', 86, 1, 4, 1, 55);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (46, '2025-02-15', 'En cours', 54, 1, 4, 2, 56);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (47, '2025-02-16', 'Terminée', 93, 1, 4, 3, 57);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (48, '2025-02-17', 'En cours', 69, 1, 4, 4, 58);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (49, '2025-02-18', 'Terminée', 88, 1, 0, 1, 59);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (50, '2025-02-19', 'En cours', 61, 1, 0, 2, 60);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (51, '2025-02-20', 'Terminée', 90, 1, 0, 3, 61);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (52, '2025-02-21', 'En cours', 56, 1, 0, 4, 62);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (53, '2025-02-22', 'Terminée', 87, 1, 1, 0, 63);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (54, '2025-02-23', 'En cours', 73, 1, 2, 0, 64);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (55, '2025-02-24', 'Terminée', 84, 1, 3, 0, 65);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (56, '2025-02-25', 'En cours', 49, 1, 4, 0, 66);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (57, '2025-02-26', 'Terminée', 92, 1, 1, 1, 67);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (58, '2025-02-27', 'En cours', 66, 1, 1, 2, 68);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (59, '2025-02-28', 'Terminée', 89, 1, 1, 3, 69);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (60, '2025-03-01', 'En cours', 57, 1, 1, 4, 70);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (61, '2025-03-02', 'Terminée', 91, 1, 2, 1, 71);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (62, '2025-03-03', 'En cours', 62, 1, 2, 2, 72);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (63, '2025-03-04', 'Terminée', 88, 1, 2, 3, 73);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (64, '2025-03-05', 'En cours', 74, 1, 2, 4, 74);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (65, '2025-03-06', 'Terminée', 85, 1, 3, 1, 75);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (66, '2025-03-07', 'En cours', 58, 1, 3, 2, 76);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (67, '2025-03-08', 'Terminée', 93, 1, 3, 3, 77);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (68, '2025-03-09', 'En cours', 70, 1, 3, 4, 78);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (69, '2025-03-10', 'Terminée', 87, 1, 4, 1, 11);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (70, '2025-03-11', 'En cours', 53, 1, 4, 2, 12);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (71, '2025-03-12', 'Terminée', 90, 1, 4, 3, 13);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (72, '2025-03-13', 'En cours', 65, 1, 4, 4, 14);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (73, '2025-03-14', 'Terminée', 88, 1, 0, 1, 15);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (74, '2025-03-15', 'En cours', 60, 1, 0, 2, 16);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (75, '2025-03-16', 'Terminée', 91, 1, 0, 3, 17);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (76, '2025-03-17', 'En cours', 67, 1, 0, 4, 18);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (77, '2025-03-18', 'Terminée', 86, 1, 1, 0, 19);
INSERT INTO Partie (idPartie, date_Debut, etat, score, idGrille, num_ligne, num_colonne, idJoueur) VALUES (78, '2025-03-19', 'En cours', 54, 1, 2, 0, 20);
/* Création de la table Pioche */
CREATE TABLE Pioche (
    idP INTEGER PRIMARY KEY,
    idPartie INTEGER,
    FOREIGN KEY (idPartie) REFERENCES Partie(idPartie)
);
INSERT INTO Pioche (idP, idPartie) VALUES (1,1);

/* Création de la table Tuile */
CREATE TABLE Tuile (
    idT INTEGER PRIMARY KEY,
    typeT VARCHAR(100),
    fichierT VARCHAR(100)
);
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (1, 'jeu', 'tj01.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (2, 'jeu', 'tj02.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (3, 'jeu', 'tj03.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (4, 'jeu', 'tj04.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (5, 'jeu', 'tj05.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (6, 'jeu', 'tj06.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (7, 'jeu', 'tj07.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (8, 'jeu', 'tj08.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (9, 'jeu', 'tj09.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (10, 'jeu', 'tj10.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (11, 'jeu', 'tj11.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (12, 'jeu', 'tj12.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (13, 'jeu', 'tj13.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (14, 'jeu', 'tj14.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (15, 'jeu', 'tj15.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (16, 'jeu', 'tj16.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (17, 'jeu', 'tj17.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (18, 'jeu', 'tj18.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (19, 'jeu', 'tj19.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (20, 'jeu', 'tj20.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (21, 'jeu', 'tj21.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (22, 'jeu', 'tj22.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (23, 'jeu', 'tj23.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (24, 'jeu', 'tj24.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (25, 'jeu', 'tj25.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (26, 'jeu', 'tj26.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (27, 'jeu', 'tj27.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (28, 'jeu', 'tj28.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (29, 'jeu', 'tj29.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (30, 'jeu', 'tj30.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (31, 'jeu', 'tj31.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (32, 'jeu', 'tj32.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (33, 'jeu', 'tj33.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (34, 'jeu', 'tj34.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (35, 'jeu', 'tj35.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (36, 'jeu', 'tj36.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (37, 'jeu', 'tj37.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (38, 'jeu', 'tj38.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (39, 'jeu', 'tj39.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (40, 'jeu', 'tj40.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (41, 'jeu', 'tj41.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (42, 'jeu', 'tj42.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (43, 'jeu', 'tj43.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (44, 'jeu', 'tj44.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (45, 'jeu', 'tj45.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (46, 'jeu', 'tj46.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (47, 'jeu', 'tj47.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (48, 'jeu', 'tj48.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (49, 'jeu', 'tj49.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (50, 'jeu', 'tj50.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (51, 'jeu', 'tj51.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (52, 'jeu', 'tj52.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (53, 'jeu', 'tj53.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (54, 'jeu', 'tj54.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (55, 'jeu', 'tj55.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (56, 'jeu', 'tj56.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (57, 'jeu', 'tj57.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (58, 'jeu', 'tj58.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (59, 'jeu', 'tj59.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (60, 'jeu', 'tj60.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (61, 'jeu', 'tj61.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (62, 'jeu', 'tj62.png');
INSERT INTO Tuile (idT, typeT, fichierT) VALUES (63, 'jeu', 'tj63.png');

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

/* Création de la table Tuile_Jeu */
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

/* Création de la table Tour */
CREATE TABLE Tour (
    idPartie INTEGER,
    num_tour INTEGER,
    ligne_grille INTEGER,
    colonne_grille INTEGER,
    idT INTEGER,
    PRIMARY KEY (idPartie, num_tour),
    FOREIGN KEY (idPartie) REFERENCES Partie(idPartie),
    FOREIGN KEY (idT) REFERENCES Tuile_Jeu(idT)
);

INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 1, 1, 1, 1);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 2, 1, 2, 2);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 3, 1, 3, 3);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 4, 1, 4, 4);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 5, 2, 1, 5);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 6, 2, 2, 6);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 7, 2, 3, 7);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 8, 2, 4, 8);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 9, 3, 1, 9);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 10, 3, 2, 10);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 11, 3, 3, 11);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 12, 3, 4, 12);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 13, 4, 1, 13);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 14, 4, 2, 14);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 15, 4, 3, 15);
INSERT INTO Tour (idPartie, num_tour, ligne_grille, colonne_grille, idT) VALUES (1, 16, 4, 4, 16);


/*Création de la table Contrainte*/
CREATE TABLE Contrainte (
    idContrainte INTEGER PRIMARY KEY
);
INSERT INTO Contrainte (idContrainte) VALUES (101);
INSERT INTO Contrainte (idContrainte) VALUES (102);
INSERT INTO Contrainte (idContrainte) VALUES (103);
INSERT INTO Contrainte (idContrainte) VALUES (104);
INSERT INTO Contrainte (idContrainte) VALUES (105);
INSERT INTO Contrainte (idContrainte) VALUES (106);
INSERT INTO Contrainte (idContrainte) VALUES (107);
INSERT INTO Contrainte (idContrainte) VALUES (108);
INSERT INTO Contrainte (idContrainte) VALUES (109);
INSERT INTO Contrainte (idContrainte) VALUES (110);
INSERT INTO Contrainte (idContrainte) VALUES (111);
INSERT INTO Contrainte (idContrainte) VALUES (112);
INSERT INTO Contrainte (idContrainte) VALUES (113);
INSERT INTO Contrainte (idContrainte) VALUES (114);
INSERT INTO Contrainte (idContrainte) VALUES (115);
INSERT INTO Contrainte (idContrainte) VALUES (116);
INSERT INTO Contrainte (idContrainte) VALUES (117);
INSERT INTO Contrainte (idContrainte) VALUES (118);
INSERT INTO Contrainte (idContrainte) VALUES (119);
INSERT INTO Contrainte (idContrainte) VALUES (120);
INSERT INTO Contrainte (idContrainte) VALUES (121);
INSERT INTO Contrainte (idContrainte) VALUES (122);
INSERT INTO Contrainte (idContrainte) VALUES (123);
INSERT INTO Contrainte (idContrainte) VALUES (124);
INSERT INTO Contrainte (idContrainte) VALUES (125);
INSERT INTO Contrainte (idContrainte) VALUES (126);
INSERT INTO Contrainte (idContrainte) VALUES (127);
INSERT INTO Contrainte (idContrainte) VALUES (128);
INSERT INTO Contrainte (idContrainte) VALUES (129);
INSERT INTO Contrainte (idContrainte) VALUES (130);
INSERT INTO Contrainte (idContrainte) VALUES (131);
INSERT INTO Contrainte (idContrainte) VALUES (132);
INSERT INTO Contrainte (idContrainte) VALUES (133);
INSERT INTO Contrainte (idContrainte) VALUES (134);
INSERT INTO Contrainte (idContrainte) VALUES (135);
INSERT INTO Contrainte (idContrainte) VALUES (136);
INSERT INTO Contrainte (idContrainte) VALUES (137);
INSERT INTO Contrainte (idContrainte) VALUES (138);
INSERT INTO Contrainte (idContrainte) VALUES (139);
INSERT INTO Contrainte (idContrainte) VALUES (140);
INSERT INTO Contrainte (idContrainte) VALUES (141);
INSERT INTO Contrainte (idContrainte) VALUES (142);
INSERT INTO Contrainte (idContrainte) VALUES (143);
INSERT INTO Contrainte (idContrainte) VALUES (144);
INSERT INTO Contrainte (idContrainte) VALUES (145);
INSERT INTO Contrainte (idContrainte) VALUES (146);
INSERT INTO Contrainte (idContrainte) VALUES (147);
INSERT INTO Contrainte (idContrainte) VALUES (148);
INSERT INTO Contrainte (idContrainte) VALUES (149);
INSERT INTO Contrainte (idContrainte) VALUES (150);
INSERT INTO Contrainte (idContrainte) VALUES (151);
INSERT INTO Contrainte (idContrainte) VALUES (152);
INSERT INTO Contrainte (idContrainte) VALUES (153);
INSERT INTO Contrainte (idContrainte) VALUES (154);
INSERT INTO Contrainte (idContrainte) VALUES (155);
INSERT INTO Contrainte (idContrainte) VALUES (156);
INSERT INTO Contrainte (idContrainte) VALUES (157);
INSERT INTO Contrainte (idContrainte) VALUES (158);
INSERT INTO Contrainte (idContrainte) VALUES (159);
INSERT INTO Contrainte (idContrainte) VALUES (160);
INSERT INTO Contrainte (idContrainte) VALUES (161);
INSERT INTO Contrainte (idContrainte) VALUES (162);
INSERT INTO Contrainte (idContrainte) VALUES (163);
INSERT INTO Contrainte (idContrainte) VALUES (164);


/* Création de la table Tuile_Contrainte */
CREATE TABLE Tuile_Contrainte (
    idT INTEGER PRIMARY KEY,
    nb_points INTEGER,
    niveau VARCHAR(100),
    idContrainte INTEGER,
    FOREIGN KEY (idT) REFERENCES Tuile(idT),
    FOREIGN KEY (idContrainte) REFERENCES Contrainte(idContrainte)
);

INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (101, 'Facile', 4, 1);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (102, 'Facile', 4, 2);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (103, 'Facile', 4, 3);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (104, 'Facile', 4, 4);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (105, 'Facile', 4, 5);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (106, 'Facile', 4, 6);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (107, 'Facile', 5, 7);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (108, 'Facile', 5, 8);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (109, 'Facile', 5, 9);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (110, 'Facile', 5, 10);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (111, 'Facile', 5, 11);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (112, 'Facile', 5, 12);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (113, 'Difficile', 8, 13);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (114, 'Difficile', 8, 14);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (115, 'Difficile', 8, 15);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (116, 'Difficile', 8, 16);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (117, 'Facile', 5, 17);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (118, 'Facile', 5, 18);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (119, 'Facile', 5, 19);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (120, 'Facile', 5, 20);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (121, 'Facile', 5, 21);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (122, 'Facile', 5, 22);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (123, 'Facile', 6, 23);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (124, 'Facile', 6, 24);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (125, 'Facile', 6, 25);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (126, 'Facile', 6, 26);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (127, 'Facile', 6, 27);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (128, 'Facile', 6, 28);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (129, 'Facile', 6, 29);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (130, 'Facile', 6, 30);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (131, 'Facile', 6, 31);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (132, 'Facile', 6, 32);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (133, 'Facile', 6, 33);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (134, 'Facile', 6, 34);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (135, 'Difficile', 8, 35);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (136, 'Difficile', 8, 36);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (137, 'Difficile', 8, 37);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (138, 'Difficile', 8, 38);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (139, 'Difficile', 8, 39);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (140, 'Difficile', 8, 40);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (141, 'Difficile', 7, 41);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (142, 'Difficile', 7, 42);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (143, 'Difficile', 7, 43);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (144, 'Difficile', 7, 44);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (145, 'Facile', 4, 45);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (146, 'Facile', 4, 46);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (147, 'Facile', 4, 47);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (148, 'Facile', 4, 48);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (149, 'Facile', 4, 49);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (150, 'Facile', 4, 50);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (151, 'Difficile', 8, 51);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (152, 'Difficile', 10, 52);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (153, 'Difficile', 11, 53);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (154, 'Difficile', 11, 54);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (155, 'Difficile', 11, 55);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (156, 'Difficile', 11, 56);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (157, 'Difficile', 11, 57);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (158, 'Difficile', 11, 58);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (159, 'Difficile', 11, 59);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (160, 'Facile', 5, 60);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (161, 'Facile', 5, 61);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (162, 'Difficile', 12, 62);
INSERT INTO Tuile_Contrainte (idContrainte, niveau, nb_points, idT) VALUES (163, 'Difficile', 13, 63);




/* Création de la table Element */
CREATE TABLE Element (
    idE INTEGER PRIMARY KEY,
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
    idContrainte INTEGER PRIMARY KEY,
    FOREIGN KEY (idContrainte) REFERENCES Contrainte(idContrainte)
);
INSERT INTO Contrainte_Element (idContrainte) VALUES (101);
INSERT INTO Contrainte_Element (idContrainte) VALUES (102);
INSERT INTO Contrainte_Element (idContrainte) VALUES (103);
INSERT INTO Contrainte_Element (idContrainte) VALUES (104);
INSERT INTO Contrainte_Element (idContrainte) VALUES (105);
INSERT INTO Contrainte_Element (idContrainte) VALUES (106);
INSERT INTO Contrainte_Element (idContrainte) VALUES (107);
INSERT INTO Contrainte_Element (idContrainte) VALUES (108);
INSERT INTO Contrainte_Element (idContrainte) VALUES (109);
INSERT INTO Contrainte_Element (idContrainte) VALUES (110);
INSERT INTO Contrainte_Element (idContrainte) VALUES (111);
INSERT INTO Contrainte_Element (idContrainte) VALUES (112);
INSERT INTO Contrainte_Element (idContrainte) VALUES (113);
INSERT INTO Contrainte_Element (idContrainte) VALUES (114);
INSERT INTO Contrainte_Element (idContrainte) VALUES (115);
INSERT INTO Contrainte_Element (idContrainte) VALUES (116);
INSERT INTO Contrainte_Element (idContrainte) VALUES (117);
INSERT INTO Contrainte_Element (idContrainte) VALUES (118);
INSERT INTO Contrainte_Element (idContrainte) VALUES (119);
INSERT INTO Contrainte_Element (idContrainte) VALUES (120);
INSERT INTO Contrainte_Element (idContrainte) VALUES (121);
INSERT INTO Contrainte_Element (idContrainte) VALUES (122);
INSERT INTO Contrainte_Element (idContrainte) VALUES (123);
INSERT INTO Contrainte_Element (idContrainte) VALUES (124);
INSERT INTO Contrainte_Element (idContrainte) VALUES (125);
INSERT INTO Contrainte_Element (idContrainte) VALUES (126);
INSERT INTO Contrainte_Element (idContrainte) VALUES (127);
INSERT INTO Contrainte_Element (idContrainte) VALUES (128);
INSERT INTO Contrainte_Element (idContrainte) VALUES (129);
INSERT INTO Contrainte_Element (idContrainte) VALUES (130);
INSERT INTO Contrainte_Element (idContrainte) VALUES (131);
INSERT INTO Contrainte_Element (idContrainte) VALUES (132);
INSERT INTO Contrainte_Element (idContrainte) VALUES (133);
INSERT INTO Contrainte_Element (idContrainte) VALUES (134);
INSERT INTO Contrainte_Element (idContrainte) VALUES (135);
INSERT INTO Contrainte_Element (idContrainte) VALUES (136);
INSERT INTO Contrainte_Element (idContrainte) VALUES (137);
INSERT INTO Contrainte_Element (idContrainte) VALUES (138);
INSERT INTO Contrainte_Element (idContrainte) VALUES (139);
INSERT INTO Contrainte_Element (idContrainte) VALUES (140);
INSERT INTO Contrainte_Element (idContrainte) VALUES (141);
INSERT INTO Contrainte_Element (idContrainte) VALUES (142);
INSERT INTO Contrainte_Element (idContrainte) VALUES (143);
INSERT INTO Contrainte_Element (idContrainte) VALUES (144);
INSERT INTO Contrainte_Element (idContrainte) VALUES (145);
INSERT INTO Contrainte_Element (idContrainte) VALUES (146);
INSERT INTO Contrainte_Element (idContrainte) VALUES (147);
INSERT INTO Contrainte_Element (idContrainte) VALUES (148);
INSERT INTO Contrainte_Element (idContrainte) VALUES (149);
INSERT INTO Contrainte_Element (idContrainte) VALUES (150);
INSERT INTO Contrainte_Element (idContrainte) VALUES (151);
INSERT INTO Contrainte_Element (idContrainte) VALUES (152);

 


/* Création de la table Contrainte_Nombre */
CREATE TABLE Contrainte_Nombre (
    idContrainte INTEGER PRIMARY KEY,
    typeCN VARCHAR(100),
    libelle VARCHAR(100),
    nb_elements INTEGER,
    FOREIGN KEY (idContrainte) REFERENCES Contrainte(idContrainte)
);

INSERT INTO Contrainte_Nombre (idContrainte, typeCN, libelle, nb_elements) VALUES (153, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 5);
INSERT INTO Contrainte_Nombre (idContrainte, typeCN, libelle, nb_elements) VALUES (154, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 6);
INSERT INTO Contrainte_Nombre (idContrainte, typeCN, libelle, nb_elements) VALUES (155, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 7);
INSERT INTO Contrainte_Nombre (idContrainte, typeCN, libelle, nb_elements) VALUES (156, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 8);
INSERT INTO Contrainte_Nombre (idContrainte, typeCN, libelle, nb_elements) VALUES (157, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 9);
INSERT INTO Contrainte_Nombre (idContrainte, typeCN, libelle, nb_elements) VALUES (158, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 10);
INSERT INTO Contrainte_Nombre (idContrainte, typeCN, libelle, nb_elements) VALUES (159, 'NB_Elts_Exact', 'Nombre exact d''éléments sur la ligne/colonne', 11);

INSERT INTO Contrainte_Nombre (idContrainte, typeCN, libelle, nb_elements) VALUES (160, 'NB_Diff_Elts', 'Nombre exact d''éléments différents sur la ligne/colonne', 5);
INSERT INTO Contrainte_Nombre (idContrainte, typeCN, libelle, nb_elements) VALUES (161, 'NB_Diff_Elts', 'Nombre exact d''éléments différents sur la ligne/colonne', 6);

INSERT INTO Contrainte_Nombre (idContrainte, typeCN, libelle, nb_elements) VALUES (162, 'NB_Elt_Fix_Exact', 'Nombre exact pour 1 élément au choix sur la ligne/colonne', 5);
INSERT INTO Contrainte_Nombre (idContrainte, typeCN, libelle, nb_elements) VALUES (163, 'NB_Elt_Fix_Exact', 'Nombre exact pour 1 élément au choix sur la ligne/colonne', 6);
INSERT INTO Contrainte_Nombre (idContrainte, typeCN, libelle, nb_elements) VALUES (164, 'NB_Elt_Fix_Exact', 'Nombre exact pour 1 élément au choix sur la ligne/colonne', 7);


/* Création de la table Contient */
CREATE TABLE Contient (
    idT INTEGER,
    idGrille INTEGER,
    num_ligne INTEGER,
    num_colonne INTEGER,
    PRIMARY KEY (idT, idGrille, num_ligne, num_colonne),
    FOREIGN KEY (idGrille, num_ligne, num_colonne) REFERENCES Grille(idGrille, num_ligne, num_colonne),
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (1, 1, 0, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (2, 1, 0, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (3, 1, 0, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (4, 1, 0, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (5, 1, 1, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (6, 1, 2, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (7, 1, 3, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (8, 1, 4, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (9, 1, 1, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (10, 1, 1, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (11, 1, 1, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (12, 1, 1, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (13, 1, 2, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (14, 1, 2, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (15, 1, 2, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (16, 1, 2, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (17, 1, 3, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (18, 1, 3, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (19, 1, 3, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (20, 1, 3, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (21, 1, 4, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (22, 1, 4, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (23, 1, 4, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (24, 1, 4, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (25, 1, 0, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (26, 1, 0, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (27, 1, 0, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (28, 1, 0, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (29, 1, 1, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (30, 1, 2, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (31, 1, 3, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (32, 1, 4, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (33, 1, 1, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (34, 1, 1, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (35, 1, 1, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (36, 1, 1, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (37, 1, 2, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (38, 1, 2, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (39, 1, 2, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (40, 1, 2, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (41, 1, 3, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (42, 1, 3, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (43, 1, 3, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (44, 1, 3, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (45, 1, 4, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (46, 1, 4, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (47, 1, 4, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (48, 1, 4, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (49, 1, 0, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (50, 1, 0, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (51, 1, 0, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (52, 1, 0, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (53, 1, 1, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (54, 1, 2, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (55, 1, 3, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (56, 1, 4, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (57, 1, 1, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (58, 1, 1, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (59, 1, 1, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (60, 1, 1, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (61, 1, 2, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (62, 1, 2, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (63, 1, 2, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (101, 1, 2, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (102, 1, 3, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (103, 1, 3, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (104, 1, 3, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (105, 1, 3, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (106, 1, 4, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (107, 1, 4, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (108, 1, 4, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (109, 1, 4, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (110, 1, 0, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (111, 1, 0, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (112, 1, 0, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (113, 1, 0, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (114, 1, 1, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (115, 1, 2, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (116, 1, 3, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (117, 1, 4, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (118, 1, 1, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (119, 1, 1, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (120, 1, 1, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (121, 1, 1, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (122, 1, 2, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (123, 1, 2, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (124, 1, 2, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (125, 1, 2, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (126, 1, 3, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (127, 1, 3, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (128, 1, 3, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (129, 1, 3, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (130, 1, 4, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (131, 1, 4, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (132, 1, 4, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (133, 1, 4, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (134, 1, 0, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (135, 1, 0, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (136, 1, 0, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (137, 1, 0, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (138, 1, 1, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (139, 1, 2, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (140, 1, 3, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (141, 1, 4, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (142, 1, 1, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (143, 1, 1, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (144, 1, 1, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (145, 1, 1, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (146, 1, 2, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (147, 1, 2, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (148, 1, 2, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (149, 1, 2, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (150, 1, 3, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (151, 1, 3, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (152, 1, 3, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (153, 1, 3, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (154, 1, 4, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (155, 1, 4, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (156, 1, 4, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (157, 1, 4, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (158, 1, 0, 1);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (159, 1, 0, 2);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (160, 1, 0, 3);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (161, 1, 0, 4);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (162, 1, 1, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (163, 1, 2, 0);
INSERT INTO Contient (idT, idGrille, num_ligne, num_colonne) VALUES (164, 1, 3, 0);

/* Création de la table A_Pioche */
CREATE TABLE A_Pioche (
    idP INTEGER,
    idT INTEGER,
    nb_tuiles_decouverte INTEGER DEFAULT 0,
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
INSERT INTO A_Pour_Element (idE, idT, nb_instances) VALUES (4, 28, 1);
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
    idContrainte INTEGER,
    nb_instances_element INTEGER,
    PRIMARY KEY (idE, idContrainte),
    FOREIGN KEY (idE) REFERENCES Element(idE),
    FOREIGN KEY (idContrainte) REFERENCES Contrainte(idContrainte)
);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (1, 101, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (2, 102, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (3, 103, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (4, 104, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (5, 105, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (6, 106, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (1, 107, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (2, 107, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (3, 108, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (4, 108, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (5, 109, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (6, 109, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (1, 110, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (6, 110, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (2, 111, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (5, 111, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (3, 112, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (4, 112, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (1, 113, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (3, 113, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (5, 113, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (2, 114, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (4, 114, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (6, 114, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (1, 115, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (2, 115, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (3, 115, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (4, 116, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (5, 116, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (6, 116, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (1, 117, 3);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (2, 118, 3);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (3, 119, 3);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (4, 120, 3);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (5, 121, 3);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (6, 122, 3);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (1, 123, 1);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (2, 123, 2);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (3, 124, 1);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (4, 124, 2);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (5, 125, 1);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (6, 125, 2);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (1, 126, 4);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (2, 127, 4);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (3, 128, 4);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (4, 129, 4);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (5, 130, 4);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (6, 131, 4);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (1, 132, 2);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (2, 132, 2);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (3, 133, 2);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (4, 133, 2);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (5, 134, 2);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (6, 134, 2);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (1, 135, 5);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (2, 136, 5);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (3, 137, 5);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (4, 138, 5);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (5, 139, 5);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (6, 140, 5);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (1, 141, 3);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (3, 141, 2);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (2, 142, 3);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (4, 142, 2);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (1, 143, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (2, 144, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (3, 145, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (4, 146, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (5, 147, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (6, 148, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (1, 149, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (2, 150, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (3, 151, 0);
INSERT INTO Concerne (idE, idContrainte, nb_instances_element) VALUES (4, 152, 0);

