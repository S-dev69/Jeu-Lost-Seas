DROP SCHEMA IF EXISTS données_jeuTest01;
CREATE SCHEMA données_jeuTest01;
SET search_path TO données_jeuTest01;

/* Création de la table Grille */
CREATE TABLE Grille (
    idGrille INTEGER,
    dimension INTEGER,
    niveau varchar(50),
    PRIMARY KEY (idGrille)
);

/* Création de la table Classement */
CREATE TABLE Classement (
    idCl INTEGER PRIMARY KEY,
    nom VARCHAR(100),
    date_Creation VARCHAR(100),
    date_mise_a_jour VARCHAR(100),
    taille_grille_associee INTEGER,
    niveau VARCHAR(100)
);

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

/* Création de la table A_Pour_Grille */
CREATE TABLE A_Pour_Grille (
    idJoueur INTEGER,
    idGrille INTEGER,
    PRIMARY KEY (idJoueur, idGrille),
    FOREIGN KEY (idGrille) REFERENCES Grille(idGrille),
    FOREIGN KEY (idJoueur) REFERENCES Joueur(idJoueur)
);

/* Création de la table Partie */
CREATE TABLE Partie (
    idPartie INTEGER PRIMARY KEY,
    date_Debut VARCHAR(100),
    etat VARCHAR(100),
    score INTEGER,
    idGrille INTEGER,
    idJoueur INTEGER,
    FOREIGN KEY (idGrille) REFERENCES Grille(idGrille),
    FOREIGN KEY (idJoueur) REFERENCES Joueur(idJoueur)
);

/* Création de la table Pioche */
CREATE TABLE Pioche (
    idP INTEGER PRIMARY KEY,
    idPartie INTEGER,
    FOREIGN KEY (idPartie) REFERENCES Partie(idPartie)
);

/* Création de la table Tuile */
CREATE TABLE Tuile (
    idT INTEGER PRIMARY KEY,
    typeT VARCHAR(100),
    fichierT VARCHAR(100)
);

/* Création de la table Tuile_Jeu */
CREATE TABLE Tuile_Jeu (
    idT INTEGER PRIMARY KEY,
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

/* Création de la table Tour */
CREATE TABLE Tour (
    idPartie INTEGER,
    num_tour INTEGER,
    dimension_grille INTEGER,
    idT INTEGER,
    PRIMARY KEY (idPartie, num_tour),
    FOREIGN KEY (idPartie) REFERENCES Partie(idPartie),
    FOREIGN KEY (idT) REFERENCES Tuile_Jeu(idT)
);

/*Création de la table Contrainte*/
CREATE TABLE Contrainte (
    idContrainte INTEGER PRIMARY KEY
);

/* Création de la table Tuile_Contrainte */
CREATE TABLE Tuile_Contrainte (
    idT INTEGER PRIMARY KEY,
    nb_points INTEGER,
    niveau VARCHAR(100),
    idContrainte INTEGER,
    FOREIGN KEY (idT) REFERENCES Tuile(idT),
    FOREIGN KEY (idContrainte) REFERENCES Contrainte(idContrainte)
);

/* Création de la table Element */
CREATE TABLE Element (
    idE INTEGER PRIMARY KEY,
    nom VARCHAR(100),
    couleur VARCHAR(100)
);

/* Création de la table Contrainte_Element */
CREATE TABLE Contrainte_Element (
    idContrainte INTEGER PRIMARY KEY,
    FOREIGN KEY (idContrainte) REFERENCES Contrainte(idContrainte)
);

/* Création de la table Contrainte_Nombre */
CREATE TABLE Contrainte_Nombre (
    idContrainte INTEGER PRIMARY KEY,
    typeCN VARCHAR(100),
    libelle VARCHAR(100),
    nb_elements INTEGER,
    FOREIGN KEY (idContrainte) REFERENCES Contrainte(idContrainte)
);

/* Création de la table Contient */
CREATE TABLE Contient (
    idT INTEGER,
    idGrille INTEGER,
    dimension INTEGER,
    PRIMARY KEY (idT, idGrille),
    FOREIGN KEY (idGrille) REFERENCES Grille(idGrille),
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

/* Création de la table A_Pioche */
CREATE TABLE A_Pioche (
    idP INTEGER,
    idT INTEGER,
    nb_tuiles_decouverte INTEGER,
    PRIMARY KEY (idP, idT),
    FOREIGN KEY (idP) REFERENCES Pioche(idP),
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

/* Création de la table A_Pour_Element */
CREATE TABLE A_Pour_Element (
    idE INTEGER,
    idT INTEGER,
    nb_instances INTEGER,
    PRIMARY KEY (idE, idT),
    FOREIGN KEY (idE) REFERENCES Element(idE),
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

/* Création de la table Concerne */
CREATE TABLE Concerne (
    idE INTEGER,
    idContrainte INTEGER,
    nb_instances_element INTEGER,
    PRIMARY KEY (idE, idContrainte),
    FOREIGN KEY (idE) REFERENCES Element(idE),
    FOREIGN KEY (idContrainte) REFERENCES Contrainte(idContrainte)
);
