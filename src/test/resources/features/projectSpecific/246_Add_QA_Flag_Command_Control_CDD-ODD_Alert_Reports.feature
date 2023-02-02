#mvn clean verify -Dcucumber.filter.tags="@PRO_246_Add_QA_Flag_Command_Control_CDD-ODD_Alert_Reports" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_246_Add_QA_Flag_Command_Control_CDD-ODD_Alert_Reports
@BHFSGEP-6740
@screenshot

Feature: Project Specific - 246 - Add QA Flag to Command and Control CDD-ODD Alert reports

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Add QA Flag to Command and Control CDD-ODD Alert reports
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click on supplementary attributes : "ab-section-divider"
    And I select value: "<domain id>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I click on link with text: "Saved Reports"
    And I select value: "<domain id>" from dropdown list with name: "SEARCH_CHANNEL_ID"
    And I enter value: "CDD101%" to text field with ValueName: "SEARCH_REPORT_NAME"
    And I click element by id: "Search"
    And I click element by text: "CDD101 - Current ODD Alerts by Status"
    And I click on link with text: "Summary View"
    Then I see link with text: "Alert QA"
    And I click on link with text: "Detailed View"
    Then I see link with text: "Alert QA"
    When I click on link with text: "Alert QA"
    Then I see value: "Y" in cell: "7" in row: "2" in section id: "sys_cc_report_detailed_view_section_listTable"

    Examples:
      | user  | id          | domain id | status id |
      | admin | A2301497345 | CDD - ODD | Alert QA  |