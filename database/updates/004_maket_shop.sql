-- MaketShop: persistent purchased accessories
-- Import this file into the existing MySQL database used by [4L]Accounts.
CREATE TABLE IF NOT EXISTS `player_makets` (
  `player_id` BIGINT UNSIGNED NOT NULL,
  `item_key` VARCHAR(24) NOT NULL,
  `enabled` TINYINT(1) NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`player_id`, `item_key`),
  KEY `idx_player_makets_enabled` (`player_id`, `enabled`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
