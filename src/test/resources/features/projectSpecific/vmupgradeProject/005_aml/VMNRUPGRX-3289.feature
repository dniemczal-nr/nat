#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3289" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3289
@aml_regression
@full_regression

Feature: [VMNRUPGRX-3289] - Alerting Subjects screen not displaying AML automated alerts, only displaying manually created alerts and WLM alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify existence of manual and automated alerts at Alerting Subjects screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Alerting Subjects"
    And I execute the following query and get a customer id
      | SELECT * FROM (SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) AS ALERT_COUNT FROM ALERT_HEADER ah WHERE IS_OPEN = 'Y' AND WW_STATUS_ACTIVE_FLAG = 'Y' AND CUSTOMER_SOURCE_REF_ID IS NOT NULL GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY) > 1 AND EXISTS (SELECT 1 FROM ALERT_HEADER ah2 WHERE ah2.SOURCE_SYSTEM = 'SM' AND ah2.CUSTOMER_SOURCE_REF_ID = ah.CUSTOMER_SOURCE_REF_ID AND ah2.IS_OPEN = 'Y' AND ah2.WW_STATUS_ACTIVE_FLAG = 'Y') ORDER BY dbms_random.value) WHERE rownum = 1 |
    Then I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_AlertingSubjects_interactiveListTable_EIM_AlertingSubjects_ID_filterCell_0"]"
    And I wait here for: "20" seconds
    When I store alert count for remembered customerId from DB in variable "DB_ALERT_COUNT"
    And I store value from UI element xpath "//td[contains(@class, 'ACTIVE_ALERTS_NO')]" in variable "UI_ALERT_COUNT"
    Then I compare scenario variable "DB_ALERT_COUNT" with scenario variable "UI_ALERT_COUNT"

    Examples:

      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
