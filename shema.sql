CREATE DATABASE IF NOT EXISTS gestionblog1;
USE gestionblog1;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(150) UNIQUE NOT NULL,
    nom VARCHAR(100),
    prenom VARCHAR(100),
    password VARCHAR(255),
    role ENUM('author','admin','reader') NOT NULL
);

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    id_admin INT,
    FOREIGN KEY (id_admin) REFERENCES users(id)
);

CREATE TABLE articles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    id_categorie INT,
    id_author INT,
    created_at DATE,
    FOREIGN KEY (id_author) REFERENCES users(id),
    FOREIGN KEY (id_categorie) REFERENCES categories(id)
);

CREATE TABLE likes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_reader INT,
    id_article INT,
    created_at DATE,
    FOREIGN KEY (id_reader) REFERENCES users(id),
    FOREIGN KEY (id_article) REFERENCES articles(id)
);

CREATE TABLE comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_reader INT,
    id_article INT,
    content TEXT,
    created_at DATE,
    FOREIGN KEY (id_reader) REFERENCES users(id),
    FOREIGN KEY (id_article) REFERENCES articles(id)
);
