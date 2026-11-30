CREATE TABLE geos(
    id INTEGER AUTO_INCREMENT,
    lat DECIMAL(6,4) NOT NULL,
    lng DECIMAL(6,4) NOT NULL,  

    CONSTRAINT pk_geos PRIMARY KEY (id)
) COMMENT = 'Tabla de geolocalizaciones (GEOS - GEO) de direcciones (ADDRESSES - ADDRESS) de JSONPLACEHOLDER';

CREATE TABLE addresses(
    id INTEGER AUTO_INCREMENT,
    street VARCHAR(50) NOT NULL,
    suite VARCHAR(20) NOT NULL,
    city  VARCHAR(50) NOT NULL,
    zipcode  VARCHAR(20) NOT NULL,
    geo INTEGER NOT NULL,

    CONSTRAINT pk_addresses PRIMARY KEY (id),
    CONSTRAINT fk_addresses_geos FOREIGN KEY (geo) REFERENCES geos (id)
) COMMENT = 'Tabla de direcciones (ADDRESSES - ADDRESS) de usuarios (USERS) de JSONPLACEHOLDER';

CREATE TABLE companies(
    id INTEGER AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    catchPhrase TEXT NOT NULL,
    bs VARCHAR(100) NOT NULL,

    CONSTRAINT pk_companies PRIMARY KEY (id)
) COMMENT = 'Tabla de compañias (COMPANIES - COMPANY) donde trabajan usuarios (USERS) de JSONPLACEHOLDER';

CREATE TABLE users(
    id INTEGER AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    username VARCHAR(20) NOT NULL,
    email  VARCHAR(255) NOT NULL,
    address INTEGER NOT NULL,
    phone VARCHAR(15) NOT NULL,
    website VARCHAR(255) NOT NULL,
    company INTEGER NOT NULL,

    CONSTRAINT pk_users PRIMARY KEY (id),
    CONSTRAINT fk_users_addresses FOREIGN KEY (address) REFERENCES addresses (id),
    CONSTRAINT fk_users_companies FOREIGN KEY (company) REFERENCES companies (id)
) COMMENT = 'Tabla de usuarios (USERS) de JSONPLACEHOLDER';

CREATE TABLE posts(
    id INTEGER AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    body TEXT NOT NULL,
    userId INTEGER NOT NULL,

    CONSTRAINT pk_posts PRIMARY KEY (id),
    CONSTRAINT fk_posts_users FOREIGN KEY (userId) REFERENCES users (id)
) COMMENT = 'Tabla de publicaciones de JSONPLACEHOLDER';

CREATE TABLE comments(
    id INTEGER AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    body TEXT NOT NULL,
    postId INTEGER NOT NULL,

    CONSTRAINT pk_comments PRIMARY KEY (id),
    CONSTRAINT fk_comments_posts FOREIGN KEY (postId) REFERENCES posts (id)
) COMMENT = 'Tabla de comentarios (COMMENTS) asociados a publicaciones (POSTS) de JSONPLACEHOLDER';

CREATE TABLE albums(
    id INTEGER AUTO_INCREMENT,
    title VARCHAR(50) NOT NULL,
    userId INTEGER NOT NULL,

    CONSTRAINT pk_albums PRIMARY KEY (id),
    CONSTRAINT fk_albums_users FOREIGN KEY (userId) REFERENCES users (id)
) COMMENT = 'Tabla de álbumes (ALBUMS) de fotos (PHOTOS) de JSONPLACEHOLDER';

CREATE TABLE photos(
    id INTEGER AUTO_INCREMENT,
    title VARCHAR(50) NOT NULL,
    url VARCHAR(255) NOT NULL,
    thumbnailUrl VARCHAR(255) NOT NULL,

    CONSTRAINT pk_photos PRIMARY KEY (id)
) COMMENT = 'Tabla de fotos/imágenes (PHOTOS) de JSONPLACEHOLDER';

CREATE TABLE todos(
    id INTEGER AUTO_INCREMENT,

    CONSTRAINT pk_todos PRIMARY KEY (id)
) COMMENT = 'Tabla de lista de tareas por hacer (TODOS) asociados a usuarios (USERS) de JSONPLACEHOLDER';