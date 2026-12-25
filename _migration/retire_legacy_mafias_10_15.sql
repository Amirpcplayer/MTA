-- Retire the six legacy fixed Mafia groups (IDs 10-15).
-- Run this once against the live server database BEFORE creating new mafias.
-- Back up the database first. All affected rows are copied to backup tables.
-- The player-created Mafia system remains installed; only legacy IDs 10-15 are retired.

START TRANSACTION;

CREATE TABLE IF NOT EXISTS accounts_legacy_mafia_10_15_backup LIKE accounts;
INSERT IGNORE INTO accounts_legacy_mafia_10_15_backup
SELECT * FROM accounts WHERE pMafia IN (10,11,12,13,14,15);

CREATE TABLE IF NOT EXISTS mafia_legacy_10_15_backup LIKE mafia;
INSERT IGNORE INTO mafia_legacy_10_15_backup
SELECT * FROM mafia WHERE mID IN (10,11,12,13,14,15);

CREATE TABLE IF NOT EXISTS mafiavehicles_legacy_10_15_backup LIKE MafiaVehicles;
INSERT IGNORE INTO mafiavehicles_legacy_10_15_backup
SELECT * FROM MafiaVehicles WHERE MafiaID IN (10,11,12,13,14,15);

CREATE TABLE IF NOT EXISTS turfs_legacy_mafia_10_15_backup LIKE turfs;
INSERT IGNORE INTO turfs_legacy_mafia_10_15_backup
SELECT * FROM turfs
WHERE turfOwner IN (10,11,12,13,14,15)
   OR turfStable IN (10,11,12,13,14,15)
   OR turfAttacked IN (10,11,12,13,14,15);

CREATE TABLE IF NOT EXISTS wars_legacy_mafia_10_15_backup LIKE wars;
INSERT IGNORE INTO wars_legacy_mafia_10_15_backup
SELECT * FROM wars
WHERE warAttacker IN (10,11,12,13,14,15)
   OR warDefender IN (10,11,12,13,14,15);

UPDATE accounts
SET pMafia = 0, pMafiaRank = 0, pMafiaName = '0'
WHERE pMafia IN (10,11,12,13,14,15);

DELETE FROM MafiaVehicles WHERE MafiaID IN (10,11,12,13,14,15);
DELETE FROM turfs
WHERE turfOwner IN (10,11,12,13,14,15)
   OR turfStable IN (10,11,12,13,14,15)
   OR turfAttacked IN (10,11,12,13,14,15);
DELETE FROM wars
WHERE warAttacker IN (10,11,12,13,14,15)
   OR warDefender IN (10,11,12,13,14,15);
DELETE FROM mafia WHERE mID IN (10,11,12,13,14,15);

COMMIT;
