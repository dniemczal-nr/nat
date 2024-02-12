#mvn clean verify -Dcucumber.filter.tags="@PRO_247_Add_QA_Flag_Command_Control_CDD-ODD_Alert_Current_Reports"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_247_Add_QA_Flag_Command_Control_CDD-ODD_Alert_Current_Reports
@BHFSGEP-6741
@screenshot

Feature: Project Specific - 247 - Add QA Flag to Command and Control CDD-ODD Alert Current Reports

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Add QA Flag to Command and Control CDD-ODD Alert Current Reports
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
    And I click on link with text: "Current Report"
    And I select value: "<domain id>" from dropdown list with name: "CHANNEL_ID"
    And I select value: "Alerts" from dropdown list with name: "DATASOURCE_ID"
    And I select value: "<category>" from dropdown list with name: "CATEGORY_ID"
    And I select value: "Alert Status" from dropdown list with name: "DIMENSION_ID"
    And I select value: "Count of Alerts" from dropdown list with name: "METRIC_ID"
    And I click element by id: "sys_cc_current_report_sectionsys_cc_report_plot_button2"
    And I click on link with text: "Summary View"
    Then I see link with text: "Alert QA"
    And I click on link with text: "Detailed View"
    Then I see link with text: "Alert QA"
    When I click on link with text: "Alert QA"
    Then I see value: "Y" in cell: "7" in row: "2" in section id: "sectionContent-section1987"

    Examples:
      | user  | id          | domain id                 | status id | category                          |
      | admin | A2301497345 | CDD - ODD                 | Alert QA  | Active ODD Alerts                 |
      | admin | CDDRT%      | CDD - Customer Acceptance | Alert QA  | Active Customer Acceptance Alerts |