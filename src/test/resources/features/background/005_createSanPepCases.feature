#mvn clean verify -Dcucumber.filter.tags="@createSanPepCases" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# Author: Bartosz Galazka (Poznan Office)

@Background
@CreateCases
@CreateSanPepCases

Feature: Workflow Actions that create San & PEP cases with relevant statuses

  Background:
    Given I open NetReveal Environment

  @SanPepCaseUnderInvestigation
  Scenario Outline: Create San & PEP Case with Under Investigation status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I hove over element with title: "Create New Case"
    And I click button with label: "Sanction &  PEP screening"
    And I enter unique value including: "Test" to text field: "CASE_NAME"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I click button with label: "Update Case Details"
    And I wait for end of the processing
    Then I assert that Case status is "Under Investigation" on Case Details Page

    Examples:
      | No |
      | 1  |
      | 2  |
      | 3  |
      | 4  |
      | 5  |
      | 6  |
      | 7  |
      | 8  |
      | 9  |
      | 10 |
      | 11 |
      | 12 |
      | 13 |
      | 14 |
      | 15 |
      | 16 |
      | 16 |
      | 17 |
      | 18 |
      | 19 |
      | 20 |
      | 21 |
      | 22 |
      | 23 |
      | 24 |
      | 25 |
      | 26 |
      | 27 |
      | 28 |
      | 29 |