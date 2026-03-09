CREATE TABLE guardian (
    id        BIGSERIAL    NOT NULL,
    firstname VARCHAR(100) NOT NULL,
    surname   VARCHAR(100) NOT NULL,
    age       INT          NOT NULL,
    parenttype VARCHAR(100)     NOT NULL
)

ADD CONSTRAINT pk_guardian PRIMARY KEY (id)

SELECT table_schema, table_name
FROM information_schema.tables
