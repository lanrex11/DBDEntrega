-- =========================
-- PERTSONA y sus tablas dependientes
-- =========================
CREATE TABLE PERTSONA (
    NAN           VARCHAR(9)  PRIMARY KEY,
    Izena         VARCHAR(50) NOT NULL,
    Abizena1      VARCHAR(50) NOT NULL,
    Abizena2      VARCHAR(50),
    Jaiotze_data  DATE        NOT NULL
);

CREATE TABLE TELEFONO_ZENBAKIA (
    NAN        VARCHAR(9) CHECK (REGEXP_LIKE(NAN, '^[0-9]{8}[A-Z]$')),
    Tfno_zbkia VARCHAR(15),
    PRIMARY KEY (NAN, Tfno_zbkia),
    FOREIGN KEY (NAN) REFERENCES PERTSONA(NAN)
        ON DELETE CASCADE
);

CREATE TABLE BAIMENA (
    Mota             VARCHAR(30),
    NAN              VARCHAR(9) CHECK (REGEXP_LIKE(NAN, '^[0-9]{8}[A-Z]$')),
    Jaurtitze_data   DATE NOT NULL,
    Iraungitze_data  DATE,
    PRIMARY KEY (Mota, NAN),
    FOREIGN KEY (NAN) REFERENCES PERTSONA(NAN)
        ON DELETE CASCADE
);

CREATE TABLE GIDARI (
    NAN VARCHAR(9) PRIMARY KEY CHECK (REGEXP_LIKE(NAN, '^[0-9]{8}[A-Z]$')),
    FOREIGN KEY (NAN) REFERENCES PERTSONA(NAN)
        ON DELETE CASCADE
);

CREATE TABLE MEKANIKO (
    NAN      VARCHAR(9) PRIMARY KEY CHECK (REGEXP_LIKE(NAN, '^[0-9]{8}[A-Z]$')),
    GSZ      VARCHAR(30) NOT NULL UNIQUE,
    Soldata  DECIMAL(10,2),
    FOREIGN KEY (NAN) REFERENCES PERTSONA(NAN)
        ON DELETE CASCADE
);

CREATE TABLE MEKANIKO_SOLDATA_LOGA (
    Id              NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    NAN             VARCHAR(9)    NOT NULL CHECK (REGEXP_LIKE(NAN, '^[0-9]{8}[A-Z]$')),
    GSZ             VARCHAR(30)   NOT NULL,
    Soldata_zaharra DECIMAL(10,2),
    Soldata_berria  DECIMAL(10,2),
    Aldaketa_data   DATE          NOT NULL
);

CREATE TABLE LANGILE_SARITUAK (
    NAN           VARCHAR(9) PRIMARY KEY CHECK (REGEXP_LIKE(NAN, '^[0-9]{8}[A-Z]$')),
    Diru_kopurua  DECIMAL(10,2),
    Hilabetea     VARCHAR(20),
    FOREIGN KEY (NAN) REFERENCES PERTSONA(NAN)
        ON DELETE CASCADE
);

-- =========================
-- MOTOR eta IBILGAILUA
-- =========================
CREATE TABLE MOTOR (
    Motor_izena  VARCHAR(50) PRIMARY KEY,
    Erregaia     VARCHAR(30),
    Bolumena     DECIMAL(6,2),
    Potentzia    DECIMAL(7,2)
);

CREATE TABLE IBILGAILUA (
    Bastidore_zenbakia  VARCHAR(30) PRIMARY KEY,
    Matrikula           VARCHAR(15) NOT NULL UNIQUE,
    Matrikulazio_urtea  NUMBER,
    Transmisioa         VARCHAR(30),
    Motor_izena         VARCHAR(50) NOT NULL,
    NAN                 VARCHAR(9)  NOT NULL CHECK (REGEXP_LIKE(NAN, '^[0-9]{8}[A-Z]$')),   -- (JABEA DA)
    Noiztik             DATE,
    FOREIGN KEY (Motor_izena) REFERENCES MOTOR(Motor_izena),
    FOREIGN KEY (NAN)         REFERENCES GIDARI(NAN)
);

-- =========================
-- IBILGAILUA espezializazioak
-- =========================
CREATE TABLE AUTOA (
    Bastidore_zenbakia    VARCHAR(30) PRIMARY KEY,
    Ateak                 NUMBER,
    Karrozeria_mota       VARCHAR(30),
    Maletegiaren_bolumena DECIMAL(7,2),
    FOREIGN KEY (Bastidore_zenbakia) REFERENCES IBILGAILUA(Bastidore_zenbakia)
        ON DELETE CASCADE
);

CREATE TABLE KAMIOIA (
    Bastidore_zenbakia  VARCHAR(30) PRIMARY KEY,
    Masa_max            DECIMAL(10,2),
    FOREIGN KEY (Bastidore_zenbakia) REFERENCES IBILGAILUA(Bastidore_zenbakia)
        ON DELETE CASCADE
);

CREATE TABLE MOTOA (
    Bastidore_zenbakia  VARCHAR(30) PRIMARY KEY,
    Urkila              VARCHAR(30),
    FOREIGN KEY (Bastidore_zenbakia) REFERENCES IBILGAILUA(Bastidore_zenbakia)
        ON DELETE CASCADE
);

CREATE TABLE PICK_UP (
    Bastidore_zenbakia  VARCHAR(30) PRIMARY KEY,
    Zama_azalera        DECIMAL(7,2),
    FOREIGN KEY (Bastidore_zenbakia) REFERENCES AUTOA(Bastidore_zenbakia)
        ON DELETE CASCADE,
    FOREIGN KEY (Bastidore_zenbakia) REFERENCES KAMIOIA(Bastidore_zenbakia)
        ON DELETE CASCADE
);

-- =========================
-- Erlazioak
-- =========================
CREATE TABLE GIDATZEN_DU (
    NAN                 VARCHAR(9) CHECK (REGEXP_LIKE(NAN, '^[0-9]{8}[A-Z]$')),
    Bastidore_zenbakia  VARCHAR(30),
    PRIMARY KEY (NAN, Bastidore_zenbakia),
    FOREIGN KEY (NAN) REFERENCES GIDARI(NAN),
    FOREIGN KEY (Bastidore_zenbakia) REFERENCES IBILGAILUA(Bastidore_zenbakia)
);

CREATE TABLE KONPONKETA (
    Bastidore_zenbakia  VARCHAR(30),   -- KONPONTZEN DA (1,1)
    Hasiera_data        DATE,
    Bukaera_data        DATE,
    GNAN                VARCHAR(9) NOT NULL CHECK (REGEXP_LIKE(GNAN, '^[0-9]{8}[A-Z]$')),   -- EKARTZEN DU (1,1): gidari que lo lleva
    MNAN                VARCHAR(9) NOT NULL CHECK (REGEXP_LIKE(MNAN, '^[0-9]{8}[A-Z]$')),   -- KONPONTZEN DU (1,1): mekaniko que lo repara
    PRIMARY KEY (Bastidore_zenbakia, Hasiera_data),
    FOREIGN KEY (Bastidore_zenbakia) REFERENCES IBILGAILUA(Bastidore_zenbakia)
        ON DELETE CASCADE,
    FOREIGN KEY (GNAN) REFERENCES GIDARI(NAN),
    FOREIGN KEY (MNAN) REFERENCES MEKANIKO(NAN)
);
