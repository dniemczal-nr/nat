#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#
@all
@common
@P2
@CDDODD_MainAlertScreen
Feature: [CDD][P2] CDD-ODD - Main Alert Screen

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario: I check fields on main screen for CDD and ODD alerts
#    WORKAROUND
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I run test for following jira stories: "DNBPLATMIG-1237"
    And I click popup with hint: "CDD Risk", in row: "1" in field "CDD_RISK_POPUP" in section name: "CDD Alerts"
    And I click button with label: "Close" in popup section
    Then I clear step specific jiras
    And I enter value: "New" to filter field: "Status"
    And I enter value: "PATRICK CHINAMASA" to filter field: "Customer Name"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "CDD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    When I run test for following jira stories: "DNBPLATMIG-1660"
    And I click button with label: "Risk Score Analysis"
    And I see value: "Risk Score Analysis" in field: "CURRENT_VIEW"
    And I click on tab with label: "Alerts"
    And I enter value: "CDD" to filter field: "Alert Identifier"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Customers"
    And I store value in field: "CUSTOMER_SOURCE_REF_ID" in row: "1" in section name: "Customers"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "Customers"
    And I create new Case from Customer by toolbar button with caseNarrative: "Test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I create Altinn Report with caseReasons: "Annet"
    And I go to Home Page
    ## ---- CDD PART ----
    When I log into application by login: "cdd_workflow_check" and password: "Password1"
    Then I run test for following jira stories: "DNBPLATMIG-1237"
    And I click on link in row: "1" in field "CDD_RISK_POPUP" in section name: "CDD Alerts"
    And I click button with label: "Close" in popup section
    Then I clear step specific jiras
    Then I run test for following jira stories: "DNBPLATMIG-1236"
    Then I enter text: "AT_1_CDDODD_000011" in column named: "Customer ID" in section name: "CDD Alerts"
    And I see value: "No" in column: "SAR Reported" in row: "1" in section name: "CDD Alerts"
    Then I enter text: "AT_1_CDDODD_000003" in column named: "Customer ID" in section name: "CDD Alerts"
    And I see value: "Yes" in column: "SAR Reported" in row: "1" in section name: "CDD Alerts"
    Then I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1311"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "CDD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click on tab with label: "Alert Management"
    And I do not see field: "DESCRIPTION"
        ## ---- ODD PART ----
    When I run DB update: "UPDATE CUSTOMERS SET business_segment_1='IT' WHERE customer_id = 'AT_1_CDDODD_000003'"
    Then I run close active CDD alert and run rescore on customer: "AT_1_CDDODD_000003"
    Then I select menu option: "Home Page" to call screen
    And I click on tab with label: "ODD Alerts"
    Then I run test for following jira stories: "DNBPLATMIG-1237"
    And I click on link in row: "1" in field "CDD_RISK_POPUP" in section name: "ODD Alerts"
    And I click button with label: "Close" in popup section
    Then I clear step specific jiras
    Then I enter text: "AT_1_CDDODD_000003" in column named: "Customer ID" in section name: "ODD Alerts"
    Then I clear step specific jiras
    Then I run test for following jira stories: "DNBPLATMIG-1236"
    And I see value: "Yes" in column: "SAR Reported" in row: "1" in section name: "ODD Alerts"
    Then I clear step specific jiras
    When I run test for following jira stories: "DNBPLATMIG-1311"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "ODD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
    And I click on tab with label: "Alert Management"
    And I do not see field: "DESCRIPTION"
    Then I logout from application
