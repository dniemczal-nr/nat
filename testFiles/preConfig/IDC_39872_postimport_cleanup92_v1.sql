-- *******************************************************
-- RBG V9 Upgrade     
-- Date         : 13 JUNE 2024
-- Description  : Update - Clean up WLM config after joining 7.2 TF and 7.2 ES configs
-- Author       : Jakub Szymaniak
-- JIRA         : IDC-39872 / RBIV9UPGDR-562
-- *******************************************************

UPDATE CHECK_DEFINITION SET IS_DELETED = 1 WHERE ID IN (SELECT CHECK_DEFINITION_ID FROM LIST_CHECK WHERE LIST_ID = (SELECT ID FROM LIST_DEFINITION WHERE LIST_DEFINITION_NAME = 'RBMY_local_blacklist'));
UPDATE LIST_INDEX SET IS_DELETED = 1 WHERE LIST_DEFINITION_ID = (SELECT ID FROM LIST_DEFINITION WHERE LIST_DEFINITION_NAME = 'RBMY_local_blacklist');
UPDATE LIST_DEFINITION SET IS_DELETED = 1 WHERE LIST_DEFINITION_NAME = 'RBMY_local_blacklist';

UPDATE DATA_SOURCE SET IN_DATA_TABLE_HIT = NULL WHERE NAME in ('ENTITY_LIST_DELTA','ENTITY_LIST_FULL','MANUAL_NAME_SCREENING','RBRU_ENTITY');

INSERT INTO BUSINESS_AREAS (ID,NAME,LIST_ID,DATA_SOURCE_ID,PERMISSION_ID,IS_DELETED) VALUES	 (
(SELECT next_id FROM UNIQUE_KEYS uk WHERE uk.TABLE_NAME = 'BUSINESS_AREAS'),
'Entity Delta vs List Full',
(SELECT id FROM LIST_DEFINITION ld WHERE LIST_DEFINITION_NAME ='WLM_ENTITY_SCREENING' AND IS_DELETED = 0),
(SELECT id FROM DATA_SOURCE ds WHERE ds.name = 'ENTITY_LIST_FULL'),
0,
0);

UPDATE UNIQUE_KEYS uk
SET next_id = next_id + 1
WHERE uk.TABLE_NAME = 'BUSINESS_AREAS';

-----------------------------------------------------------------

INSERT INTO db_scripts (dcr_no, dcr_desc, date_applied, version)
SELECT COALESCE(MAX(dcr_no), 0) + 1, 'IDC_39872_postimport_cleanup92_v1.sql', CURRENT_TIMESTAMP, 'R2.0.0' FROM db_scripts;
 
COMMIT;