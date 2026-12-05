--INTEGRITATE MURRIZTAPENAK

--1: Ibilgailua konpondua ==> Hasiera_Data < Bukaera_Data
ALTER TABLE KONPONKETA
ADD CONSTRAINT KONPONKETA_DATA
CHECK (Bukaera_Data IS NULL OR Hasiera_Data < Bukaera_Data);

-- Baldintza hausten duena: bukaera hasierara baino lehen 
INSERT INTO KONPONKETA (Bastidore_zenbakia, Hasiera_data, Bukaera_data, GNAN, MNAN) VALUES ('BAS-006', DATE '2026-12-01', DATE '2026-11-30', '11111111A', '55555555E'); 

--2
ALTER TABLE BAIMENA
ADD CONSTRAINT BAIMEN_URTEA
CHECK (Jaurtitze_Data < Iraungitze_Data);

-- Baldintza hausten duena: iraungitze data jaurtitze data baino lehen 
INSERT INTO BAIMENA (Mota, NAN, Jaurtitze_Data, Iraungitze_Data) VALUES ('A2', '88888888H', DATE '2026-10-10', DATE '2012-10-10');

--3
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
--Baldintza hausten dutenak
INSERT INTO AUTOA VALUES ('BAST004', 4, 'Coupé', 350.50);
INSERT INTO AUTOA VALUES ('BAST005', 2, 'Sedan', 450.00);
INSERT INTO AUTOA VALUES ('BAST006', 4, 'Familiarra', 600.00);

--5: Ate kopurua 1 eta 7 artean
ALTER TABLE AUTOA
ADD CONSTRAINT AUTOA_ATE_KOP
CHECK (Ateak BETWEEN 1 AND 7);

INSERT INTO AUTOA VALUES ('BAST067', 8, 'Gran Coupé', 600.00);

--6: PK aldatu baimen-berritzeak onartzeko
ALTER TABLE BAIMENA 
    DROP PRIMARY KEY; 
ALTER TABLE BAIMENA 
    ADD CONSTRAINT BAIMENA_PK 
    PRIMARY KEY (Mota, NAN, Jaurtitze_data); 

