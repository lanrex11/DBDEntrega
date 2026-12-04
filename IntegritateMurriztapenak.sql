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