#mvn clean verify -Dcucumber.filter.tags="@generateNewAlerts" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_Background
@Allianz_GenerateNewAlerts

Feature: QA Data - Generate Single Lookup Alerts in Transaction Filtering type

  Background:
    Given I open NetReveal Environment

  @Allianz_GenerateAMLAlerts
  Scenario Outline: Generate AML Alerts for QA environment
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value                 |
      | Type/Sub-Type     | AML - Insurance       |
      | Description       | By AutoTest framework |
      | Organization Unit | Europe                |
      | Score             | 55                    |
      | Due Date          | default               |
    Then I assert that Alert is created on Alert Details Page
    And I assert that Alert status is "Triage" on Alert Details Page

    Examples:
      | users |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |

  @Allianz_GenerateCddAlerts
  Scenario Outline: Generate AML Alerts for QA environment
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value                 |
      | Type/Sub-Type     | CDD - ODD             |
      | Description       | By AutoTest framework |
      | Organization Unit | Group                 |
      | Score             | 77                    |
      | Due Date          | default               |
    Then I assert that Alert is created on Alert Details Page
    And I assert that Alert status is "Under Investigation" on Alert Details Page

    Examples:
      | users |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |