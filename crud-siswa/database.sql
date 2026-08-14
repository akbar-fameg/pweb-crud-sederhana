-- =========================================================
-- Database: crud_login
-- Project : CRUD Sederhana + Login (PHP Native + MySQLi)
-- =========================================================

CREATE DATABASE IF NOT EXISTS `crud_login`;
USE `crud_login`;

-- Tabel untuk akun login
CREATE TABLE `users` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(50) NOT NULL,
  `password` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB;

-- Akun default: username = admin, password = admin123
INSERT INTO `users` (`username`, `password`) VALUES
('admin', 'admin123');

-- Tabel data siswa
CREATE TABLE `siswa` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `nis` VARCHAR(20) NOT NULL,
  `nama` VARCHAR(100) NOT NULL,
  `jurusan` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB;

-- Contoh data
INSERT INTO `siswa` (`nis`, `nama`, `jurusan`) VALUES
('2026001', 'Ridho Putra Efendi', 'Rekayasa Perangkat Lunak'),
('2026002', 'Siti Aminah', 'Teknik Komputer Jaringan');
