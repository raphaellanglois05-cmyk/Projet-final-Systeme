PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE Cours_inscrit_noteobtenue (
    Id_c INTEGER PRIMARY KEY AUTOINCREMENT,
    No_etudiant TEXT NOT NULL,
    Nom_e TEXT,
    Prenom_e TEXT,
    Code_f TEXT NOT NULL,
    Section_f TEXT,
    Niveau_f TEXT,
    Nom_cours TEXT NOT NULL,
    Code_cours TEXT NOT NULL,
    Type_evaluation_c TEXT,
    Note_obtenue REAL,
    FOREIGN KEY (No_etudiant)
	REFERENCES Liste_etudiants(No_etudiant)
);
INSERT INTO Cours_inscrit_noteobtenue VALUES(1,'IUS001','Pierre','Jean','INFO','Informatique','2e année','Programmation Bash','INF201','Examen',85.5);
INSERT INTO Cours_inscrit_noteobtenue VALUES(2,'IUS002','Joseph','Marie','GEST','Gestion','1re année','Comptabilité générale','GES101','Examen',78.5);
INSERT INTO Cours_inscrit_noteobtenue VALUES(3,'IUS003','Louis','Anne','INFO','Informatique','2e année','Programmation Bash','INF201','Examen',90.0);
INSERT INTO Cours_inscrit_noteobtenue VALUES(4,'IUS004','Charles','Marc','GEST','Gestion','1re année','Comptabilité générale','GES101','Examen',75.0);
INSERT INTO Cours_inscrit_noteobtenue VALUES(5,'IUS005','Langlois','Raphael','INFO','Informatique','3e année','Programmation Bash','INF201','Examen',90.0);
INSERT INTO Cours_inscrit_noteobtenue VALUES(6,'IUS006','St Juste','Rood Shaina','INFO','Informatique','2e année','Programmation Bash','INF201','Examen',88.0);
CREATE TABLE Rapport_Economat (
    Idcompte_e INTEGER PRIMARY KEY AUTOINCREMENT,
    No_etudiant TEXT NOT NULL,
    Prix_annee_acad REAL NOT NULL,
    Balance_Payee REAL DEFAULT 0,
    Balance_due REAL NOT NULL,
    FOREIGN KEY (No_etudiant)
        REFERENCES Liste_etudiants(No_etudiant)
);
INSERT INTO Rapport_Economat VALUES(1,'IUS001',1000.0,600.0,400.0);
INSERT INTO Rapport_Economat VALUES(2,'IUS002',900.0,900.0,0.0);
INSERT INTO Rapport_Economat VALUES(3,'IUS003',850.0,500.0,350.0);
INSERT INTO Rapport_Economat VALUES(4,'IUS004',900.0,900.0,0.0);
INSERT INTO Rapport_Economat VALUES(5,'IUS005',880.0,800.0,80.0);
INSERT INTO Rapport_Economat VALUES(6,'IUS006',800.0,600.0,200.0);
PRAGMA writable_schema=ON;
CREATE TABLE IF NOT EXISTS sqlite_sequence(name,seq);
DELETE FROM sqlite_sequence;
INSERT INTO sqlite_sequence VALUES('Cours_inscrit_noteobtenue',6);
INSERT INTO sqlite_sequence VALUES('Rapport_Economat',6);
PRAGMA writable_schema=OFF;
COMMIT;
