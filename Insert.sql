-- =========================
-- PERTSONA
-- =========================
INSERT INTO PERTSONA (NAN, Izena, Abizena1, Abizena2, Jaiotze_data) VALUES ('11111111A', 'Mikel', 'Etxeberria', 'Goikoetxea',  DATE '1985-03-12');
INSERT INTO PERTSONA (NAN, Izena, Abizena1, Abizena2, Jaiotze_data) VALUES ('22222222B', 'Ane',   'Garmendia',  'Urrutia',     DATE '1990-07-25');
INSERT INTO PERTSONA (NAN, Izena, Abizena1, Abizena2, Jaiotze_data) VALUES ('33333333C', 'Jon',   'Aguirre',    'Zubiria',     DATE '1978-11-02');
INSERT INTO PERTSONA (NAN, Izena, Abizena1, Abizena2, Jaiotze_data) VALUES ('44444444D', 'Leire', 'Ibarra',     'Mendizabal',  DATE '1995-01-30');
INSERT INTO PERTSONA (NAN, Izena, Abizena1, Abizena2, Jaiotze_data) VALUES ('55555555E', 'Iker',  'Larrañaga',  'Etxebarria',  DATE '1982-09-14');
INSERT INTO PERTSONA (NAN, Izena, Abizena1, Abizena2, Jaiotze_data) VALUES ('66666666F', 'Maite', 'Olabarria',  'Arana',       DATE '1988-05-19');
INSERT INTO PERTSONA (NAN, Izena, Abizena1, Abizena2, Jaiotze_data) VALUES ('77777777G', 'Unai',  'Sarasola',   'Zurutuza',    DATE '1975-12-08');
INSERT INTO PERTSONA (NAN, Izena, Abizena1, Abizena2, Jaiotze_data) VALUES ('88888888H', 'Nerea', 'Uriarte',    'Lasa',        DATE '1992-04-03');
INSERT INTO PERTSONA (NAN, Izena, Abizena1, Abizena2, Jaiotze_data) VALUES ('99999999I', 'Joseba', 'Agirre',    'Lasa',        DATE '1960-03-20');

-- =========================
-- TELEFONO_ZENBAKIA
-- =========================
INSERT INTO TELEFONO_ZENBAKIA (NAN, Tfno_zbkia) VALUES ('11111111A', '944111111');
INSERT INTO TELEFONO_ZENBAKIA (NAN, Tfno_zbkia) VALUES ('11111111A', '600111111');
INSERT INTO TELEFONO_ZENBAKIA (NAN, Tfno_zbkia) VALUES ('22222222B', '944222222');
INSERT INTO TELEFONO_ZENBAKIA (NAN, Tfno_zbkia) VALUES ('33333333C', '600333333');
INSERT INTO TELEFONO_ZENBAKIA (NAN, Tfno_zbkia) VALUES ('33333333C', '944333333');
INSERT INTO TELEFONO_ZENBAKIA (NAN, Tfno_zbkia) VALUES ('44444444D', '600444444');
INSERT INTO TELEFONO_ZENBAKIA (NAN, Tfno_zbkia) VALUES ('55555555E', '944555555');
INSERT INTO TELEFONO_ZENBAKIA (NAN, Tfno_zbkia) VALUES ('66666666F', '600666666');
INSERT INTO TELEFONO_ZENBAKIA (NAN, Tfno_zbkia) VALUES ('77777777G', '944777777');
INSERT INTO TELEFONO_ZENBAKIA (NAN, Tfno_zbkia) VALUES ('88888888H', '600888888');
INSERT INTO TELEFONO_ZENBAKIA (NAN, Tfno_zbkia) VALUES ('88888888H', '944888888');

-- =========================
-- BAIMENA
-- =========================
INSERT INTO BAIMENA (Mota, NAN, Jaurtitze_data, Iraungitze_data) VALUES ('B',  '11111111A', DATE '2004-04-15', DATE '2029-04-15');
INSERT INTO BAIMENA (Mota, NAN, Jaurtitze_data, Iraungitze_data) VALUES ('C',  '11111111A', DATE '2010-06-20', DATE '2030-06-20');
INSERT INTO BAIMENA (Mota, NAN, Jaurtitze_data, Iraungitze_data) VALUES ('B',  '22222222B', DATE '2009-09-10', DATE '2029-09-10');
INSERT INTO BAIMENA (Mota, NAN, Jaurtitze_data, Iraungitze_data) VALUES ('C',  '33333333C', DATE '1998-02-05', DATE '2028-02-05');
INSERT INTO BAIMENA (Mota, NAN, Jaurtitze_data, Iraungitze_data) VALUES ('B',  '33333333C', DATE '1996-01-12', DATE '2026-01-12');
INSERT INTO BAIMENA (Mota, NAN, Jaurtitze_data, Iraungitze_data) VALUES ('A2', '44444444D', DATE '2014-03-28', DATE '2034-03-28');
INSERT INTO BAIMENA (Mota, NAN, Jaurtitze_data, Iraungitze_data) VALUES ('B',  '44444444D', DATE '2015-05-30', DATE '2035-05-30');
INSERT INTO BAIMENA (Mota, NAN, Jaurtitze_data, Iraungitze_data) VALUES ('B',  '55555555E', DATE '2002-10-01', DATE '2027-10-01');
INSERT INTO BAIMENA (Mota, NAN, Jaurtitze_data, Iraungitze_data) VALUES ('B',  '88888888H', DATE '2011-07-07', DATE '2031-07-07');
INSERT INTO BAIMENA (Mota, NAN, Jaurtitze_data, Iraungitze_data) VALUES ('C',  '88888888H', DATE '2013-11-11', DATE '2033-11-11');

-- =========================
-- GIDARI
-- =========================
INSERT INTO GIDARI (NAN) VALUES ('11111111A');
INSERT INTO GIDARI (NAN) VALUES ('22222222B');
INSERT INTO GIDARI (NAN) VALUES ('33333333C');
INSERT INTO GIDARI (NAN) VALUES ('44444444D');
INSERT INTO GIDARI (NAN) VALUES ('88888888H');

-- =========================
-- MEKANIKO
-- =========================
INSERT INTO MEKANIKO (NAN, GSZ, Soldata) VALUES ('55555555E', 'GSZ-0001', 1850.00);
INSERT INTO MEKANIKO (NAN, GSZ, Soldata) VALUES ('66666666F', 'GSZ-0002', 2100.50);
INSERT INTO MEKANIKO (NAN, GSZ, Soldata) VALUES ('77777777G', 'GSZ-0003', 2400.00);
INSERT INTO MEKANIKO (NAN, GSZ, Soldata) VALUES ('88888888H', 'GSZ-0004', 1950.75);

-- =========================
-- LANGILE_SARITUAK
-- =========================
INSERT INTO LANGILE_SARITUAK (NAN, Diru_kopurua, Hilabetea) VALUES ('11111111A', 150.00, 'Urtarrila');
INSERT INTO LANGILE_SARITUAK (NAN, Diru_kopurua, Hilabetea) VALUES ('22222222B', 200.00, 'Otsaila');
INSERT INTO LANGILE_SARITUAK (NAN, Diru_kopurua, Hilabetea) VALUES ('55555555E', 300.00, 'Martxoa');
INSERT INTO LANGILE_SARITUAK (NAN, Diru_kopurua, Hilabetea) VALUES ('66666666F', 250.50, 'Apirila');
INSERT INTO LANGILE_SARITUAK (NAN, Diru_kopurua, Hilabetea) VALUES ('77777777G', 400.00, 'Maiatza');
INSERT INTO LANGILE_SARITUAK (NAN, Diru_kopurua, Hilabetea) VALUES ('88888888H', 180.00, 'Ekaina');

-- =========================
-- MOTOR
-- =========================
INSERT INTO MOTOR (Motor_izena, Erregaia, Bolumena, Potentzia) VALUES ('TDI-1.6',     'Diesel',   1.60,  85.00);
INSERT INTO MOTOR (Motor_izena, Erregaia, Bolumena, Potentzia) VALUES ('TSI-2.0',     'Gasolina', 2.00, 140.00);
INSERT INTO MOTOR (Motor_izena, Erregaia, Bolumena, Potentzia) VALUES ('V8-Diesel',   'Diesel',   4.50, 250.00);
INSERT INTO MOTOR (Motor_izena, Erregaia, Bolumena, Potentzia) VALUES ('Bi-zilindro', 'Gasolina', 0.65,  45.00);

-- =========================
-- IBILGAILUA
-- =========================
INSERT INTO IBILGAILUA (Bastidore_zenbakia, Matrikula, Matrikulazio_urtea, Transmisioa, Motor_izena, NAN, Noiztik) VALUES ('BAS-001', '1234 ABC', 2018, 'Eskuzkoa',    'TDI-1.6',     '11111111A', DATE '2018-05-10');
INSERT INTO IBILGAILUA (Bastidore_zenbakia, Matrikula, Matrikulazio_urtea, Transmisioa, Motor_izena, NAN, Noiztik) VALUES ('BAS-002', '2345 BCD', 2020, 'Automatikoa', 'TSI-2.0',     '22222222B', DATE '2020-03-22');
INSERT INTO IBILGAILUA (Bastidore_zenbakia, Matrikula, Matrikulazio_urtea, Transmisioa, Motor_izena, NAN, Noiztik) VALUES ('BAS-003', '3456 CDF', 2015, 'Eskuzkoa',    'V8-Diesel',   '33333333C', DATE '2015-09-01');
INSERT INTO IBILGAILUA (Bastidore_zenbakia, Matrikula, Matrikulazio_urtea, Transmisioa, Motor_izena, NAN, Noiztik) VALUES ('BAS-004', '4567 DFG', 2022, 'Eskuzkoa',    'Bi-zilindro', '44444444D', DATE '2022-06-14');
INSERT INTO IBILGAILUA (Bastidore_zenbakia, Matrikula, Matrikulazio_urtea, Transmisioa, Motor_izena, NAN, Noiztik) VALUES ('BAS-005', '5678 FGH', 2019, 'Eskuzkoa',    'V8-Diesel',   '88888888H', DATE '2019-11-30');
INSERT INTO IBILGAILUA (Bastidore_zenbakia, Matrikula, Matrikulazio_urtea, Transmisioa, Motor_izena, NAN, Noiztik) VALUES ('BAS-006', '6789 GHJ', 2023, 'Automatikoa', 'TSI-2.0',     '11111111A', DATE '2023-02-18');

-- =========================
-- AUTOA / KAMIOIA / MOTOA / PICK_UP
-- =========================
INSERT INTO AUTOA (Bastidore_zenbakia, Ateak, Karrozeria_mota, Maletegiaren_bolumena) VALUES ('BAS-001', 5, 'Familiarra', 450.00);
INSERT INTO AUTOA (Bastidore_zenbakia, Ateak, Karrozeria_mota, Maletegiaren_bolumena) VALUES ('BAS-002', 2, 'Coupé',      320.00);
INSERT INTO AUTOA (Bastidore_zenbakia, Ateak, Karrozeria_mota, Maletegiaren_bolumena) VALUES ('BAS-005', 4, 'Pick-up',    600.00);
INSERT INTO AUTOA (Bastidore_zenbakia, Ateak, Karrozeria_mota, Maletegiaren_bolumena) VALUES ('BAS-006', 4, 'Sedan',      500.00);

INSERT INTO KAMIOIA (Bastidore_zenbakia, Masa_max) VALUES ('BAS-003', 18000.00);
INSERT INTO KAMIOIA (Bastidore_zenbakia, Masa_max) VALUES ('BAS-005',  3500.00);

INSERT INTO MOTOA (Bastidore_zenbakia, Urkila) VALUES ('BAS-004', 'Teleskopikoa');

INSERT INTO PICK_UP (Bastidore_zenbakia, Zama_azalera) VALUES ('BAS-005', 2.80);

-- =========================
-- GIDATZEN_DU
-- =========================
INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('11111111A', 'BAS-001');
INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('11111111A', 'BAS-006');
INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('11111111A', 'BAS-005');
INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('22222222B', 'BAS-002');
INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('22222222B', 'BAS-001');
INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('33333333C', 'BAS-003');
INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('33333333C', 'BAS-005');
INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('44444444D', 'BAS-004');
INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('44444444D', 'BAS-006');
INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('88888888H', 'BAS-005');

-- =========================
-- KONPONKETA
-- =========================
INSERT INTO KONPONKETA (Bastidore_zenbakia, Hasiera_data, Bukaera_data, GNAN, MNAN) VALUES ('BAS-001', DATE '2024-01-10', DATE '2024-01-12', '11111111A', '55555555E');
INSERT INTO KONPONKETA (Bastidore_zenbakia, Hasiera_data, Bukaera_data, GNAN, MNAN) VALUES ('BAS-001', DATE '2025-03-05', DATE '2025-03-20', '22222222B', '66666666F');
INSERT INTO KONPONKETA (Bastidore_zenbakia, Hasiera_data, Bukaera_data, GNAN, MNAN) VALUES ('BAS-002', DATE '2024-06-18', DATE '2024-06-25', '22222222B', '77777777G');
INSERT INTO KONPONKETA (Bastidore_zenbakia, Hasiera_data, Bukaera_data, GNAN, MNAN) VALUES ('BAS-003', DATE '2025-09-01', DATE '2025-09-30', '33333333C', '88888888H');
INSERT INTO KONPONKETA (Bastidore_zenbakia, Hasiera_data, Bukaera_data, GNAN, MNAN) VALUES ('BAS-004', DATE '2025-11-14', DATE '2025-11-15', '44444444D', '55555555E');
INSERT INTO KONPONKETA (Bastidore_zenbakia, Hasiera_data, Bukaera_data, GNAN, MNAN) VALUES ('BAS-005', DATE '2026-11-20', NULL,              '88888888H', '66666666F');

COMMIT;