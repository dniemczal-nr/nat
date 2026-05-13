#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-4059" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-4059
@aml_regression
@aml_regression_set_03
@jc_testing
@full_regression

Feature: [VMNRUPGRX-4059] - In Contributing transaction section Transaction id and Account id is in ‘Read only’ Format , it should be Hyperlink

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Audit Log Entry at Alert Details
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    #And I execute the following query and get an alert id
    #  | SELECT DISTINCT ah.ALERT_IDENTIFIER FROM ALERT_HEADER ah JOIN ALERT_REASONS ar ON ah.ALERT_KEY = ar.ALERT_KEY WHERE ar.DATASOURCE_RECORD_ID IN (SELECT TXN_ID FROM DET_TXN_LINK WHERE DETECTION_ID IN (SELECT DETECTION_ID FROM DET_TXN_LINK GROUP BY DETECTION_ID HAVING COUNT(*) > 5)) |
    #And I enter the remembered alertId into the field with xpath "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      				 |
      | Created Between/From | 01/01/2015 				 |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Active/Inactive      | Active                    |
    And I click button with label: "Search"
    And I wait here for: "2" seconds
    And I select the first available alert on All Alerts Page
    And I wait here for: "2" seconds
    And I click on element with XPath: "//a[@title='Contrib Trx: View']"
    And I click on element with XPath: "//table[@id='VMAML_Alert_ContributingTransactions_interactiveListTable']//tr[1]/td[contains(@class,'SOURCE_TXN_NUM')]//a"
    And I click element by id: "back"
    Then I click on element with XPath: "//table[@id='VMAML_Alert_ContributingTransactions_interactiveListTable']//tr[1]/td[contains(@class,'ACCOUNT_SOURCE_REF_ID')]//a"

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
