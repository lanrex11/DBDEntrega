--INTEGRITATE MURRIZTAPENAK

--1: Ibilgailua konpondua ==> Hasiera_Data < Bukaera_Data
ALTER TABLE KONPONKETA
ADD CONSTRAINT KONPONKETA_DATA
CHECK (Bukaera_Data IS NULL OR Hasiera_Data < Bukaera_Data);

-- Baldintza hausten duena: bukaera hasierara baino lehen 
INSERT INTO KONPONKETA (Bastidore_zenbakia, Hasiera_data, Bukaera_data, GNAN, MNAN) VALUES ('BAS-006', DATE '2026-12-01', DATE '2026-11-30', '11111111A', '55555555E'); 

--2 Baimen urtea
ALTER TABLE BAIMENA
ADD CONSTRAINT BAIMEN_URTEA
CHECK (Jaurtitze_Data < Iraungitze_Data);

-- Baldintza hausten duena: iraungitze data jaurtitze data baino lehen 
INSERT INTO BAIMENA (Mota, NAN, Jaurtitze_Data, Iraungitze_Data) VALUES ('A2', '88888888H', DATE '2026-10-10', DATE '2012-10-10');

--3 Hilabete egokiak
ALTER TABLE LANGILE_SARITUAK ADD CONSTRAINT LS_HILABETEA_CK CHECK (Hilabetea IN 
('Urtarrila','Otsaila','Martxoa','Apirila','Maiatza','Ekaina', 
 'Uztaila','Abuztua','Iraila','Urria','Azaroa','Abendua')); 
 
 -- Baldintza hausten duena: iraungitze data jaurtitze data baino lehen 
INSERT INTO LANGILE_SARITUAK (NAN, Diru_Kopurua, Hilabetea) VALUES ('88888888H', 500, 'URT')

--4: Karroreria mota --> Ate kopurua 
ALTER TABLE AUTOA
ADD CONSTRAINT AUTOA_KARROZERIA_ATEAK
CHECK (
    (Karrozeria_mota <> 'Coupé' OR Ateak = 2)
    AND
    (Karrozeria_mota <> 'Sedan' OR Ateak = 4)
    AND
    (Karrozeria_mota <> 'Familiarra' OR Ateak = 5)
);
--Ibilgailu berria
INSERT INTO IBILGAILUA (Bastidore_zenbakia, Matrikula, Matrikulazio_urtea, Transmisioa, Motor_izena, NAN, Noiztik) 
    VALUES ('BAS-007', '1234 CBA', 2026, 'Eskuzkoa',    'TSI-2.0',     '22222222B', DATE '2026-12-7');
--Erorea: Famimiliar 4 ate
INSERT INTO AUTOA (Bastidore_zenbakia, Ateak, Karrozeria_mota, Maletegiaren_bolumena) 
    VALUES ('BAS-007', 4, 'Familiarra', 450.00);
--Ondo: Familiar 5 ate
INSERT INTO AUTOA (Bastidore_zenbakia, Ateak, Karrozeria_mota, Maletegiaren_bolumena) 
    VALUES ('BAS-007', 5, 'Familiarra', 450.00);

--5: Ate kopurua 1 eta 7 artean
ALTER TABLE AUTOA
ADD CONSTRAINT AUTOA_ATE_KOP
CHECK (Ateak BETWEEN 1 AND 7)
ENABLE NOVALIDATE;

INSERT INTO IBILGAILUA (Bastidore_zenbakia, Matrikula, Matrikulazio_urtea, Transmisioa, Motor_izena, NAN, Noiztik) 
    VALUES ('BAST067', '1234 CAA', 2026, 'Eskuzkoa',    'TSI-2.0',     '22222222B', DATE '2026-12-7');
--Arazoak
INSERT INTO AUTOA VALUES ('BAST067', 8, 'Gran Coupé', 600.00);
INSERT INTO AUTOA VALUES ('BAST067', 0, 'Gran Coupé', 600.00);
--Ondo
INSERT INTO AUTOA VALUES ('BAST067', 7, 'Limusina', 600.00);


--6: PK aldatu baimen-berritzeak onartzeko
ALTER TABLE BAIMENA 
    DROP PRIMARY KEY; 
ALTER TABLE BAIMENA 
    ADD CONSTRAINT BAIMENA_PK 
    PRIMARY KEY (Mota, NAN, Jaurtitze_data); 
    

--PK aldatu baino lehen arazoa, ondoren ondo.
INSERT INTO BAIMENA (Mota, NAN, Jaurtitze_data, Iraungitze_data)
  VALUES ('B',  '11111111A', DATE '2029-04-15', NULL);


--7 NAN formatu egokia:
ALTER TABLE PERTSONA
ADD CONSTRAINT NAN_FORMATUA
CHECK (REGEXP_LIKE(NAN, '^[0-9]{8}[A-Z]$'));
--Ona
INSERT INTO PERTSONA (NAN, Izena, Abizena1, Jaiotze_data) VALUES ('84726351Z', 'Ane', 'Etxeberria', DATE '2004-05-17');
-- Gaizki, 7 digitu
INSERT INTO PERTSONA (NAN, Izena, Abizena1, Jaiotze_data) VALUES ('8472635Z', 'Unai', 'Aranburu', DATE '2003-11-02');