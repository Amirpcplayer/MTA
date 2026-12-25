-- Faction / Gang migration for the revised faction IDs.
-- Ensure the ICA contract balance field exists (safe to run more than once).
SET @has_contract_value_column = (
    SELECT COUNT(*)
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'accounts'
      AND COLUMN_NAME = 'pContractValue'
);
SET @add_contract_value_sql = IF(
    @has_contract_value_column = 0,
    'ALTER TABLE accounts ADD COLUMN pContractValue BIGINT NOT NULL DEFAULT 0',
    'SELECT 1'
);
PREPARE faction_contract_stmt FROM @add_contract_value_sql;
EXECUTE faction_contract_stmt;
DEALLOCATE PREPARE faction_contract_stmt;

-- BACK UP the database before running this file.
-- This preserves all account data and only resets retired faction memberships/skins.
START TRANSACTION;

CREATE TABLE IF NOT EXISTS accounts_faction_retired_backup LIKE accounts;

INSERT IGNORE INTO accounts_faction_retired_backup
SELECT *
FROM accounts
WHERE pFaction IN (8,10,11,12,13,14,15,16);

-- Retire Shahrdar and the old Gang factions without shifting any faction IDs.
UPDATE accounts
SET pFaction = 0,
    pFactionRank = 0,
    pFactionSkin = 0,
    pFactionWarn = 0,
    pSpawn = 0
WHERE pFaction IN (8,10,11,12,13,14,15,16);

-- ICA keeps faction ID 5. Reset legacy Hitman skins to the new ICA default if invalid.
UPDATE accounts
SET pFactionSkin = 6
WHERE pFaction = 5
  AND (pFactionSkin IS NULL OR pFactionSkin NOT IN (6,279,144,294));

-- NG now uses only the five default GTA models: 3, 4, 5, 7, 8.
UPDATE accounts
SET pFactionSkin = 3
WHERE pFaction = 3
  AND (pFactionSkin IS NULL OR pFactionSkin NOT IN (3,4,5,7,8));

-- FBI no longer shares the PD model 280; migrate that legacy skin to FBI model 286.
UPDATE accounts
SET pFactionSkin = 286
WHERE pFaction = 2 AND pFactionSkin = 280;

-- Keep Training limited to its two configured skins.
UPDATE accounts
SET pFactionSkin = 172
WHERE pFaction = 6
  AND (pFactionSkin IS NULL OR pFactionSkin NOT IN (172,227));

COMMIT;


-- ICA identity concealment persistence.
CREATE TABLE IF NOT EXISTS ica_hidden_players (
    accountID INT NOT NULL PRIMARY KEY,
    hiddenAt INT NOT NULL
) ENGINE=InnoDB;
