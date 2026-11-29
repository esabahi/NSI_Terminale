-- Base de demonstration pour le TP STI2D SIN - TGV autonome
CREATE DATABASE IF NOT EXISTS tgv_demo CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE tgv_demo;

DROP TABLE IF EXISTS mesure;
CREATE TABLE mesure (
  id_mesure INT NOT NULL AUTO_INCREMENT,
  vitesse FLOAT NOT NULL,
  temperature_moteur FLOAT NOT NULL,
  distance_obstacle FLOAT NOT NULL,
  etat_porte VARCHAR(20) NOT NULL,
  etat_freinage VARCHAR(20) NOT NULL,
  date_mesure DATETIME NOT NULL,
  PRIMARY KEY (id_mesure)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO mesure (vitesse, temperature_moteur, distance_obstacle, etat_porte, etat_freinage, date_mesure) VALUES
(0,   32, 5000, 'fermee', 'normal',    '2026-10-04 07:50:00'),
(85,  45, 4200, 'fermee', 'normal',    '2026-10-04 08:00:00'),
(160, 52, 3500, 'fermee', 'normal',    '2026-10-04 08:10:00'),
(230, 61, 2700, 'fermee', 'normal',    '2026-10-04 08:20:00'),
(285, 68, 2500, 'fermee', 'normal',    '2026-10-04 08:30:00'),
(290, 71, 1800, 'fermee', 'normal',    '2026-10-04 08:40:00'),
(295, 76,  900, 'fermee', 'normal',    '2026-10-04 08:50:00'),
(300, 82,  700, 'fermee', 'alerte',    '2026-10-04 09:00:00'),
(250, 84,  500, 'fermee', 'alerte',    '2026-10-04 09:10:00'),
(210, 79,  450, 'fermee', 'freinage',  '2026-10-04 09:20:00'),
(120, 73,  300, 'fermee', 'freinage',  '2026-10-04 09:30:00'),
(60,  65, 1200, 'fermee', 'normal',    '2026-10-04 09:40:00'),
(0,   58, 3000, 'ouverte','normal',    '2026-10-04 09:50:00'),
(0,   55, 3000, 'fermee', 'normal',    '2026-10-04 10:00:00'),
(180, 66, 1500, 'fermee', 'normal',    '2026-10-04 10:10:00'),
(275, 78, 1100, 'fermee', 'normal',    '2026-10-04 10:20:00'),
(305, 86,  550, 'fermee', 'alerte',    '2026-10-04 10:30:00'),
(190, 74,  800, 'fermee', 'freinage',  '2026-10-04 10:40:00');
