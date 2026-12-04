--1.Ariketa
CREATE OR REPLACE VIEW MOTOR_INDARTSUAK AS
SELECT Motor_Izena, Erregaia, Bolumena, Potentzia
FROM MOTOR
WHERE Potentzia >= 100
WITH CHECK OPTION;

INSERT INTO MOTOR_INDARTSUAK VALUES('Hibridoa-60', 'Hibridoa', 1.20, 60);

INSERT INTO MOTOR_INDARTSUAK VALUES('Diesel-180', 'Diesel', 3.00, 180);

select * from MOTOR_INDARTSUAK;

--2.Ariketa
CREATE OR REPLACE VIEW PERTSONA_GIDA_BAIMENA AS
SELECT p.NAN, p.Izena, b.Mota, b.Iraungitze_data
FROM PERTSONA p INNER JOIN BAIMENA b ON p.NAN = b.NAN;

select * from PERTSONA_GIDA_BAIMENA


--3.Ariketa
CREATE OR REPLACE VIEW IBILGAILU_INDARTSUAK AS
SELECT I.Matrikula, MI.Motor_Izena, MI.Erregaia, P.NAN, P.Izena, P.Abizena1, P.Abizena2
FROM MOTOR_INDARTSUAK MI INNER JOIN IBILGAILUA I ON MI.Motor_Izena = I.Motor_Izena 
    INNER JOIN GIDATZEN_DU G ON G.Bastidore_Zenbakia = I.Bastidore_Zenbakia
    INNER JOIN PERTSONA P ON P.NAN = G.NAN  
ORDER BY I.Matrikula;

select * from ibilgailu_indartsuak;
