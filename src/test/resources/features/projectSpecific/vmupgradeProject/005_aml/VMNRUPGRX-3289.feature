#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3289" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3289
@aml_regression
@aml_regression_set_02
@jc_testing
@full_regression

Feature: [VMNRUPGRX-3289] - Alerting Subjects screen not displaying AML automated alerts, only displaying manually created alerts and WLM alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify existence of manual and automated alerts at Alerting Subjects screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Alerting Subjects"
    And I execute the following query and get a customer id
      | SELECT customer_source_ref_id FROM (SELECT ah.customer_source_ref_id, COUNT(ah.alert_key) AS alert_count FROM alert_header ah WHERE ah.is_open='Y' AND ah.ww_status_active_flag='Y' AND ah.customer_source_ref_id IS NOT NULL AND EXISTS (SELECT 1 FROM alert_header ah2 WHERE ah2.customer_source_ref_id=ah.customer_source_ref_id AND ah2.source_system='SM' AND ah2.is_open='Y' AND ah2.ww_status_active_flag='Y') GROUP BY ah.customer_source_ref_id HAVING COUNT(ah.alert_key)>1 ORDER BY MAX(ah.alert_key) DESC) WHERE ROWNUM = 1 |
    Then I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_AlertingSubjects_interactiveListTable_EIM_AlertingSubjects_ID_filterCell_0"]"
    And I wait here for: "20" seconds
    When I store alert count for remembered customerId from DB in variable "DB_ALERT_COUNT"
    And I store value from UI element xpath "//td[contains(@class, 'ACTIVE_ALERTS_NO')]" in variable "UI_ALERT_COUNT"
    Then I compare scenario variable "DB_ALERT_COUNT" with scenario variable "UI_ALERT_COUNT"
    And I logout

    Examples:

      | user                |
      | test_lpe_inv        |
