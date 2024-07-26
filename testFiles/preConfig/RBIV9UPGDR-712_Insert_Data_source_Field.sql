-- NetReveal Platform
-- Copyright 2024 NetReveal (UK) Limited (or one of its affiliates).  All rights reserved.
SET ECHO ON
WHENEVER SQLERROR EXIT FAILURE ROLLBACK


-------------------- temporary workaround by SAI
INSERT INTO DATA_SOURCE (ID, NAME, DESCRIPTION, IS_DELETED, NEW_ALERT_DOMAIN_ID, NEW_ALERT_ORGANIZATION_ID, NEW_ALERT_WF_ACTION_REASON_ID, NEW_ALERT_WF_STATUS_ID, NEW_ALERT_USER_ID, SAVE_DATA_HIT, SAVE_DATA_NOHIT, IN_DATA_TABLE_HIT, IN_DATA_TABLE_NOHIT, ALERT_ENTITY_NAME) VALUES( (SELECT next_id FROM UNIQUE_KEYS uk WHERE uk.TABLE_NAME = 'DATA_SOURCE'), 'RBRO_GenericTransaction', 'Transaction Filtering data source for incoming and outgoing ISO 20022 (SWIFT MX or SEPA) RBRO messages or transactions - copy of GenericTransaction data source incl. RBI customizations', 0, (SELECT ID FROM DOMAINS d WHERE d.code='WLM_TRA'), (SELECT ID FROM ORGANIZATION_UNITS ou WHERE ou.NAME = 'Shared'), (SELECT ID FROM WORKFLOW_ACTION_REASONS war WHERE war.code='R_WLM_WL_004'), (SELECT ID FROM WORKFLOW_STATUSES ws WHERE ws.code='S_WLM_WL_002'), 0, 0, 0, NULL, NULL, 'WLM Alert');
UPDATE UNIQUE_KEYS uk SET next_id = next_id + 1 WHERE uk.TABLE_NAME = 'DATA_SOURCE';
--------------------------

Insert into data_source_field values ((select NEXT_ID+1 from unique_keys where table_name = 'DATA_SOURCE_FIELD'),'header_biz_msg_id','biz_msg_id',0,-2,(select ID from data_source where name = 'GenericTransaction' and is_deleted = '0'),0,0,0,0,null,'0',0,null);
Insert into data_source_field values ((select NEXT_ID+2 from unique_keys where table_name = 'DATA_SOURCE_FIELD'),'header_biz_msg_id','biz_msg_id',0,-2,(select ID from data_source where name = 'RBRO_GenericTransaction' and is_deleted = '0'),0,0,0,0,null,'0',0,null);
Insert into data_source_field values ((select NEXT_ID+3 from unique_keys where table_name = 'DATA_SOURCE_FIELD'),'return_id','return id for pacs.004',0,-2,(select ID from data_source where name = 'RBRO_GenericTransaction' and is_deleted = '0'),0,0,0,0,null,'0',0,null);
Insert into data_source_field values ((select NEXT_ID+4 from unique_keys where table_name = 'DATA_SOURCE_FIELD'),'return_id','return id for pacs.004',0,-2,(select ID from data_source where name = 'GenericTransaction' and is_deleted = '0'),0,0,0,0,null,'0',0,null);

UPDATE unique_keys SET NEXT_ID=NEXT_ID+5 where table_name = 'DATA_SOURCE_FIELD';

INSERT INTO db_scripts (dcr_no, dcr_desc, date_applied, version) SELECT COALESCE(MAX(dcr_no), 0) + 1, 'RBIV9UPGDR-712_Insert_Data_source_Field.sql', CURRENT_TIMESTAMP, '1.5.0' FROM db_scripts;

commit;