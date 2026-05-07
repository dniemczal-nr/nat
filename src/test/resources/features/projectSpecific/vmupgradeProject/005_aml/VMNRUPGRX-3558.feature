#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3558" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3558
@aml_regression
@aml_regression_set_02
@jc_testing
@full_regression

Feature: [VMNRUPGRX-3558] - When unlinked a transaction from an alert, transaction I’d with more characters was displayed in successful message and in Alert audit log

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Audit Log Entry at Alert Details
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I execute the following query and get an alert id
      | SELECT ah.ALERT_IDENTIFIER FROM ALERT_HEADER ah WHERE EXISTS (SELECT 1 FROM ALERT_REASONS ar JOIN DET_TXN_LINK dtx ON dtx.DETECTION_ID = ar.REASON_SRC_UNIQUE_ID JOIN TRANSACTIONS txn ON txn.SOURCE_TXN_UNIQUE_ID = dtx.TXN_ID WHERE ar.ALERT_KEY = ah.ALERT_KEY AND ar.REASON_SRC_UNIQUE_ID IS NOT NULL AND NOT EXISTS (SELECT 1 FROM ALERT_REASONS ar_auto WHERE ar_auto.ALERT_KEY = ah.ALERT_KEY AND ar_auto.DATASOURCE_NAME = 'Transaction' AND ar_auto.DATASOURCE_RECORD_ID = txn.SOURCE_TXN_UNIQUE_ID) AND NOT EXISTS (SELECT 1 FROM WORKFLOW_WORKITEM_LINK wwl WHERE wwl.ENTITY_KEY_NUM = ah.ALERT_KEY AND wwl.ENTITY_NAME = 'SM ALERT' AND wwl.LINKED_ENTITY_KEY = txn.SOURCE_TXN_UNIQUE_ID AND wwl.LINKED_ENTITY_NAME = 'Transaction' AND wwl.ENTITY_LINK_CODE = 'TRANS_LINKEDAS_001' AND wwl.TO_TIMESTAMP = TO_TIMESTAMP('31/12/9999 00:00:00','DD/MM/YYYY HH24:MI:SS'))) FETCH FIRST 1 ROW ONLY |
    And I enter the remembered alertId into the field with xpath "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I select the first available alert on All Alerts Page
    And I wait here for: "2" seconds
	Then I click on element with XPath: "//a[@title='Contrib Trx: View']"
	When I execute the following query and get a Transaction ID
	  | SELECT txn.SOURCE_TXN_NUM FROM ALERT_HEADER ah JOIN ALERT_REASONS ar ON ar.ALERT_KEY = ah.ALERT_KEY JOIN DET_TXN_LINK dtx ON dtx.DETECTION_ID = ar.REASON_SRC_UNIQUE_ID JOIN TRANSACTIONS txn ON txn.SOURCE_TXN_UNIQUE_ID = dtx.TXN_ID WHERE ah.ALERT_IDENTIFIER = '[alertId]' AND ar.REASON_SRC_UNIQUE_ID IS NOT NULL AND NOT EXISTS (SELECT 1 FROM ALERT_REASONS ar_auto WHERE ar_auto.ALERT_KEY = ah.ALERT_KEY AND ar_auto.DATASOURCE_NAME = 'Transaction' AND ar_auto.DATASOURCE_RECORD_ID = txn.SOURCE_TXN_UNIQUE_ID) AND NOT EXISTS (SELECT 1 FROM WORKFLOW_WORKITEM_LINK wwl WHERE wwl.ENTITY_KEY_NUM = ah.ALERT_KEY AND wwl.ENTITY_NAME = 'SM ALERT' AND wwl.LINKED_ENTITY_KEY = txn.SOURCE_TXN_UNIQUE_ID AND wwl.LINKED_ENTITY_NAME = 'Transaction' AND wwl.ENTITY_LINK_CODE = 'TRANS_LINKEDAS_001' AND wwl.TO_TIMESTAMP = TO_TIMESTAMP('31/12/9999 00:00:00','DD/MM/YYYY HH24:MI:SS')) FETCH FIRST 1 ROW ONLY |
	And I wait here for: "2" seconds
	And I select and link this transaction in the UI by Transaction ID
	And I wait here for: "3" seconds
    Then I click on element with XPath: "//a[@title='Contrib Trx: View']"
    And I wait here for: "2" seconds
    Then I click on element with XPath: "//a[@title='Contrib Trx: View']"
    And I wait here for: "3" seconds
	And I scroll to element with id: "VMAML_Alert_ContributingTransactions_interactiveListTable"
	And I wait here for: "2" seconds
	And I select and unlink this transaction in the UI by Transaction ID
    Then I assert success notification includes the transaction id
    When I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60_spanicon"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I assert there is a row in the table with Date "[TODAY_DATE]" and Comment "Unlink Transaction [transactionId] From Alert [alertId]"


    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
