CREATE TABLE IF NOT EXISTS Employees (
    ID INTEGER PRIMARY KEY AUTOINCREMENT,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    Role TEXT NOT NULL
);

INSERT INTO Employees (FirstName, LastName, Role) VALUES ('Ali', 'Hassan', 'Software Engineer');
INSERT INTO Employees (FirstName, LastName, Role) VALUES ('Ata', 'Rahman', 'Full Stack Developer');
INSERT INTO Employees (FirstName, LastName, Role) VALUES ('Murtaza', 'Khan', 'DevOps Engineer');
INSERT INTO Employees (FirstName, LastName, Role) VALUES ('Alishbaa', 'Ali', 'UI/UX Designer');
INSERT INTO Employees (FirstName, LastName, Role) VALUES ('Bilal', 'Malik', 'Data Analyst');
INSERT INTO Employees (FirstName, LastName, Role) VALUES ('Maemoonaa', 'Syed', 'Project Manager');
