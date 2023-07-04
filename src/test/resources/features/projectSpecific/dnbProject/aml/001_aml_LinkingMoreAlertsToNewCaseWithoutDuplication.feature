#mvn clean verify -Dcucumber.filter.tags="@001_LinkingMoreAlertsToNewCaseWithoutDuplication" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@aml
@P1
@001_LinkingMoreAlertsToNewCaseWithoutDuplication
@DNBPLATMIG-4622

Feature: [AML][AC S14][P1][DNBPLATMIG-4622] While using shortcut and linking more than one alert to a new case, an empty duplicate case is created too

  Background:
    Given I open NetReveal Environment

  # Prerequirements:
  # Creating 3 AML - Suspicious Activity Alerts
  #mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

  @DNBPLATMIG-4622_1
  Scenario Outline: Linking alerts to the new case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Status          | Triage                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
    And I click on select checkbox in row: "1" in table id: "EIM_AlertsSearchResults_interactiveListTable"
    And I click on select checkbox in row: "2" in table id: "EIM_AlertsSearchResults_interactiveListTable"
    And I click on select checkbox in row: "3" in table id: "EIM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Link alert(s) to a new case"
    And I click a value: "AML - Suspicious Activity" under arrow icon button with hint: "Link alert(s) to a new case"
    Then I see page with title: "Reason and Comment"
    When I enter value: "DNBPLATMIG-4622" to text field: "COMMENT"
    And I click button with label: "Save"
    And I am getting Case ID from main content on Case Details Page
    And I click on tab with label: "Current Alerts"
    Then I see exactly: "3" rows in section name: "Current Alerts"
    And I see following values in table
      | VALUE  |  FIELD NAME          | ROW NUMBER | SECTION NAME   |
      | Linked |  STATUS_RESOURCE_KEY | 1          | Current Alerts |
      | Linked |  STATUS_RESOURCE_KEY | 2          | Current Alerts |
      | Linked |  STATUS_RESOURCE_KEY | 3          | Current Alerts |

    Examples:
      | user  |
      | admin |

  @DNBPLATMIG-4622_2
    Scenario Outline: Validating if case is not duplicated
      When I log into NetReveal as "<user>"
      And I am on Main Menu
      And I open menu item: "Group Work->All Cases"
      And I search for stored Case ID on All Cases Page
      Then I see exactly: "1" rows in section name: "Matching Cases"

    Examples:
      | user  |
      | admin |