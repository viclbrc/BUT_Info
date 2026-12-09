--
-- PostgreSQL database dump
--

DROP SCHEMA IF EXISTS td4triggers CASCADE;
CREATE SCHEMA td4triggers;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: _dept; Type: TABLE; Schema: td4triggers; Owner: -
--

CREATE TABLE td4triggers._dept (
    nodept integer NOT NULL,
    nomdept character varying(12) NOT NULL,
    lieu character varying(10) NOT NULL
);


--
-- Name: _employe; Type: TABLE; Schema: td4triggers; Owner: -
--

CREATE TABLE td4triggers._employe (
    matr integer NOT NULL,
    poste character varying(10) NOT NULL,
    sup integer NOT NULL
);


--
-- Name: _personnel; Type: TABLE; Schema: td4triggers; Owner: -
--

CREATE TABLE td4triggers._personnel (
    matr integer NOT NULL,
    nome character varying(10) NOT NULL,
    sal numeric(10,2) NOT NULL,
    datemb date NOT NULL,
    comm numeric(10,2) NOT NULL,
    nodept integer NOT NULL
);


--
-- Name: _president; Type: TABLE; Schema: td4triggers; Owner: -
--

CREATE TABLE td4triggers._president (
    matr integer NOT NULL
);


--
-- Name: personnel; Type: VIEW; Schema: td4triggers; Owner: -
--

CREATE VIEW td4triggers.personnel AS
 WITH RECURSIVE subordonnes(sub, sup) AS (
         SELECT _employe.matr,
            _employe.sup
           FROM td4triggers._employe
        UNION
         SELECT e.matr,
            s_1.sup
           FROM (subordonnes s_1
             JOIN td4triggers._employe e ON ((e.sup = s_1.sub)))
        )
 SELECT p.matr,
    p.nome,
    p.sal,
    round(((p.sal * 0.05) * (count(s.sub))::numeric), 2) AS prime_enc,
    p.datemb,
    p.comm,
    p.nodept
   FROM (subordonnes s
     RIGHT JOIN td4triggers._personnel p ON ((s.sup = p.matr)))
  GROUP BY p.matr, p.nome, p.sal, p.datemb, p.comm, p.nodept;


--
-- Name: employe; Type: VIEW; Schema: td4triggers; Owner: -
--

CREATE VIEW td4triggers.employe AS
 SELECT personnel.matr,
    personnel.nome,
    personnel.sal,
    personnel.prime_enc,
    personnel.datemb,
    personnel.comm,
    personnel.nodept,
    _employe.poste,
    _employe.sup
   FROM (td4triggers.personnel
     JOIN td4triggers._employe USING (matr));


--
-- Name: president; Type: VIEW; Schema: td4triggers; Owner: -
--

CREATE VIEW td4triggers.president AS
 SELECT personnel.matr,
    personnel.nome,
    personnel.sal,
    personnel.prime_enc,
    personnel.datemb,
    personnel.comm,
    personnel.nodept
   FROM (td4triggers.personnel
     JOIN td4triggers._president USING (matr));



---------
---- CES DONNEES SONT A ALLER CHERCHER DANS LE SCHEMA DISTRIBILL1


--
-- Data for Name: _dept; Type: TABLE DATA; Schema: td4triggers; Owner: -
--

INSERT INTO td4triggers._dept VALUES (10, 'FINANCES', 'PARIS');
INSERT INTO td4triggers._dept VALUES (20, 'RECHERCHES', 'GRENOBLE');
INSERT INTO td4triggers._dept VALUES (30, 'VENTES', 'LYON');
INSERT INTO td4triggers._dept VALUES (40, 'FABRICATION', 'ROUEN');


--
-- Data for Name: _employe; Type: TABLE DATA; Schema: td4triggers; Owner: -
--

INSERT INTO td4triggers._employe VALUES (7369, 'SECRETAIRE', 7902);
INSERT INTO td4triggers._employe VALUES (7499, 'COMMERCIAL', 7698);
INSERT INTO td4triggers._employe VALUES (7521, 'COMMERCIAL', 7698);
INSERT INTO td4triggers._employe VALUES (7566, 'DIRECTEUR', 7839);
INSERT INTO td4triggers._employe VALUES (7654, 'COMMERCIAL', 7698);
INSERT INTO td4triggers._employe VALUES (7698, 'DIRECTEUR', 7839);
INSERT INTO td4triggers._employe VALUES (7782, 'DIRECTEUR', 7839);
INSERT INTO td4triggers._employe VALUES (7788, 'INGENIEUR', 7566);
INSERT INTO td4triggers._employe VALUES (7844, 'COMMERCIAL', 7698);
INSERT INTO td4triggers._employe VALUES (7876, 'SECRETAIRE', 7788);
INSERT INTO td4triggers._employe VALUES (7900, 'SECRETAIRE', 7698);
INSERT INTO td4triggers._employe VALUES (7902, 'INGENIEUR', 7566);
INSERT INTO td4triggers._employe VALUES (7934, 'SECRETAIRE', 7782);


--
-- Data for Name: _personnel; Type: TABLE DATA; Schema: td4triggers; Owner: -
--

INSERT INTO td4triggers._personnel VALUES (7369, 'LECLERC', 6400.00, '1980-12-02', 0.00, 20);
INSERT INTO td4triggers._personnel VALUES (7499, 'BIRAUD', 12800.00, '1981-02-20', 2400.00, 30);
INSERT INTO td4triggers._personnel VALUES (7521, 'BERGER', 10000.00, '1981-10-22', 4000.00, 30);
INSERT INTO td4triggers._personnel VALUES (7566, 'MERCIER', 23000.00, '1981-03-02', 0.00, 20);
INSERT INTO td4triggers._personnel VALUES (7654, 'MARTIN', 10000.00, '1981-05-28', 11200.00, 30);
INSERT INTO td4triggers._personnel VALUES (7698, 'NOIRET', 22800.00, '1981-05-01', 0.00, 30);
INSERT INTO td4triggers._personnel VALUES (7782, 'LESAGE', 19600.00, '1981-06-09', 0.00, 10);
INSERT INTO td4triggers._personnel VALUES (7788, 'DUBOIS', 24000.00, '1985-04-14', 0.00, 20);
INSERT INTO td4triggers._personnel VALUES (7839, 'LEROY', 40000.00, '1981-11-17', 0.00, 10);
INSERT INTO td4triggers._personnel VALUES (7844, 'BENAIN', 12000.00, '1981-05-08', 0.00, 30);
INSERT INTO td4triggers._personnel VALUES (7876, 'CLEMENT', 8800.00, '1985-05-10', 0.00, 20);
INSERT INTO td4triggers._personnel VALUES (7900, 'FREMONT', 7600.00, '1981-12-03', 0.00, 30);
INSERT INTO td4triggers._personnel VALUES (7902, 'CHATEL', 24000.00, '1981-12-17', 0.00, 20);
INSERT INTO td4triggers._personnel VALUES (7934, 'VILLARD', 10400.00, '1982-08-23', 0.00, 10);


--
-- Data for Name: _president; Type: TABLE DATA; Schema: td4triggers; Owner: -
--

INSERT INTO td4triggers._president VALUES (7839);


--
-- Name: _employe _employe_pk; Type: CONSTRAINT; Schema: td4triggers; Owner: -
--

ALTER TABLE ONLY td4triggers._employe
    ADD CONSTRAINT _employe_pk PRIMARY KEY (matr);


--
-- Name: _personnel _personnel_pk; Type: CONSTRAINT; Schema: td4triggers; Owner: -
--

ALTER TABLE ONLY td4triggers._personnel
    ADD CONSTRAINT _personnel_pk PRIMARY KEY (matr);


--
-- Name: _dept dept_pk; Type: CONSTRAINT; Schema: td4triggers; Owner: -
--

ALTER TABLE ONLY td4triggers._dept
    ADD CONSTRAINT dept_pk PRIMARY KEY (nodept);


--
-- Name: _president president_pk; Type: CONSTRAINT; Schema: td4triggers; Owner: -
--

ALTER TABLE ONLY td4triggers._president
    ADD CONSTRAINT president_pk PRIMARY KEY (matr);


--
-- Name: _employe employe_dirige; Type: FK CONSTRAINT; Schema: td4triggers; Owner: -
--

ALTER TABLE ONLY td4triggers._employe
    ADD CONSTRAINT employe_dirige FOREIGN KEY (sup) REFERENCES td4triggers._personnel(matr);


--
-- Name: _employe employe_is_personnel; Type: FK CONSTRAINT; Schema: td4triggers; Owner: -
--

ALTER TABLE ONLY td4triggers._employe
    ADD CONSTRAINT employe_is_personnel FOREIGN KEY (matr) REFERENCES td4triggers._personnel(matr);


--
-- Name: _personnel personnel_travaille; Type: FK CONSTRAINT; Schema: td4triggers; Owner: -
--

ALTER TABLE ONLY td4triggers._personnel
    ADD CONSTRAINT personnel_travaille FOREIGN KEY (nodept) REFERENCES td4triggers._dept(nodept);


--
-- Name: _president president_is_personnel; Type: FK CONSTRAINT; Schema: td4triggers; Owner: -
--

ALTER TABLE ONLY td4triggers._president
    ADD CONSTRAINT president_is_personnel FOREIGN KEY (matr) REFERENCES td4triggers._personnel(matr);


--
-- PostgreSQL database dump complete
--

-- Exercice 1 : âge en années révolues à partir d'une date de naissance.
CREATE OR REPLACE FUNCTION td4triggers.anciennete(date_naiss date)
RETURNS integer AS $$
DECLARE
    nb_annees integer;
BEGIN
    IF date_naiss IS NULL OR date_naiss > CURRENT_DATE THEN
        RAISE EXCEPTION 'Date de naissance incohérente : %', date_naiss;
    END IF;

    nb_annees := EXTRACT(YEAR FROM CURRENT_DATE)::integer
                 - EXTRACT(YEAR FROM date_naiss)::integer;
    IF to_char(CURRENT_DATE, 'MMDD') < to_char(date_naiss, 'MMDD') THEN
        nb_annees := nb_annees - 1;
    END IF;

    RETURN nb_annees;
END;
$$ LANGUAGE plpgsql;

-- Application : ancienneté (arrondie à l'année) des employés.
SELECT matr, nome, td4triggers.anciennete(datemb) AS anciennete
FROM td4triggers.employe;

-- Exercice 2 : nombre total de subordonnés directs et indirects.
CREATE OR REPLACE FUNCTION td4triggers.nbsub(matricule integer)
RETURNS integer AS $$
DECLARE
    nombre integer;
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM td4triggers._employe
        WHERE matr = matricule
    ) THEN
        RAISE EXCEPTION 'Aucun employé avec le matricule %', matricule;
    END IF;

    WITH RECURSIVE subordonnes(matr) AS (
        SELECT e.matr
        FROM td4triggers._employe AS e
        WHERE e.sup = matricule
        UNION
        SELECT e.matr
        FROM td4triggers._employe AS e
        JOIN subordonnes AS s ON e.sup = s.matr
    )
    SELECT count(*)::integer
    INTO nombre
    FROM subordonnes
    WHERE matr <> matricule;

    RETURN nombre;
END;
$$ LANGUAGE plpgsql;

SELECT td4triggers.nbsub(7698);
-- Ce matricule n'existant pas, l'appel ci-dessous lève volontairement une exception :
-- SELECT td4triggers.nbsub(1234);

-- Exercice 3 : normalisation des noms à l'insertion et à la modification.
CREATE OR REPLACE FUNCTION td4triggers.maj_nomemp()
RETURNS trigger AS $$
BEGIN
    NEW.nome := upper(NEW.nome);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER maj_nomemp_trigger
    BEFORE INSERT OR UPDATE OF nome ON td4triggers._personnel
    FOR EACH ROW
    EXECUTE FUNCTION td4triggers.maj_nomemp();

-- Exercice 4 : ajout d'un employé et valeurs par défaut.
CREATE OR REPLACE FUNCTION td4triggers.ajout_emp(
    p_matr integer,
    p_nome character varying,
    p_poste character varying,
    p_sal numeric,
    p_nodept integer,
    p_sup integer,
    p_datemb date DEFAULT CURRENT_DATE,
    p_comm numeric DEFAULT 0
)
RETURNS void AS $$
BEGIN
    INSERT INTO td4triggers._personnel (matr, nome, sal, datemb, comm, nodept)
    VALUES (
        p_matr,
        p_nome,
        p_sal,
        COALESCE(p_datemb, CURRENT_DATE),
        COALESCE(p_comm, 0),
        p_nodept
    );

    INSERT INTO td4triggers._employe (matr, poste, sup)
    VALUES (p_matr, upper(p_poste), p_sup);
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION td4triggers.ajouter_employe_vue()
RETURNS trigger AS $$
DECLARE
    matricule_sup integer;
    dept_sup integer;
    nb_directeurs integer;
    nb_presidents integer;
BEGIN
    IF NEW.matr IS NULL OR NEW.nome IS NULL OR NEW.poste IS NULL
       OR NEW.sal IS NULL OR NEW.nodept IS NULL THEN
        RAISE EXCEPTION 'matr, nome, poste, sal et nodept sont obligatoires';
    END IF;

    IF upper(btrim(NEW.poste)) = 'DIRECTEUR' THEN
        SELECT count(*)
        INTO nb_directeurs
        FROM td4triggers._personnel AS p
        JOIN td4triggers._employe AS e USING (matr)
        WHERE p.nodept = NEW.nodept
          AND upper(btrim(e.poste)) = 'DIRECTEUR';

        IF nb_directeurs > 0 THEN
            RAISE EXCEPTION 'Le département % possède déjà un directeur', NEW.nodept;
        END IF;

        SELECT count(*), min(matr)
        INTO nb_presidents, matricule_sup
        FROM td4triggers._president;

        IF nb_presidents <> 1 THEN
            RAISE EXCEPTION 'Il faut exactement un président pour affecter un directeur';
        END IF;
    ELSE
        SELECT nodept
        INTO dept_sup
        FROM td4triggers._personnel
        WHERE matr = NEW.sup;

        IF NOT FOUND THEN
            RAISE EXCEPTION 'Le supérieur % n''existe pas', NEW.sup;
        END IF;
        IF dept_sup <> NEW.nodept THEN
            RAISE EXCEPTION 'Le supérieur et l''employé doivent être dans le même département';
        END IF;

        matricule_sup := NEW.sup;
    END IF;

    PERFORM td4triggers.ajout_emp(
        NEW.matr,
        NEW.nome,
        NEW.poste,
        NEW.sal,
        NEW.nodept,
        matricule_sup,
        COALESCE(NEW.datemb, CURRENT_DATE),
        COALESCE(NEW.comm, 0)
    );
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER employe_insert_trigger
    INSTEAD OF INSERT ON td4triggers.employe
    FOR EACH ROW
    EXECUTE FUNCTION td4triggers.ajouter_employe_vue();

-- Exercice 5 : refus de supprimer un directeur et rattachement de ses subalternes.
CREATE OR REPLACE FUNCTION td4triggers.supprimer_employe_vue()
RETURNS trigger AS $$
BEGIN
    IF upper(btrim(OLD.poste)) = 'DIRECTEUR' THEN
        RAISE EXCEPTION 'Un directeur ne peut pas être supprimé';
    END IF;

    UPDATE td4triggers._employe
    SET sup = OLD.sup
    WHERE sup = OLD.matr;

    DELETE FROM td4triggers._employe
    WHERE matr = OLD.matr;
    DELETE FROM td4triggers._personnel
    WHERE matr = OLD.matr;

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER employe_delete_trigger
    INSTEAD OF DELETE ON td4triggers.employe
    FOR EACH ROW
    EXECUTE FUNCTION td4triggers.supprimer_employe_vue();

-- Exercice 6 : chaque personnel doit appartenir à exactement une sous-classe.
-- Les vérifications différées autorisent l'insertion du personnel puis de sa
-- sous-classe au cours de la même transaction, comme dans ajout_emp.
CREATE OR REPLACE FUNCTION td4triggers.verifier_heritage()
RETURNS trigger AS $$
DECLARE
    nb_sous_classes integer;
BEGIN
    SELECT
        (SELECT count(*) FROM td4triggers._employe WHERE matr = NEW.matr)
        + (SELECT count(*) FROM td4triggers._president WHERE matr = NEW.matr)
    INTO nb_sous_classes;

    IF nb_sous_classes <> 1 THEN
        RAISE EXCEPTION
            'Le personnel % doit appartenir à une seule sous-classe (employé ou président)',
            NEW.matr;
    END IF;

    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE CONSTRAINT TRIGGER personnel_heritage_trigger
    AFTER INSERT ON td4triggers._personnel
    DEFERRABLE INITIALLY DEFERRED
    FOR EACH ROW
    EXECUTE FUNCTION td4triggers.verifier_heritage();

CREATE CONSTRAINT TRIGGER employe_heritage_trigger
    AFTER INSERT ON td4triggers._employe
    DEFERRABLE INITIALLY DEFERRED
    FOR EACH ROW
    EXECUTE FUNCTION td4triggers.verifier_heritage();

CREATE CONSTRAINT TRIGGER president_heritage_trigger
    AFTER INSERT ON td4triggers._president
    DEFERRABLE INITIALLY DEFERRED
    FOR EACH ROW
    EXECUTE FUNCTION td4triggers.verifier_heritage();

-- Vérifications des exercices 3 à 5. Les changements de démonstration sont
-- annulés afin de conserver les données initiales après l'exécution du script.
BEGIN;
INSERT INTO td4triggers.employe (matr, nome, poste, sal, nodept, sup)
VALUES (1234, 'DuPoNt', 'TECHNICIEN', 20000.00, 20, 7788);
SELECT matr, nome, datemb, comm, poste, sup
FROM td4triggers.employe
WHERE matr = 1234;

UPDATE td4triggers._personnel
SET nome = 'Dupont'
WHERE matr = 7839;
SELECT matr, nome
FROM td4triggers._personnel
WHERE matr = 7839;

DELETE FROM td4triggers.employe
WHERE matr = 7788;
SELECT matr, sup
FROM td4triggers._employe
WHERE matr = 7876;
SET CONSTRAINTS ALL IMMEDIATE;
ROLLBACK;