/*Création de la table Grille*/
CREATE TABLE Grille(
    idGrille integer AUTO_INCREMENT PRIMARY KEY,
    num_ligne integer,
    num_colonne integer
)
/*Creation de la table Classement*/
CREATE TABLE Classement(
    idCl integer AUTO_INCREMENT PRIMARY KEY,
    nom varchar(100),
    date_Creation varchar(100),
    date_mise_a_jour varchar(100),
    taille_grille_associee integer,
    niveau varchar(100)
)
/*Création de la table Joueur*/
CREATE TABLE Joueur(
    idJoueur integer AUTO_INCREMENT PRIMARY KEY,
    nom varchar(100),
    prenom varchar(100),
    pseudo varchar(100),
    annee_naissance integer
)
ALTER TABLE Joueur ADD CONSTRAINT fk_Joueur_Classement FOREING KEY (idCl) REFERENCES Classement (idCl) ;
/*Creation de la table A_Pour_Grille*/
CREATE TABLE A_Pour_Grille(
    idJoueur integer,
    idGrille integer
);
ALTER TABLE A_Pour_Grille ADD CONSTRAINT fk_A_Pour_Grille_Grille FOREING KEY (idGrille) REFERENCES Grille (idGrille) ;
ALTER TABLE A_Pour_Grille ADD CONSTRAINT fk_A_Pour_Grille_Joueur FOREING KEY (idJoueur) REFERENCES Joueur (idJoueur) ;
/*Création de la table Partie*/
CREATE TABLE Partie(
    idPartie integer AUTO_INCREMENT PRIMARY KEY,
    date_Debut varchar(100),
    eta varchar(100),
    score integer,
    idGrille integer,
    idJoueur integer
);
ALTER TABLE Partie ADD CONSTRAINT fk_Partie_Grille FOREING KEY (idGrille) REFERENCES Grille (idGrille) ;
ALTER TABLE Partie ADD CONSTRAINT fk_Partie_Joueur FOREING KEY (idJoueur) REFERENCES Joueur (idJoueur) ;
/*Création de la table Pioche*/
CREATE TABLE Pioche(
    idP integer AUTO_INCREMENT PRIMARY KEY,
    idPartie integer
);
ALTER TABLE ADD CONSTRAINT fk_Pioche_Partie FOREING KEY(idPartie) REFERENCES Partie (idPartie) ;
/*Création de la table Tuile*/
CREATE TABLE Tuile(
    idT integer AUTO_INCREMENT PRIMARY KEY,
    typeT varchar(100),
    fichierT varchar(100)
)
/*Création de la table Tuile-Contrainte*/
CREATE TABLE Tuile_Contrainte(
    idT integer,
    nb_points integer,
    niveau varchar(100)
);
ALTER TABLE Tuil_Contrainte ADD CONSTRAINT fk_Tuile_Contrainte_Tuile FOREING KEY (idT) REFERENCES Tuile (idT);
/*Création de la table Tuile-Jeu*/
CREATE TABLE Tuile_Jeu(
    idT integer
);
ALTER TABLE Tuil_Jeu ADD CONSTRAINT fk_Tuile_Jeu_Tuile FOREING KEY (idT) REFERENCES Tuile (idT);
/*Creation de la table Element*/
CREATE TABLE Element(
    idE integer AUTO_INCREMENT PRIMARY KEY,
    nom varchar(100),
    couleur varchar(100)
)
/*Création de la table Contrainte_Element*/
CREATE TABLE Contrainte_Element(
    idT integer
);
ALTER TABLE Contrainte_Element ADD CONSTRAINT fk_Contrainte_Element_Tuile FOREING KEY (idT) REFERENCES Tuile (idT);
/*Création de la table Contrainte_Nombre*/
CREATE TABLE Contrainte_Nombre(
    idT integer,
    typeCN varchar(100),
    libelle varchar(100),
    nb_elements integer
);
ALTER TABLE Contrainte_Nombre ADD CONSTRAINT fk_Contrainte_Nombre_Tuile FOREING KEY (idT) REFERENCES Tuile (idT);
/*Creation de la table Contient*/
CREATE TABLE Contient(
    idT integer,
    idGrille
);
ALTER TABLE Contient ADD CONSTRAINT fk_Contient_Grille FOREING KEY (idGrille) REFERENCES Grille (idGrille) ;
ALTER TABLE Contient ADD CONSTRAINT fk_Contient_Tuile FOREING KEY (idT) REFERENCES Tuile (idT) ;
/*Creation de la table A_Pioche*/
CREATE TABLE A_Pioche(
    idP integer,
    idT integer
);
ALTER TABLE A_Pioche ADD CONSTRAINT fk_A_Pioche_Pioche FOREING KEY (idP) REFERENCES Pioche (idP) ;
ALTER TABLE A_Pioche ADD CONSTRAINT fk_A_Pioche_Tuile FOREING KEY (idT) REFERENCES Tuile (idT) ;
/*Creation de la table A_Pour_Element*/
CREATE TABLE A_Pour_Element(
    idE integer,
    idT integer,
    nb_instances integer
);
ALTER TABLE A_Pour_Element ADD CONSTRAINT fk_A_Pour_Element_Element FOREING KEY (idE) REFERENCES Element (idE) ;
ALTER TABLE A_Pour_Element ADD CONSTRAINT fk_A_Pour_Element_Tuile FOREING KEY (idT) REFERENCES Tuile (idT) ;
/*Creation de la table Concerne*/
CREATE TABLE Concerne(
    idE integer,
    idT integer,
    nb_instances_element integer
);
ALTER TABLE Concerne ADD CONSTRAINT fk_Concerne_Element FOREING KEY (idE) REFERENCES Element (idE) ;
ALTER TABLE Concerne ADD CONSTRAINT fk_Concerne_Tuile FOREING KEY (idT) REFERENCES Tuile (idT) ;