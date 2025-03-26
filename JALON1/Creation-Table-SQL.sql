/* Création de la table Grille */
CREATE TABLE Grille (
    idGrille INTEGER AUTO_INCREMENT PRIMARY KEY,
    num_ligne INTEGER,
    num_colonne INTEGER
);

/* Création de la table Classement */
CREATE TABLE Classement (
    idCl INTEGER AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    date_Creation DATE,
    date_mise_a_jour DATE,
    taille_grille_associee INTEGER,
    niveau VARCHAR(100)
);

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
    idPartie INTEGER AUTO_INCREMENT PRIMARY KEY,
    date_Debut DATE,
    etat VARCHAR(100),
    score INTEGER,
    idGrille INTEGER,
    idJoueur INTEGER,
    FOREIGN KEY (idGrille) REFERENCES Grille(idGrille),
    FOREIGN KEY (idJoueur) REFERENCES Joueur(idJoueur)
);

/* Création de la table Pioche */
CREATE TABLE Pioche (
    idP INTEGER AUTO_INCREMENT PRIMARY KEY,
    idPartie INTEGER,
    FOREIGN KEY (idPartie) REFERENCES Partie(idPartie)
);

/* Création de la table Tuile */
CREATE TABLE Tuile (
    idT INTEGER AUTO_INCREMENT PRIMARY KEY,
    typeT VARCHAR(100),
    fichierT VARCHAR(100)
);

/* Création de la table Tuile-Contrainte */
CREATE TABLE Tuile_Contrainte (
    idT INTEGER PRIMARY KEY,
    nb_points INTEGER,
    niveau VARCHAR(100),
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

/* Création de la table Tuile-Jeu */
CREATE TABLE Tuile_Jeu (
    idT INTEGER PRIMARY KEY,
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

/* Création de la table Element */
CREATE TABLE Element (
    idE INTEGER AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    couleur VARCHAR(100)
);

/* Création de la table Contrainte_Element */
CREATE TABLE Contrainte_Element (
    idT INTEGER PRIMARY KEY,
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

/* Création de la table Contrainte_Nombre */
CREATE TABLE Contrainte_Nombre (
    idT INTEGER PRIMARY KEY,
    typeCN VARCHAR(100),
    libelle VARCHAR(100),
    nb_elements INTEGER,
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

/* Création de la table Contient */
CREATE TABLE Contient (
    idT INTEGER,
    idGrille INTEGER,
    PRIMARY KEY (idT, idGrille),
    FOREIGN KEY (idGrille) REFERENCES Grille(idGrille),
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);

/* Création de la table A_Pioche */
CREATE TABLE A_Pioche (
    idP INTEGER,
    idT INTEGER,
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
    idT INTEGER,
    nb_instances_element INTEGER,
    PRIMARY KEY (idE, idT),
    FOREIGN KEY (idE) REFERENCES Element(idE),
    FOREIGN KEY (idT) REFERENCES Tuile(idT)
);
