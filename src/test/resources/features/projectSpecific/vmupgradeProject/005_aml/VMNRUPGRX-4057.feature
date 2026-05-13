#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-4057" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-4057
@aml_regression
@aml_regression_set_03
@jc_testing
@full_regression

Feature: [VMNRUPGRX-4057] - Not able to see Pop up Icon in Description column in Contributing transaction section of automated aml alert.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Description Pop-Up for Automated Alert with Contributed Transactions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I execute the following query and get an alert id
      | SELECT ALERT_IDENTIFIER FROM ALERT_HEADER WHERE ALERT_KEY IN (SELECT ALERT_KEY FROM ALERT_REASONS ar JOIN DET_TXN_LINK dtx on ar.DATASOURCE_RECORD_ID = dtx.TXN_ID JOIN TRANSACTIONS t ON ar.DATASOURCE_RECORD_ID = t.TXN_ID WHERE LENGTH(t.TRANS_REF_DESC) > 50) |
    And I enter the remembered alertId into the field with xpath "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I select the first available alert on All Alerts Page
    And I wait here for: "2" seconds
    And I click on element with XPath: "//a[@title='Contrib Trx: View']"
    And I execute the following query and get a Transaction ID
      | SELECT t.SOURCE_TXN_NUM FROM TRANSACTIONS t WHERE t.TXN_ID IN (SELECT dtx.TXN_ID FROM DET_TXN_LINK dtx JOIN ALERT_REASONS ar on ar.DATASOURCE_RECORD_ID = dtx.TXN_ID JOIN ALERT_HEADER ah ON ah.ALERT_KEY = ar.ALERT_KEY WHERE ah.ALERT_IDENTIFIER='[alertId]') AND LENGTH(t.TRANS_REF_DESC) > 50 |
    And I click on element with XPath: "//a[@id='ToolTables_VMAML_Alert_ContributingTransactions_interactiveListTable_5']"
    Then I ensure the checkbox in pop-up with id "ToolTables_VMAML_Alert_ContributingTransactions_interactiveListTable_15" is selected
    When I click on element with XPath: "//div[contains(@class,'DTTT_collection_background')]"
    #And I click on element with XPath: "//a[contains(@id,'EIM_TransactionListDecriptionPopup')]"
    And I click on element with XPath: "//table[@id='VMAML_Alert_ContributingTransactions_interactiveListTable']//tbody/tr[1]/td[count(//table[@id='VMAML_Alert_ContributingTransactions_interactiveListTable']//th[contains(@class,'MENTION')]/preceding-sibling::th) + 1]"
    And I wait here for: "2" seconds
    #And I remember value at Description field
    And I execute the following query and get a Transaction Description
      | SELECT t.TRANS_REF_DESC FROM TRANSACTIONS t where t.SOURCE_TXN_NUM ='[transactionId]' |
    And I remember text from element with XPath: "//*[@id='[transactionId]']/td[14]"
    Then I compare values from UI and from database

    Examples:
      | user                |
      | test_lpe_inv        |
