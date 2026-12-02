DROP SCHEMA IF EXISTS forum1 CASCADE;
DROP SCHEMA IF EXISTS forum2 CASCADE;

CREATE SCHEMA forum2;

CREATE TABLE forum2._user(
	nickname 	VARCHAR(30)	CONSTRAINT _user_pk PRIMARY KEY,
	pass 		VARCHAR(20)	NOT NULL,
	email 		VARCHAR(40)	NOT NULL
);
 
CREATE TABLE forum2._document (
	iddoc		SERIAL			CONSTRAINT _document_pk PRIMARY KEY, -- SERIAL pour auto-incrément
	content		VARCHAR(128) 	NOT NULL, 
	create_date	TIMESTAMP		NOT NULL DEFAULT now(), -- pas DATE, il faut etre precis
	author		VARCHAR(30)		NOT NULL,
	CONSTRAINT _document_fk_author
		FOREIGN KEY (author) REFERENCES forum2._user(nickname)
);

CREATE TABLE forum2._post(
	iddoc		INTEGER,
	CONSTRAINT _post_pk PRIMARY KEY (iddoc),
	CONSTRAINT _post_fk_inherit
		FOREIGN KEY (iddoc) REFERENCES forum2._document(iddoc) 
);

CREATE TABLE forum2._comment(
	iddoc		INTEGER,
	ref			INTEGER	NOT NULL,
	CONSTRAINT _comment_pk PRIMARY KEY (iddoc),
	CONSTRAINT _comment_fk_inherit
		FOREIGN KEY (iddoc) REFERENCES forum2._document(iddoc),
	CONSTRAINT _comment_fk_ref
		FOREIGN KEY (ref) REFERENCES forum2._document(iddoc),
	CONSTRAINT _comment_ck_iddoc_ref
		CHECK (iddoc <> ref)
);

---
--- Peuplement de la base
---

--- Premier utilisateur : virtuel, ne devrait pas pouvoir se connecter
INSERT INTO forum2._user VALUES ('Anonymous', 'VGilo6VKjhcv', 'null@nowhere.space');

--- Les autres
INSERT INTO forum2._user VALUES ('Félix', 'xilef', 'felix@gcris.fr');
INSERT INTO forum2._user VALUES ('Arthur', 'ruhtra', 'arthur@gcris.fr');
INSERT INTO forum2._user VALUES ('Jean', 'naej', 'jean@gcris.fr');
INSERT INTO forum2._user VALUES ('Thomas', 'samoht', 'thomas@gcris.fr');
INSERT INTO forum2._user VALUES ('Alex', 'xela', 'alex@gcris.fr');

--- Les posts et comments
--- Insister sur le fait qu'on ne doit pas creer de document en realite
--- Document ets une classe abstraite et on instancie un Post ou un Comment
--- Suite au prochain TP avec des vues post et comment et des triggers instead of

--- Les posts

INSERT INTO forum2._document(iddoc, content, author) VALUES (1, 'Bonjour tout le monde !', 'Félix');
INSERT INTO forum2._post(iddoc) VALUES (1);

INSERT INTO forum2._document(iddoc, content, author) VALUES (2, 'Quelqu''un jouera encore au foot cette année ?', 'Arthur');
INSERT INTO forum2._post(iddoc) VALUES (2);

--- Les comments
INSERT INTO forum2._document(iddoc, content, author) VALUES (3, 'Salut Félix ! Tu vas bien ?', 'Arthur');
INSERT INTO forum2._comment(iddoc, ref) VALUES (3,1);

INSERT INTO forum2._document(iddoc, content, author) VALUES (4, 'Oui, merci. Et toi ?', 'Félix');
INSERT INTO forum2._comment(iddoc, ref) VALUES (4,3);

INSERT INTO forum2._document(iddoc, content, author) VALUES (5, 'Tiens, Félix, tu es rentré de vacances ?', 'Jean');
INSERT INTO forum2._comment(iddoc, ref) VALUES (5,1);

INSERT INTO forum2._document(iddoc, content, author) VALUES (6, 'Bonjour Félix ! Bonjour à tous', 'Thomas');
INSERT INTO forum2._comment(iddoc, ref) VALUES (6,1);

INSERT INTO forum2._document(iddoc, content, author) VALUES (7, 'Salut Thomas !', 'Jean');
INSERT INTO forum2._comment(iddoc, ref) VALUES (7,6);

INSERT INTO forum2._document(iddoc, content, author) VALUES (8, 'Hello Thomas ! Tu reprends le foot cette année ?', 'Arthur');
INSERT INTO forum2._comment(iddoc, ref) VALUES (8,6);

INSERT INTO forum2._document(iddoc, content, author) VALUES (11, 'Non, je vais me mettre au handball, je crois.', 'Thomas');
INSERT INTO forum2._comment(iddoc, ref) VALUES (11,8);

INSERT INTO forum2._document(iddoc, content, author) VALUES (12, 'Ah ? Dommage, on s''amusait bien ensemble.', 'Félix');
INSERT INTO forum2._comment(iddoc, ref) VALUES (12,8);

INSERT INTO forum2._document(iddoc, content, author) VALUES (9, 'Oui, moi !', 'Jean');
INSERT INTO forum2._comment(iddoc, ref) VALUES (9,2);

INSERT INTO forum2._document(iddoc, content, author) VALUES (10, 'Pas moi.', 'Thomas');
INSERT INTO forum2._comment(iddoc, ref) VALUES (10,2);

INSERT INTO forum2._document(iddoc, content, author) VALUES (13, 'Moi aussi', 'Félix');
INSERT INTO forum2._comment(iddoc, ref) VALUES (13,2);

INSERT INTO forum2._document(iddoc, content, author) VALUES (14, 'Et moi !', 'Alex');
INSERT INTO forum2._comment(iddoc, ref) VALUES (14,2);

--
-- Pour mettre la sequence à la bonne valeur après les insertions
select setval('forum2._document_iddoc_seq', 14 );

create or replace function forum2.commentaires_sql(ref_in integer) 
  returns table (iddoc integer, ref integer) as $$
    with recursive refset (iddoc, ref) as (
      select c.iddoc, c.ref
      from forum2._comment c
      where c.ref = ref_in
      union
      select c.iddoc, c.ref
      from refset r inner join forum2._comment c
      on r.iddoc = c.ref)
    select * from refset;
$$ language 'sql';

create or replace function forum2.commentaires(ref_in integer) 
  returns table (iddoc integer, ref integer) as $$
begin
  --- un ensemble de traitements
  perform * from forum2._document d where d.iddoc = ref_in;  
  if not found then
    raise notice 'Le document % n''existe pas.', ref_in;
  end if;
  -- retourner le résultat
  return query
    select *
    from forum2.commentaires_sql(ref_in);
end;
$$ language 'plpgsql';

commit;



-- question 2



CREATE VIEW forum2.user AS
	SELECT nickname, pass, email
	FROM forum2._user;

CREATE VIEW forum2.post AS
	SELECT d.iddoc, d.content, d.create_date, d.author
	FROM forum2._document d
		INNER JOIN forum2._post p ON p.iddoc = d.iddoc;

CREATE VIEW forum2.comment AS
	SELECT d.iddoc, d.content, d.create_date, d.author, c.ref
	FROM forum2._document d
		INNER JOIN forum2._comment c ON c.iddoc = d.iddoc;

CREATE OR REPLACE FUNCTION forum2.supprimer_document(iddoc_in INTEGER)
	RETURNS VOID AS $$
DECLARE
	ids INTEGER[];
BEGIN

	SELECT array_agg(iddoc) INTO ids FROM forum2.commentaires_sql(iddoc_in);

	DELETE FROM forum2._comment WHERE iddoc = ANY(ids) OR iddoc = iddoc_in;
	DELETE FROM forum2._post WHERE iddoc = iddoc_in;
	DELETE FROM forum2._document WHERE iddoc = ANY(ids) OR iddoc = iddoc_in;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION forum2.user_tg() RETURNS TRIGGER AS $$
BEGIN
	IF TG_OP = 'INSERT' THEN
		INSERT INTO forum2._user(nickname, pass, email)
			VALUES (NEW.nickname, NEW.pass, NEW.email);
		RETURN NEW;

	ELSIF TG_OP = 'UPDATE' THEN
		IF NEW.nickname <> OLD.nickname THEN
			RAISE EXCEPTION 'Le nickname ne peut pas être modifié.';
		END IF;
		UPDATE forum2._user
			SET pass = NEW.pass, email = NEW.email
			WHERE nickname = OLD.nickname;
		RETURN NEW;

	ELSIF TG_OP = 'DELETE' THEN

		UPDATE forum2._document SET author = 'Anonymous' WHERE author = OLD.nickname;
		DELETE FROM forum2._user WHERE nickname = OLD.nickname;
		RETURN OLD;
	END IF;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER user_tg
	INSTEAD OF INSERT OR UPDATE OR DELETE ON forum2.user
	FOR EACH ROW EXECUTE PROCEDURE forum2.user_tg();

CREATE OR REPLACE FUNCTION forum2.post_tg() RETURNS TRIGGER AS $$
BEGIN
	IF TG_OP = 'INSERT' THEN
		INSERT INTO forum2._document(content, author)
			VALUES (NEW.content, NEW.author)
			RETURNING iddoc, create_date INTO NEW.iddoc, NEW.create_date;
		INSERT INTO forum2._post(iddoc) VALUES (NEW.iddoc);
		RETURN NEW;

	ELSIF TG_OP = 'UPDATE' THEN
		IF NEW.iddoc <> OLD.iddoc
			OR NEW.create_date <> OLD.create_date
			OR NEW.author <> OLD.author THEN
			RAISE EXCEPTION 'Seul le contenu d''un post peut être modifié.';
		END IF;
		UPDATE forum2._document SET content = NEW.content WHERE iddoc = OLD.iddoc;
		RETURN NEW;

	ELSIF TG_OP = 'DELETE' THEN
		PERFORM forum2.supprimer_document(OLD.iddoc);
		RETURN OLD;
	END IF;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER post_tg
	INSTEAD OF INSERT OR UPDATE OR DELETE ON forum2.post
	FOR EACH ROW EXECUTE PROCEDURE forum2.post_tg();

CREATE OR REPLACE FUNCTION forum2.comment_tg() RETURNS TRIGGER AS $$
BEGIN
	IF TG_OP = 'INSERT' THEN

		INSERT INTO forum2._document(content, author)
			VALUES (NEW.content, NEW.author)
			RETURNING iddoc, create_date INTO NEW.iddoc, NEW.create_date;
		INSERT INTO forum2._comment(iddoc, ref) VALUES (NEW.iddoc, NEW.ref);
		RETURN NEW;

	ELSIF TG_OP = 'UPDATE' THEN
		RAISE EXCEPTION 'Un commentaire ne peut pas être modifié.';

	ELSIF TG_OP = 'DELETE' THEN
		PERFORM forum2.supprimer_document(OLD.iddoc);
		RETURN OLD;
	END IF;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER comment_tg
	INSTEAD OF INSERT OR UPDATE OR DELETE ON forum2.comment
	FOR EACH ROW EXECUTE PROCEDURE forum2.comment_tg();



-- crud user
INSERT INTO forum2.user(nickname, pass, email) VALUES ('Vladimir', 'russia4ever', 'theboss@krml.ru');
INSERT INTO forum2.user(nickname, pass, email) VALUES ('Donald', 'usa', 'donald@usa.us');
INSERT INTO forum2.user(nickname, pass, email) VALUES ('Emmanuel', 'france', 'manu@elysee.fr');
SELECT * FROM forum2.user;
UPDATE forum2.user SET pass = 'vladimir' WHERE nickname = 'Vladimir';
UPDATE forum2.user SET email = 'vladimir@ru.ru' WHERE nickname = 'Vladimir';
DELETE FROM forum2.user WHERE nickname = 'Emmanuel';

-- crud post
INSERT INTO forum2.post(content, author) VALUES ('Lorem ipsum dolor sit amet', 'Vladimir');
INSERT INTO forum2.post(content, author) VALUES ('Vous aussi vous attendez l"ouverture de fitness park ?', 'Donald');
INSERT INTO forum2.post(content, author) VALUES ('Miguel miguel', 'Donald');
SELECT * FROM forum2.post;
UPDATE forum2.post SET content = 'seiryoku zenyo' WHERE iddoc = 2;
DELETE FROM forum2.post WHERE iddoc = 3;

-- crud comment
INSERT INTO forum2.comment(ref, content, author) VALUES (1, 'Consectetur adipiscing elit.', 'Donald');
INSERT INTO forum2.comment(ref, content, author) VALUES (2, 'Non moi je suis coach.', 'Vladimir');
INSERT INTO forum2.comment(ref, content, author) VALUES (3, '67', 'Vladimir');
SELECT * FROM forum2.comment;
DELETE FROM forum2.comment WHERE iddoc = 3;

CREATE OR REPLACE FUNCTION ftg_user_update() RETURNS TRIGGER AS $$
BEGIN
  if new.nickname <> old.nickname then
    raise 'Vous ne pouvez pas changer le nickname !' using errcode = 23521;
  end if;
  return new;
END;
$$ LANGUAGE 'plpgsql';

CREATE TRIGGER tg_user_update
BEFORE UPDATE 
ON forum2._user FOR EACH ROW
EXECUTE PROCEDURE ftg_user_update();

CREATE OR REPLACE FUNCTION ftg_user_update_v2() RETURNS TRIGGER AS $$
BEGIN
  if new.nickname <> old.nickname then
    raise 'Vous ne pouvez pas changer le nickname !' using errcode = 23521;
  end if;
  UPDATE forum2._user SET pass = new.pass, email = new.email WHERE nickname = new.nickname;
  return new;
END;
$$ LANGUAGE 'plpgsql';

CREATE TRIGGER tg_user_update_v2
BEFORE UPDATE 
ON forum2._user FOR EACH ROW
EXECUTE PROCEDURE ftg_user_update_v2();

CREATE OR REPLACE FUNCTION ftg_user_delete() RETURNS TRIGGER AS $$
BEGIN
	IF old.nickname = 'Anonymous' THEN
		RAISE EXCEPTION 'Anonymous n''existe pas.';
	END IF;
	PERFORM * FROM forum2._user WHERE nickname = 'Anonymous';
	IF NOT FOUND THEN
		INSERT INTO forum2._user(nickname, pass, email) VALUES ('Anonymous', 'anonymous', 'anonymous@anonymous.com');
	END IF;

	UPDATE forum2._document
	SET author = 'Anonymous'
	WHERE author = old.nickname;
	DELETE FROM forum2._user WHERE nickname = old.nickname;
	return old;
END;
$$ LANGUAGE 'plpgsql';

CREATE TRIGGER tg_user_delete
INSTEAD OF DELETE
ON forum2._user FOR EACH ROW
EXECUTE PROCEDURE ftg_user_delete();

CREATE OR REPLACE FUNCTION ftg_post_create() RETURNS TRIGGER AS $$
DECLARE
	iddoc_temp forum2._document.iddoc%TYPE;
BEGIN
	INSERT INTO forum2._document(content, author)
	VALUES (new.content, new.author)
	RETURNING iddoc INTO iddoc_temp;
	INSERT INTO forum2._post(iddoc) VALUES (iddoc_temp);
	RETURN NEW;
END;
$$ LANGUAGE 'plpgsql';

CREATE TRIGGER tg_post_create
INSTEAD OF INSERT
ON forum2.post FOR EACH ROW
EXECUTE PROCEDURE ftg_post_create();

CREATE OR REPLACE FUNCTION ftg_post_update() RETURNS TRIGGER AS $$
BEGIN
	IF new.iddoc <> old.iddoc OR new.create_date <> old.create_date OR new.author <> old.author THEN
		RAISE EXCEPTION 'Seul le contenu d''un post peut être modifié.';
	END IF;
	UPDATE forum2._document SET content = new.content WHERE iddoc = old.iddoc;
	RETURN NEW;
END;
$$ LANGUAGE 'plpgsql';

CREATE TRIGGER tg_post_update
INSTEAD OF UPDATE
ON forum2.post FOR EACH ROW
EXECUTE PROCEDURE ftg_post_update();