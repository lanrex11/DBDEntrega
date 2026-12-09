--1: Mekanikoa izateko gutxienez 18 urte izan behar ditu
CREATE OR REPLACE TRIGGER MEKANIKO_ADINA
BEFORE INSERT OR UPDATE ON MEKANIKO
FOR EACH ROW
DECLARE
    v_jaiotze DATE;
BEGIN
    SELECT Jaiotze_data INTO v_jaiotze
    FROM PERTSONA
    WHERE NAN = :NEW.NAN;

    IF TRUNC(MONTHS_BETWEEN(SYSDATE, v_jaiotze) / 12) < 18 THEN
        RAISE_APPLICATION_ERROR(-20001,'Mekanikoak gutxienez 18 urte izan behar ditu');
    END IF;
END;

INSERT INTO PERTSONA VALUES ('99999999L', 'Jon', 'Guridi', 'Martin', DATE '2015-12-06');

INSERT INTO MEKANIKO VALUES ('99999999L', 'GSZ-0005', 1900.00);

INSERT INTO MEKANIKO VALUES ('11111111A', 'GSZ-0005', 1900.00);
select * from mekaniko




--2 Gidatzen du taulan baimen egokia
CREATE OR REPLACE TRIGGER BAIMEN_BALIODUNA
BEFORE INSERT ON GIDATZEN_DU
FOR EACH ROW
DECLARE
    v_kat VARCHAR2(10);   -- 'MOTOA', 'AUTOA' edo 'KAMIOIA'
    v_kop NUMBER;
BEGIN
    SELECT CASE
             WHEN EXISTS (SELECT 1 FROM MOTOA
                          WHERE Bastidore_zenbakia = :NEW.Bastidore_zenbakia) THEN 'MOTOA'
             WHEN EXISTS (SELECT 1 FROM AUTOA
                          WHERE Bastidore_zenbakia = :NEW.Bastidore_zenbakia) THEN 'AUTOA'
             WHEN EXISTS (SELECT 1 FROM KAMIOIA
                          WHERE Bastidore_zenbakia = :NEW.Bastidore_zenbakia) THEN 'KAMIOIA'
           END
    INTO v_kat
    FROM DUAL;

    IF v_kat IS NOT NULL THEN
        SELECT COUNT(*) INTO v_kop
        FROM BAIMENA
        WHERE NAN = :NEW.NAN
          AND Jaurtitze_data <= SYSDATE
          AND Iraungitze_data >= TRUNC(SYSDATE)
          AND (   (v_kat = 'MOTOA'   AND Mota IN ('AM','A1','A2','A'))
               OR (v_kat = 'AUTOA'   AND Mota = 'B')
               OR (v_kat = 'KAMIOIA' AND Mota = 'C'));

        IF v_kop = 0 THEN
            RAISE_APPLICATION_ERROR(-20001,
                'Gidariak ez du baimen baliodunik ibilgailu mota honetarako');
        END IF;
    END IF;
END;

INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('88888888H', 'BAS-001');

INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('11111111A', 'BAS-003');

DELETE FROM GIDATZEN_DU WHERE NAN = '44444444D' AND Bastidore_zenbakia = 'BAS-004';
INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('44444444D', 'BAS-004');

INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('33333333C', 'BAS-001');

INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('11111111A', 'BAS-004');

INSERT INTO GIDATZEN_DU (NAN, Bastidore_zenbakia) VALUES ('22222222B', 'BAS-003');

--3: Abuztuan ezin da langile saritu bat egon

CREATE OR REPLACE TRIGGER ABUZTUAN_SARITURIK_EZ
BEFORE INSERT OR UPDATE ON LANGILE_SARITUAK
FOR EACH ROW
WHEN ((NEW.Hilabetea) = 'Abuztua')
BEGIN
    RAISE_APPLICATION_ERROR(-20004, 'Abuztuan ezin da langile saritu bat egon, oporretan gaude.');
END;

INSERT INTO LANGILE_SARITUAK VALUES ('33333333C', 250.00, 'Abuztua');

INSERT INTO LANGILE_SARITUAK VALUES ('33333333C', 250.00, 'Iraila');

UPDATE LANGILE_SARITUAK 
SET Hilabetea = 'Abuztua' 
WHERE NAN = '11111111A';

SELECT * FROM LANGILE_SARITUAK;

--4: Jabea aldatzean, Noiztik automatikoki eguneratu
CREATE OR REPLACE TRIGGER IBILGAILUA_JABE_BERRIA
BEFORE UPDATE OF NAN ON IBILGAILUA
FOR EACH ROW
WHEN (NEW.NAN <> OLD.NAN)
BEGIN
    :NEW.Noiztik := SYSDATE;
END;

SELECT Bastidore_zenbakia, NAN, Noiztik 
FROM IBILGAILUA

UPDATE IBILGAILUA 
SET NAN = '22222222B' 
WHERE Bastidore_zenbakia = 'BAS-001';

SELECT Bastidore_zenbakia, NAN, Noiztik 
FROM IBILGAILUA 
WHERE Bastidore_zenbakia = 'BAS-001';

--5: Bainmemen iraungitze data automatikoa
CREATE OR REPLACE TRIGGER trg_baimena_iraungitze
BEFORE INSERT OR UPDATE OF Jaurtitze_data ON BAIMENA
FOR EACH ROW
WHEN (NEW.Iraungitze_data IS NULL)
DECLARE
    v_adina NUMBER;
BEGIN
    SELECT TRUNC(MONTHS_BETWEEN(SYSDATE, Jaiotze_data) / 12)
      INTO v_adina
      FROM PERTSONA
     WHERE NAN = :NEW.NAN;

    IF v_adina >= 65 THEN
        :NEW.Iraungitze_data := ADD_MONTHS(:NEW.Jaurtitze_data, 60);
    ELSE
        :NEW.Iraungitze_data := ADD_MONTHS(:NEW.Jaurtitze_data, 120);
    END IF;
END;


INSERT INTO BAIMENA VALUES ('R', '11111111A', DATE '2026-01-15', NULL);  -- 120 hilabete: 15/01/36
INSERT INTO BAIMENA VALUES ('B', '99999999I', DATE '2026-01-15', NULL);   -- 60 hilabete: 15/01/31
-- Ez du ikutuko
INSERT INTO BAIMENA VALUES ('A3', '11111111A', DATE '2026-01-15', DATE '2030-01-01');

SELECT * FROM BAIMENA where jaurtitze_data = DATE '2026-01-15'

--6: Mekanikoaren soldata aldatzean 
CREATE OR REPLACE TRIGGER trg_soldata_aldaketa
AFTER UPDATE OF Soldata ON MEKANIKO
FOR EACH ROW
WHEN (OLD.Soldata <> NEW.Soldata)
BEGIN
    INSERT INTO MEKANIKO_SOLDATA_LOGA
        (NAN, GSZ, Soldata_zaharra, Soldata_berria, Aldaketa_data)
    VALUES
        (:OLD.NAN, :OLD.GSZ, :OLD.Soldata, :NEW.Soldata, SYSDATE);
END;

SELECT * FROM MEKANIKO_SOLDATA_LOGA;

UPDATE MEKANIKO SET Soldata = 2100.00 WHERE NAN = '11111111A';

UPDATE MEKANIKO SET Soldata = 2350.00 WHERE NAN = '55555555E';

UPDATE MEKANIKO SET Soldata = 1980.00 WHERE NAN = '77777777G';

SELECT * FROM MEKANIKO_SOLDATA_LOGA;


