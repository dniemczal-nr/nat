#mvn clean verify -Dcucumber.filter.tags="@PRO_104_ID&V_Alertscreen_ID&Vreviewalerts"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_104_ID&V_Alertscreen_ID&Vreviewalerts
@BHFSGEP-3059
@screenshot

Feature: Project Specific - 104 - Alert screen for ID&V review alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Alert screen for ID&V review alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click on supplementary attributes : "ab-section-divider"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Assemble and View Alert Information"
    And I see link with text: "Key Actions"
    And I see link with text: "ID&V Alert Details"
    And I see value: "ID&V Details" in field: "ab-collapse expanded" in section name: "ID&V Alert Details"
    Then I see value: "Subject Name" in field: "Subject Name" in section name: "ID&V Alert Details"
    When I click on link navigate to Page
    Then I see link with text: "Biographical Summary"
    When I click element by id: "back"
    And I see link with text: "Notes"

    Examples:
      | user  | id           |
      | admin | CDDIDV249632 |