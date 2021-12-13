#mvn clean verify -Dcucumber.filter.tags="@03_PerformCaseQaReviewAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AmlSa
@AmlSaCases
@03_PerformCaseQaReviewAction

Feature: Permissions - 03 - Case - Perform case Qa Review action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can perform Qa Review action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Close" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    And I do something to make it Qa Review status
    Then I assert that Case status is "Case QA" on Case Details Page
    
    Examples:
      | user  |
      | admin |
