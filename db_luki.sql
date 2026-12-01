-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for db_jurusan2
CREATE DATABASE IF NOT EXISTS `db_jurusan2` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_lt_0900_as_cs */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_jurusan2`;

-- Dumping structure for table db_jurusan2.tbl_guru
CREATE TABLE IF NOT EXISTS `tbl_guru` (
  `id_guru` int NOT NULL AUTO_INCREMENT,
  `nama_guru` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_lt_0900_as_cs NOT NULL,
  `nip` varchar(20) COLLATE utf8mb4_lt_0900_as_cs NOT NULL,
  `id_mapel` int NOT NULL,
  `no_hp` varchar(15) COLLATE utf8mb4_lt_0900_as_cs DEFAULT NULL,
  `alamat` text COLLATE utf8mb4_lt_0900_as_cs,
  PRIMARY KEY (`id_guru`),
  KEY `fk_guru_mapel` (`id_mapel`),
  CONSTRAINT `fk_guru_mapel` FOREIGN KEY (`id_mapel`) REFERENCES `tbl_mapel` (`id_mapel`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_lt_0900_as_cs;

-- Dumping data for table db_jurusan2.tbl_guru: ~0 rows (approximately)
INSERT INTO `tbl_guru` (`id_guru`, `nama_guru`, `nip`, `id_mapel`, `no_hp`, `alamat`) VALUES
	(1, 'Budi Santoso, S.Kom.', '', 1, '081234567890', 'Jl. Merdeka No. 10, Bandung'),
	(2, 'Siti Aminah, M.Pd.', '', 1, '081298765432', 'Jl. Sudirman No. 25, Bandung'),
	(3, 'Andi Pratama, S.T.', '', 2, '085712345678', 'Jl. Asia Afrika No. 5, Bandung');

-- Dumping structure for table db_jurusan2.tbl_mapel
CREATE TABLE IF NOT EXISTS `tbl_mapel` (
  `id_mapel` int NOT NULL AUTO_INCREMENT,
  `nama_mapel` varchar(100) COLLATE utf8mb4_lt_0900_as_cs NOT NULL,
  `kode_mapel` varchar(20) COLLATE utf8mb4_lt_0900_as_cs NOT NULL,
  PRIMARY KEY (`id_mapel`),
  UNIQUE KEY `kode_mapel` (`kode_mapel`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_lt_0900_as_cs;

-- Dumping data for table db_jurusan2.tbl_mapel: ~0 rows (approximately)
INSERT INTO `tbl_mapel` (`id_mapel`, `nama_mapel`, `kode_mapel`) VALUES
	(1, 'Basis Data', 'RPL-01'),
	(2, 'Pemrograman Web', 'RPL-02'),
	(3, 'Matematika', 'UM-01');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
