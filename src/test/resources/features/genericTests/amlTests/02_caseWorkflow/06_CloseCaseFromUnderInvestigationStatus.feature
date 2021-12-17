#mvn clean verify -Dcucumber.filter.tags="@06_CloseCaseFromUnderInvestigationStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AmlSa
@AmlSaCases
@06_CloseCaseFromUnderInvestigationStatus

Feature: Permissions - 06 - Case - Close case from Under Investigation status

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create case with following data and save:
      | field             | value                     |
      | Name              | Beast Case Name           |
      | Description       | Beast Case Description    |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Group                     |
    And I am on Main Menu
    Then I am logging out

  Scenario Outline: Checking if user with permissions can perform close case from Under Investigation status action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Close" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Closed" on Case Details Page
    
    Examples:
      | user  |
      | admin |
