-- *******************************************************
-- RBG V9 Upgrade     
-- Date         : 13 JUNE 2024
-- Description  : Update - Clean up WLM config after joining 7.2 TF and 7.2 ES configs
-- Author       : Jakub Szymaniak
-- JIRA         : IDC-39872 / RBIV9UPGDR-562
-- *******************************************************

UPDATE CHECK_DEFINITION SET IS_DELETED = 0 WHERE ID IN (SELECT CHECK_DEFINITION_ID FROM LIST_CHECK WHERE LIST_ID = (SELECT ID FROM LIST_DEFINITION WHERE LIST_DEFINITION_NAME = 'RBMY_local_blacklist'));
UPDATE LIST_INDEX SET IS_DELETED = 0 WHERE LIST_DEFINITION_ID = (SELECT ID FROM LIST_DEFINITION WHERE LIST_DEFINITION_NAME = 'RBMY_local_blacklist');
UPDATE LIST_DEFINITION SET IS_DELETED = 0 WHERE LIST_DEFINITION_NAME = 'RBMY_local_blacklist';

-----------------------------------------------------------------

INSERT INTO db_scripts (dcr_no, dcr_desc, date_applied, version)
SELECT COALESCE(MAX(dcr_no), 0) + 1, 'IDC_39872_preimport_cleanup92_v1.sql', CURRENT_TIMESTAMP, 'R2.0.0' FROM db_scripts;
 
COMMIT;