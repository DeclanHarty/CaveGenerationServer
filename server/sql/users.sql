DROP TABLE IF EXISTS users;

CREATE TABLE users (
    username VARCHAR(30) UNIQUE PRIMARY KEY NOT NULL,
    salt VARCHAR(32) NOT NULL,
    password VARCHAR(128) NOT NULL,
    role_id references roles(role_id),
    verified DEFAULT FALSE
);