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


