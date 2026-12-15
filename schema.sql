
CREATE DATABASE IF NOT EXISTS arena212_db;
USE arena212_db;
CREATE TABLE IF NOT EXISTS jeux(
    id int AUTO_INCREMENT PRIMARY KEY,
    titre varchar(32) NOT Null UNIQUE,
    genre ENUM( "FPS", "Sport", "Combat", "Battle Royale", "Course", "MOBA") NOT Null,
    platforme ENUM("pc","console","mobile") NOT Null
);

CREATE TABLE IF NOT EXISTS tournois(
    id int AUTO_INCREMENT PRIMARY KEY,
    nom varchar(32) NOT Null,
    jeu_id int NOT Null ,
    ville varchar(32) NOT Null ,
    data_tournoi DATE NOT Null ,
    prize_pool DECIMAL NOT NULL CHECK (prize_pool >= 0) DEFAULT 0 ,
    statu ENUM ("a_venir","en_cours","termine") DEFAULT "a_venir",
    FOREIGN KEY (jeu_id) REFERENCES jeux(id)  ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS joueurs (
    id INT AUTO_INCREMENT NOT NULL PRIMARY key ,
    pseudo varchar(32) NOT NULL UNIQUE ,
    nom_complete varchar (32) NOT NULL ,
    email varchar(100) NOT Null UNIQUE ,
    ville varchar(32) NOT NULL ,
    date_naissance DATE ,
    date_inscription DATE NOT Null DEFAULT (CURRENT_DATE)
);
CREATE TABLE IF NOT EXISTS inscriptions (
    joueur_id int NOT Null  ,
    tournoi_id int  NOT Null ,
    date_inscription DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ,
    classement_final int DEFAULT NULL CHECK(classement_final IS NULL OR classement_final > 0)  ,
    points_gagnes INT NOT NULL CHECK (points_gagnes >= 0) DEFAULT 0 ,
    PRIMARY key (joueur_id , tournoi_id) ,
    FOREIGN KEY (tournoi_id) REFERENCES tournois(id) ON DELETE CASCADE ,
    FOREIGN key (joueur_id) REFERENCES joueurs(id) ON DELETE CASCADE
);

-- docker exec -i mysql_db mysql -uroot -proot < schema.sql;
--  docker exec -it mysql_db mysql -uroot -proot -e "USE arena212; DESCRIBE jeux;"
-- docker exec -it mysql_db mysql -uroot -proot