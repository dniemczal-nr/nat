#mvn clean verify -Dcucumber.filter.tags="@01_AmlCreateCaseDpa" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Dpa_cases
@Dpa_creation
@01_AmlCreateCaseDpa

Feature: AML - Permissions - 01 - Case - Create Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create case from menu item
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create case with following data and save:
      | field             | value                     |
      | Name              | Create Case Test          |
      | Description       | Test Create Case          |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | METRO                     |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation" on Case Details Page
    And I assert that Case Reason value is: "Further Investigation on Case"

    Examples:
      | user  |
      # Positive - Case linked to customer, date < 10 years
      | admin |
      # Positive - Case not linked, date > 10 years
      | admin |
      # Negative - Case not linked, date < 10 years
      | admin |
