CREATE DATABASE ServiceAuto;
GO

USE ServiceAuto;
GO

-- CLIENT

CREATE TABLE Client (
    ID_client INT IDENTITY(1,1) PRIMARY KEY,
    Nume NVARCHAR(50) NOT NULL,
    Prenume NVARCHAR(50) NOT NULL,
    Telefon NVARCHAR(20),
    Email NVARCHAR(100),
    Adresa NVARCHAR(150),
    Data_inregistrarii DATE DEFAULT GETDATE()
);

-- MECANIC

CREATE TABLE Mecanic (
    ID_mecanic INT IDENTITY(1,1) PRIMARY KEY,
    Nume NVARCHAR(50),
    Prenume NVARCHAR(50),
    Specializare NVARCHAR(100),
    Telefon NVARCHAR(20),
    Data_angajarii DATE,
    Salariu DECIMAL(10,2)
);

-- AUTOVEHICUL
CREATE TABLE Autovehicul (
    ID_autovehicul INT IDENTITY(1,1) PRIMARY KEY,
    Marca NVARCHAR(50),
    Model NVARCHAR(50),
    An_fabricatie INT,
    Nr_inmatriculare NVARCHAR(20) UNIQUE,
    VIN NVARCHAR(50) UNIQUE,
    ID_client INT,
    FOREIGN KEY (ID_client) REFERENCES Client(ID_client)
);

-- SERVICIU

CREATE TABLE Serviciu (
    ID_serviciu INT IDENTITY(1,1) PRIMARY KEY,
    Denumire NVARCHAR(100),
    Durata_estimata INT,
    Pret_standard DECIMAL(10,2)
);


-- REPARATIE

CREATE TABLE Reparatie (
    ID_reparatie INT IDENTITY(1,1) PRIMARY KEY,
    Data_reparatie DATE,
    Observatii NVARCHAR(200),
    ID_autovehicul INT,
    ID_mecanic INT,
    FOREIGN KEY (ID_autovehicul) REFERENCES Autovehicul(ID_autovehicul),
    FOREIGN KEY (ID_mecanic) REFERENCES Mecanic(ID_mecanic)
);

-- PIESE

CREATE TABLE Piese (
    ID_piesa INT IDENTITY(1,1) PRIMARY KEY,
    Denumire NVARCHAR(100),
    Producator NVARCHAR(100),
    Pret DECIMAL(10,2),
    Stoc INT
);


-- REPARATIE_PIESA

CREATE TABLE Reparatie_Piesa (
    ID_reparatie INT,
    ID_piesa INT,
    Cantitate INT,
    PRIMARY KEY(ID_reparatie,ID_piesa),
    FOREIGN KEY (ID_reparatie) REFERENCES Reparatie(ID_reparatie),
    FOREIGN KEY (ID_piesa) REFERENCES Piese(ID_piesa)
);

-- REPARATIE_SERVICIU

CREATE TABLE Reparatie_Serviciu (
    ID_reparatie INT,
    ID_serviciu INT,
    PRIMARY KEY(ID_reparatie,ID_serviciu),
    FOREIGN KEY (ID_reparatie) REFERENCES Reparatie(ID_reparatie),
    FOREIGN KEY (ID_serviciu) REFERENCES Serviciu(ID_serviciu)
);


-- FACTURA

CREATE TABLE Factura (
    ID_factura INT IDENTITY(1,1) PRIMARY KEY,
    Data_emitere DATE,
    Total DECIMAL(12,2),
    Metoda_plata NVARCHAR(50),
    ID_client INT,
    FOREIGN KEY (ID_client) REFERENCES Client(ID_client)
);


-- PROGRAMARE

CREATE TABLE Programare (
    ID_programare INT IDENTITY(1,1) PRIMARY KEY,
    Data_programare DATE,
    Ora_programare TIME,
    Status NVARCHAR(30),
    ID_autovehicul INT,
    ID_mecanic INT,
    FOREIGN KEY (ID_autovehicul) REFERENCES Autovehicul(ID_autovehicul),
    FOREIGN KEY (ID_mecanic) REFERENCES Mecanic(ID_mecanic)
);



-- VIEW-URI

CREATE VIEW V_Istoric_Reparatii_Client AS
SELECT c.Nume,c.Prenume,a.Marca,a.Model,r.Data_reparatie,r.Observatii
FROM Client c
JOIN Autovehicul a ON c.ID_client=a.ID_client
JOIN Reparatie r ON a.ID_autovehicul=r.ID_autovehicul;

CREATE VIEW V_Activitate_Mecanici AS
SELECT m.Nume,m.Prenume,COUNT(r.ID_reparatie) AS Numar_Reparatii
FROM Mecanic m
LEFT JOIN Reparatie r ON m.ID_mecanic=r.ID_mecanic
GROUP BY m.Nume,m.Prenume;

CREATE VIEW V_Cost_Piese_Reparatie AS
SELECT r.ID_reparatie,p.Denumire,rp.Cantitate,p.Pret,
rp.Cantitate*p.Pret AS Cost_Total
FROM Reparatie r
JOIN Reparatie_Piesa rp ON r.ID_reparatie=rp.ID_reparatie
JOIN Piese p ON rp.ID_piesa=p.ID_piesa;


select * from V_Cost_Piese_Reparatie




INSERT INTO Client (Nume, Prenume, Telefon, Email, Adresa)
VALUES
('Popescu','Ion','069111111','ion@email.com','Chisinau'),
('Ionescu','Maria','069222222','maria@email.com','Balti'),
('Rusu','Andrei','069333333','andrei@email.com','Cahul'),
('Morar','Elena','069444444','elena@email.com','Orhei'),
('Luca','Daniel','069555555','daniel@email.com','Ungheni');


INSERT INTO Mecanic VALUES
('Popa','Cristian','Motor','060111111','2020-01-10',12000),
('Balan','Mihai','Electrica','060222222','2019-03-15',11000),
('Sandu','Victor','Transmisie','060333333','2021-06-20',10500),
('Toma','Alex','Vopsitorie','060444444','2018-02-01',10000),
('Radu','Iulian','Diagnoza','060555555','2022-09-01',9500);

INSERT INTO Autovehicul VALUES
('BMW','X5',2018,'MD111AAA','VIN111',1),
('Audi','A4',2017,'MD222BBB','VIN222',2),
('Mercedes','C200',2019,'MD333CCC','VIN333',3),
('Toyota','Corolla',2016,'MD444DDD','VIN444',4),
('Ford','Focus',2015,'MD555EEE','VIN555',5);


INSERT INTO Serviciu VALUES
('Schimb ulei',60,800),
('Diagnoza computerizata',30,500),
('Schimb frane',120,1500),
('Revizie generala',180,2500),
('Vopsire bara',240,2000);


INSERT INTO Reparatie VALUES
('2026-01-10','Schimb ulei si filtre',1,1),
('2026-01-15','Problema electrica',2,2),
('2026-01-20','Schimb ambreiaj',3,3),
('2026-01-25','Revizie completa',4,4),
('2026-02-01','Diagnoza eroare motor',5,5);



INSERT INTO Piese VALUES
('Filtru ulei','Bosch',200,50),
('Placute frana','Brembo',800,30),
('Ambreiaj','Valeo',1500,20),
('Baterie','Varta',1200,15),
('Filtru aer','Mann',150,40);

INSERT INTO Piese VALUES
('Filtru ulei','Bosch',200,50),
('Placute frana','Brembo',800,30),
('Ambreiaj','Valeo',1500,20),
('Baterie','Varta',1200,15),
('Filtru aer','Mann',150,40);


INSERT INTO Reparatie_Piesa VALUES
(1,1,1),
(2,4,1),
(3,3,1),
(4,2,4),
(5,5,1);



INSERT INTO Reparatie_Serviciu VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,2);


INSERT INTO Factura VALUES
('2026-01-11',1000,'Card',1),
('2026-01-16',1200,'Cash',2),
('2026-01-21',2000,'Transfer',3),
('2026-01-26',3000,'Card',4),
('2026-02-02',700,'Cash',5);


INSERT INTO Programare VALUES
('2026-03-01','10:00','Finalizata',1,1),
('2026-03-02','11:00','Finalizata',2,2),
('2026-03-03','12:00','Finalizata',3,3),
('2026-03-04','13:00','In asteptare',4,4),
('2026-03-05','14:00','Programata',5,5);




USE ServiceAuto;
GO

-- CLIENT
SELECT * FROM Client;

-- MECANIC
SELECT * FROM Mecanic;

-- AUTOVEHICUL
SELECT * FROM Autovehicul;

-- SERVICIU
SELECT * FROM Serviciu;

-- REPARATIE
SELECT * FROM Reparatie;

-- PIESE
SELECT * FROM Piese;

-- REPARATIE_PIESA
SELECT * FROM Reparatie_Piesa;

-- REPARATIE_SERVICIU
SELECT * FROM Reparatie_Serviciu;

-- FACTURA
SELECT * FROM Factura;

-- PROGRAMARE
SELECT * FROM Programare;





--Crearea și monitorizarea copiilor de siguranță (BACKUP)--


--Backup complet

BACKUP DATABASE ServiceAuto
TO DISK = 'C:\Backup\ServiceAuto_full.bak'
WITH INIT, NAME = 'Backup complet ServiceAuto';

--Backup diferențial

BACKUP DATABASE ServiceAuto
TO DISK = 'C:\Backup\ServiceAuto_diff.bak'
WITH DIFFERENTIAL;

--Backup jurnal tranzacții

BACKUP LOG ServiceAuto
TO DISK = 'C:\Backup\ServiceAuto_log.trn';

--Monitorizare backup-uri

SELECT 
    database_name,
    backup_start_date,
    backup_finish_date,
    type
FROM msdb.dbo.backupset
WHERE database_name = 'ServiceAuto';


--2. Recuperarea bazei de date (RESTORE)--

--Restaurare FULL

RESTORE DATABASE ServiceAuto
FROM DISK = 'C:\Backup\ServiceAuto_full.bak'
WITH REPLACE;

--Restaurare FULL + DIFFERENTIAL

-- Full
RESTORE DATABASE ServiceAuto
FROM DISK = 'C:\Backup\ServiceAuto_full.bak'
WITH NORECOVERY;

-- Differential
RESTORE DATABASE ServiceAuto
FROM DISK = 'C:\Backup\ServiceAuto_diff.bak'
WITH RECOVERY;


--3. Protecția bazei de date--

--Creare login (server)

CREATE LOGIN user_service
WITH PASSWORD = 'Parola123!';

USE ServiceAuto;

CREATE USER user_service FOR LOGIN user_service;


--4. Drepturi și niveluri de acces--

ALTER ROLE db_datareader ADD MEMBER user_service;

ALTER ROLE db_datawriter ADD MEMBER user_service;

--roluri select

GRANT SELECT ON Client TO user_service;

--insert

GRANT INSERT ON Programare TO user_service;

--delete

DENY DELETE ON Client TO user_service;



--Configurarea SGBD pentru securitate--

CREATE LOGIN user_secure
WITH PASSWORD = 'ParolaComplexa123!',
CHECK_POLICY = ON;

--Criptare bază de date

-- Master key
CREATE MASTER KEY ENCRYPTION BY PASSWORD = 'ParolaFoartePuternica!';

-- Certificat
CREATE CERTIFICATE CertificatDB
WITH SUBJECT = 'Protectie DB';

-- Cheie criptare
USE ServiceAuto;

CREATE DATABASE ENCRYPTION KEY
WITH ALGORITHM = AES_256
ENCRYPTION BY SERVER CERTIFICATE CertificatDB;

-- Activare criptare
ALTER DATABASE ServiceAuto
SET ENCRYPTION ON;

--Audit

SELECT 
    server_principal_name,
    database_name,
    action_id,
    event_time
FROM sys.fn_get_audit_file('C:\Audit\*', DEFAULT, DEFAULT);







--Funcție pentru generare cod Client

CREATE FUNCTION dbo.fn_GenerareCodClient()
RETURNS NVARCHAR(20)
AS
BEGIN
    DECLARE @Cod NVARCHAR(20)

    SELECT @Cod = 'CL' + CAST(ISNULL(MAX(ID_client),0)+1 AS NVARCHAR)
    FROM Client

    RETURN @Cod
END
GO



--Funcție pentru generare cod Factură

CREATE FUNCTION dbo.fn_GenerareCodFactura()
RETURNS NVARCHAR(20)
AS
BEGIN
    DECLARE @Cod NVARCHAR(20)

    SELECT @Cod = 'FACT' + CAST(ISNULL(MAX(ID_factura),0)+1 AS NVARCHAR)
    FROM Factura

    RETURN @Cod
END
GO


--Procedură inserare Client

CREATE PROCEDURE sp_AdaugaClient
    @Nume NVARCHAR(50),
    @Prenume NVARCHAR(50),
    @Telefon NVARCHAR(20),
    @Email NVARCHAR(100),
    @Adresa NVARCHAR(150)
AS
BEGIN
    INSERT INTO Client(Nume,Prenume,Telefon,Email,Adresa)
    VALUES(@Nume,@Prenume,@Telefon,@Email,@Adresa)
END
GO

EXEC sp_AdaugaClient 
'Maftei','Alisa','069999999','mihai@email.com','Chisinau';

SELECT *FROM Client

--Procedură inserare Reparatie

CREATE PROCEDURE sp_AdaugaReparatie
    @Data DATE,
    @Observatii NVARCHAR(200),
    @ID_autovehicul INT,
    @ID_mecanic INT
AS
BEGIN
    INSERT INTO Reparatie(Data_reparatie,Observatii,ID_autovehicul,ID_mecanic)
    VALUES(@Data,@Observatii,@ID_autovehicul,@ID_mecanic)
END
GO


--Procedură generare Factură automată

CREATE PROCEDURE sp_GenerareFactura
    @ID_client INT,
    @Metoda NVARCHAR(50)
AS
BEGIN
    DECLARE @Total DECIMAL(12,2)

    SELECT @Total = SUM(rp.Cantitate * p.Pret)
    FROM Reparatie r
    JOIN Autovehicul a ON r.ID_autovehicul = a.ID_autovehicul
    JOIN Reparatie_Piesa rp ON r.ID_reparatie = rp.ID_reparatie
    JOIN Piese p ON rp.ID_piesa = p.ID_piesa
    WHERE a.ID_client = @ID_client

    INSERT INTO Factura(Data_emitere,Total,Metoda_plata,ID_client)
    VALUES(GETDATE(),ISNULL(@Total,0),@Metoda,@ID_client)
END
GO

SELECT * 
FROM Factura
ORDER BY ID_factura DESC 


--Afișare reparații pentru fiecare client

SELECT c.Nume, c.Prenume,
       (SELECT COUNT(*)
        FROM dbo.Reparatie r
        JOIN dbo.Autovehicul a 
             ON r.ID_autovehicul = a.ID_autovehicul
        WHERE a.ID_client = c.ID_client) AS Total_Reparatii
FROM dbo.Client c;


--Mecanicii care au peste media reparațiilor

SELECT m.Nume, m.Prenume, COUNT(r.ID_reparatie) AS Nr_Reparatii
FROM Mecanic m
JOIN Reparatie r ON m.ID_mecanic=r.ID_mecanic
GROUP BY m.Nume,m.Prenume
HAVING COUNT(r.ID_reparatie) >
(
    SELECT AVG(Nr)
    FROM
    (
        SELECT COUNT(ID_reparatie) AS Nr
        FROM Reparatie
        GROUP BY ID_mecanic
    ) AS T
);


--Total cost piese pe fiecare reparație

SELECT r.ID_reparatie,
       SUM(rp.Cantitate * p.Pret) AS Total_Reparatie
FROM Reparatie r
JOIN Reparatie_Piesa rp ON r.ID_reparatie=rp.ID_reparatie
JOIN Piese p ON rp.ID_piesa=p.ID_piesa
GROUP BY r.ID_reparatie;


--Subtotaluri și Total General

SELECT a.Marca,
       SUM(rp.Cantitate * p.Pret) AS Total_Cost
FROM Reparatie r
JOIN Autovehicul a ON r.ID_autovehicul=a.ID_autovehicul
JOIN Reparatie_Piesa rp ON r.ID_reparatie=rp.ID_reparatie
JOIN Piese p ON rp.ID_piesa=p.ID_piesa
GROUP BY ROLLUP(a.Marca);


--Interogare complexă pentru raport final proiect


SELECT c.Nume + ' ' + c.Prenume AS Client,
       a.Marca + ' ' + a.Model AS Masina,
       SUM(rp.Cantitate*p.Pret) AS Total_Piese,
       COUNT(DISTINCT r.ID_reparatie) AS Nr_Reparatii
FROM Client c
JOIN Autovehicul a ON c.ID_client=a.ID_client
JOIN Reparatie r ON a.ID_autovehicul=r.ID_autovehicul
JOIN Reparatie_Piesa rp ON r.ID_reparatie=rp.ID_reparatie
JOIN Piese p ON rp.ID_piesa=p.ID_piesa
GROUP BY c.Nume,c.Prenume,a.Marca,a.Model;


