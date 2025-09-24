#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3712" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3712
@aml_regression
@full_regression

@mk_testing
Feature: [VMNRUPGRX-3712] - Alerting Subjects - problems with Open Alerts statuses

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify number of Closed Alerts and Open Alerts at Alerting Subjects screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I execute the following query and get a customer id
      | SELECT c.CUSTOMER_SOURCE_REF_ID FROM customers c LEFT OUTER JOIN ALERT_HEADER ah ON c.CUSTOMER_ID=ah.CUSTOMER_ID WHERE ah.WW_DOMAIN_CODE IN ('AML','SUSPICIOUS_ACTIVITY') AND ah.WW_STATUS_CODE IN (SELECT CODE FROM WORKFLOW_STATUSES WHERE NAME='New') AND c.CUSTOMER_ID IN (SELECT subject_id FROM ALERTING_SUBJECTS WHERE CLOSED_ALERTS_NO IS NOT NULL AND ACTIVE_ALERTS_NO IS NOT NULL) FETCH FIRST 1 ROWS ONLY|
    And I open menu item: "Group Work->Alerting Subjects"
    And I wait here for: "20" seconds
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_AlertingSubjects_interactiveListTable_EIM_AlertingSubjects_ID_filterCell_0"]"
    And I wait here for: "20" seconds
    And I click on element with XPath: "//a[@id='ToolTables_VMEIM_AlertingSubjects_interactiveListTable_8']"
    And I ensure the checkbox labeled "Number Closed Alerts" is selected via label
    And I ensure the checkbox labeled "Open Alerts" is selected via label
    And I click on element with XPath: "//div[contains(@class,'DTTT_collection_background')]"
    And I store value from UI element xpath "//td[contains(@class, ' CLOSED_ALERTS_NO')]" in variable "ClosedAlertsNo"
    And I remember variable "ClosedAlertsNoDB" after executing the following query for column "CLOSED_ALERTS_NO":
      | SELECT COUNT(*) AS CLOSED_ALERTS_NO FROM ALERT_HEADER WHERE CUSTOMER_SOURCE_REF_ID = '[customerId]' AND IS_OPEN='N' |
    Then I compare scenario variable "ClosedAlertsNo" with scenario variable "ClosedAlertsNoDB"
    And I store value from UI element xpath "//td[contains(@class, ' ACTIVE_ALERTS_NO')]" in variable "ActiveAlertsNo"
    And I remember variable "ActiveAlertsNoDB" after executing the following query for column "ACTIVE_ALERTS_NO":
      | SELECT COUNT(*) AS ACTIVE_ALERTS_NO FROM ALERT_HEADER WHERE CUSTOMER_SOURCE_REF_ID = '[customerId]' AND IS_OPEN='Y' AND WW_STATUS_CODE IN (SELECT CODE FROM WORKFLOW_STATUSES WHERE ACTIVE_FLAG='Y') |
    Then I compare scenario variable "ActiveAlertsNo" with scenario variable "ActiveAlertsNoDB"
    When I am on Main Menu
    And I execute the following query and get an alert id
      | SELECT ALERT_IDENTIFIER FROM ALERT_HEADER ah WHERE WW_STATUS_CODE IN (SELECT CODE FROM WORKFLOW_STATUSES WHERE NAME='New') AND CUSTOMER_SOURCE_REF_ID='[customerId]' AND ah.WW_DOMAIN_CODE IN ('AML','SUSPICIOUS_ACTIVITY') |
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I enter remembered value into field with id "VMEIM_AlertsSearch__VMEIM_SearchAlertId"
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I select first not locked Alert checkbox on All Alerts Page
    And I assign alert to user "VM LPE Risk Systems Manager Test" from user group "eu-aml-lpe-fc-risk-systems-managers" using Mass Action Assign on All Alerts Page
    And I am on Main Menu
    And I open menu item: "Group Work->Alerting Subjects"
    And I wait here for: "20" seconds
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_AlertingSubjects_interactiveListTable_EIM_AlertingSubjects_ID_filterCell_0"]"
    And I wait here for: "20" seconds
    And I store value from UI element xpath "//td[contains(@class, ' ACTIVE_ALERTS_NO')]" in variable "ActiveAlertsNo"
    And I remember variable "ActiveAlertsNoDB" after executing the following query for column "ACTIVE_ALERTS_NO":
      | SELECT COUNT(*) AS ACTIVE_ALERTS_NO FROM ALERT_HEADER WHERE CUSTOMER_SOURCE_REF_ID = '[customerId]' AND IS_OPEN='Y' AND WW_STATUS_CODE IN (SELECT CODE FROM WORKFLOW_STATUSES WHERE ACTIVE_FLAG='Y') |
    Then I compare scenario variable "ActiveAlertsNo" with scenario variable "ActiveAlertsNoDB"
    When I am on Main Menu
    And I execute the following query and get an alert id
      | SELECT ALERT_IDENTIFIER FROM ALERT_HEADER ah WHERE WW_STATUS_CODE IN (SELECT CODE FROM WORKFLOW_STATUSES WHERE NAME='New') AND WW_DOMAIN_CODE IN ('AML','SUSPICIOUS_ACTIVITY') AND CUSTOMER_SOURCE_REF_ID='[customerId]' |
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I enter remembered value into field with id "VMEIM_AlertsSearch__VMEIM_SearchAlertId"
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I select the first available alert on All Alerts Page
    And I select key action type: "Close as Suspicious"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I am on Main Menu
    And I open menu item: "Group Work->Alerting Subjects"
    And I wait here for: "60" seconds
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_AlertingSubjects_interactiveListTable_EIM_AlertingSubjects_ID_filterCell_0"]"
    And I wait here for: "20" seconds
    And I store value from UI element xpath "//td[contains(@class, ' ACTIVE_ALERTS_NO')]" in variable "ActiveAlertsNo"
    And I remember variable "ActiveAlertsNoDB" after executing the following query for column "ACTIVE_ALERTS_NO":
      | SELECT COUNT(*) AS ACTIVE_ALERTS_NO FROM ALERT_HEADER WHERE CUSTOMER_SOURCE_REF_ID = '[customerId]' AND IS_OPEN='Y' AND WW_STATUS_CODE IN (SELECT CODE FROM WORKFLOW_STATUSES WHERE ACTIVE_FLAG='Y') |
    Then I compare scenario variable "ActiveAlertsNo" with scenario variable "ActiveAlertsNoDB"
    And I store value from UI element xpath "//td[contains(@class, ' CLOSED_ALERTS_NO')]" in variable "ClosedAlertsNo"
    And I remember variable "ClosedAlertsNoDB" after executing the following query for column "CLOSED_ALERTS_NO":
      | SELECT COUNT(*) AS CLOSED_ALERTS_NO FROM ALERT_HEADER WHERE CUSTOMER_SOURCE_REF_ID = '[customerId]' AND IS_OPEN='N' |
    Then I compare scenario variable "ClosedAlertsNo" with scenario variable "ClosedAlertsNoDB"

    Examples:

      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

