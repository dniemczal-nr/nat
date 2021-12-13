#mvn clean verify -Dcucumber.filter.tags="@04_ReopenCaseFromCaseQaStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AmlSa
@AmlSaCases
@04_ReopenCaseFromCaseQaStatus

Feature: Permissions - 04 - Case - Reopen case from Case Qa status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can perform Reopen from Case Qa action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Case QA" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Re-Open" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Under Investigation" on Case Details Page
    
    Examples:
      | user  |
      | admin |
