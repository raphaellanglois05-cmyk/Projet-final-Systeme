CREATE TABLE students (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    faculte TEXT NOT NULL,
    course TEXT NOT NULL,
    year INTEGER NOT NULL,
    gpa REAL NOT NULL
);

INSERT INTO students (name, faculte, course, year, gpa)
VALUES
('Jean Pierre', 'Informatique', 'Programmation', 2, 85.5),
('Marie Joseph', 'Gestion', 'Comptabilite', 1, 78.5),
('Paul Charles', 'Informatique', 'Reseaux', 3, 90.0);
