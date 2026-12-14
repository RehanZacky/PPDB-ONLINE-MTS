CREATE DATABASE IF NOT EXISTS `spmb_mts`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `spmb_mts`;

CREATE TABLE IF NOT EXISTS `spmb_pengaturan` (
  `kunci` VARCHAR(80) NOT NULL,
  `nilai_json` LONGTEXT NOT NULL,
  `diubah_pada` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
    ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`kunci`)
) ENGINE=InnoDB
  DEFAULT CHARACTER SET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `spmb_pendaftar` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nomor_pendaftaran` VARCHAR(32) NOT NULL,
  `nama_siswa` VARCHAR(150) DEFAULT NULL,
  `kategori_santri` VARCHAR(50) DEFAULT NULL,
  `data_json` LONGTEXT NOT NULL,
  `pdf_path` VARCHAR(512) DEFAULT NULL,
  `dibuat_pada` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_spmb_pendaftar_nomor` (`nomor_pendaftaran`),
  KEY `idx_spmb_pendaftar_nama` (`nama_siswa`),
  KEY `idx_spmb_pendaftar_dibuat` (`dibuat_pada`)
) ENGINE=InnoDB
  DEFAULT CHARACTER SET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `spmb_dokumen` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `pendaftar_id` BIGINT UNSIGNED NOT NULL,
  `jenis_dokumen` VARCHAR(100) NOT NULL,
  `nama_file` VARCHAR(255) NOT NULL,
  `path_file` VARCHAR(512) NOT NULL,
  `diunggah_pada` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_spmb_dokumen_pendaftar` (`pendaftar_id`),
  CONSTRAINT `fk_spmb_dokumen_pendaftar`
    FOREIGN KEY (`pendaftar_id`)
    REFERENCES `spmb_pendaftar` (`id`)
    ON DELETE CASCADE
) ENGINE=InnoDB
  DEFAULT CHARACTER SET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;
