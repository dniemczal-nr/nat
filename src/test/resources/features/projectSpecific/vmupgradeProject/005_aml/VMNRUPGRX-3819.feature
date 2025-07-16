#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3819" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3819
@aml_regression
@full_regression

Feature: [VMNRUPGRX-3819] - Typos in Column Names for "Export to CSV" Functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify values at exported file
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I execute the following query and get an alert id
      | SELECT DISTINCT ah.ALERT_IDENTIFIER FROM ALERT_HEADER ah JOIN ALERT_REASONS ar ON ah.ALERT_KEY = ar.ALERT_KEY WHERE ar.DATASOURCE_RECORD_ID IN (SELECT TXN_ID FROM DET_TXN_LINK WHERE DETECTION_ID IN (SELECT DETECTION_ID FROM DET_TXN_LINK GROUP BY DETECTION_ID HAVING COUNT(*) > 5)) |
    And I enter the remembered alertId into the field with xpath "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I select the first available alert on All Alerts Page
    And I wait here for: "5" seconds
    And I click on element with XPath: "//a[@title='Contrib Trx: View']"
    And I click on element with XPath: "//a[@id='ToolTables_VMAML_Alert_ContributingTransactions_interactiveListTable_5']"
    And I wait here for: "2" seconds
    Then I ensure the checkbox labeled "Branch ID" is selected via label
    And I ensure the checkbox labeled "Unlink" is selected via label
    Given I verify the locked entities directory exists
    When I click on element with XPath: "//div[contains(@class,'DTTT_collection_background')]"
    And I hover over element using xpath: "//a[@id='VMAML_Alert_ContributingTransactionsVMAML_ContributingTrans_ExportToCSV5']" and click element using xpath: "//a[@id='VMAML_Alert_ContributingTransactionsVMAML_ContributingTrans_ExportToCSV_AllBtnVMAML_ContributingTrans_ExportToCSV10']"
    Then I assert the exported "Contributing_Transactions.CSV" file must contain headers
      | Branch ID |
      | Unlink    |

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |