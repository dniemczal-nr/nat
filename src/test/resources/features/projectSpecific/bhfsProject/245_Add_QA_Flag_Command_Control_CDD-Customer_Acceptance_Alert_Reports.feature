#mvn clean verify -Dcucumber.filter.tags="@PRO_245_Add_QA_Flag_Command_Control_CDD-Customer_Acceptance_Alert_Reports"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_245_Add_QA_Flag_Command_Control_CDD-Customer_Acceptance_Alert_Reports
@BHFSGEP-6739
@screenshot

Feature: Project Specific - 245 - Add QA Flag to Command and Control CDD-Customer Acceptance Alert reports

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Add QA Flag to Command and Control CDD-Customer Acceptance Alert reports
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click on supplementary attributes : "ab-section-divider"
    And I select value: "<doamain id>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I click on link with text: "Saved Reports"
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "SEARCH_CHANNEL_ID"
    And I enter value: "CDD001%" to text field with ValueName: "SEARCH_REPORT_NAME"
    And I click element by id: "Search"
    And I click element by text: "CDD001 - Current Customer Acceptance Alerts by Status"
    And I click on link with text: "Summary View"
    And I click on link with text: "Detailed View"
    Then I see link with text: "Alert QA"

    Examples:
      | user  | id                  | doamain id                | status id |
      | admin | CDDRT20220202407253 | CDD - Customer Acceptance | Alert QA  |