-- Task 2: Normalize the imported data to 3NF.
--
-- The source table `infectious_cases` repeats the (Entity, Code) pair
-- on every row. To satisfy 3NF we move that pair into a reference
-- table `entities` and link `cases` to it via `entity_id`. The disease
-- counts are stored as DECIMAL in `cases`; empty strings from the CSV
-- are converted to SQL NULL via NULLIF(...,'').

USE pandemic;

-- Row count in the source table (useful screenshot for the mentor).
SELECT COUNT(*) AS total_rows FROM infectious_cases;

-- Drop dependent tables in safe order before recreating them.
DROP TABLE IF EXISTS cases;
DROP TABLE IF EXISTS entities;

-- Reference table for distinct (Entity, Code) pairs.
CREATE TABLE entities (
    entity_id   INT AUTO_INCREMENT PRIMARY KEY,
    entity_name VARCHAR(150) NOT NULL,
    code        VARCHAR(10)  NULL,
    UNIQUE KEY uq_entity (entity_name, code)
) ENGINE=InnoDB;

INSERT INTO entities (entity_name, code)
SELECT DISTINCT Entity, NULLIF(Code, '')
FROM infectious_cases;

-- Fact table for yearly disease counts. All disease columns are stored
-- as DECIMAL; empty strings from the CSV become NULL.
CREATE TABLE cases (
    case_id              INT AUTO_INCREMENT PRIMARY KEY,
    entity_id            INT             NOT NULL,
    `Year`               INT             NOT NULL,
    Number_yaws          DECIMAL(15,3)   NULL,
    polio_cases          DECIMAL(15,3)   NULL,
    cases_guinea_worm    DECIMAL(15,3)   NULL,
    Number_rabies        DECIMAL(15,3)   NULL,
    Number_malaria       DECIMAL(15,3)   NULL,
    Number_hiv           DECIMAL(15,3)   NULL,
    Number_tuberculosis  DECIMAL(15,3)   NULL,
    Number_smallpox      DECIMAL(15,3)   NULL,
    Number_cholera_cases DECIMAL(15,3)   NULL,
    CONSTRAINT fk_cases_entity
        FOREIGN KEY (entity_id) REFERENCES entities(entity_id)
) ENGINE=InnoDB;

INSERT INTO cases (
    entity_id, `Year`,
    Number_yaws, polio_cases, cases_guinea_worm,
    Number_rabies, Number_malaria, Number_hiv,
    Number_tuberculosis, Number_smallpox, Number_cholera_cases
)
SELECT e.entity_id,
       ic.`Year`,
       NULLIF(ic.Number_yaws,          '') + 0,
       NULLIF(ic.polio_cases,          '') + 0,
       NULLIF(ic.cases_guinea_worm,    '') + 0,
       NULLIF(ic.Number_rabies,        '') + 0,
       NULLIF(ic.Number_malaria,       '') + 0,
       NULLIF(ic.Number_hiv,           '') + 0,
       NULLIF(ic.Number_tuberculosis,  '') + 0,
       NULLIF(ic.Number_smallpox,      '') + 0,
       NULLIF(ic.Number_cholera_cases, '') + 0
FROM infectious_cases ic
JOIN entities e
  ON e.entity_name = ic.Entity
 AND (e.code = NULLIF(ic.Code, '')
      OR (e.code IS NULL AND NULLIF(ic.Code, '') IS NULL));

-- Sanity checks.
SELECT COUNT(*) AS entities_count FROM entities;
SELECT COUNT(*) AS cases_count    FROM cases;
