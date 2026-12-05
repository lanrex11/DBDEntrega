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