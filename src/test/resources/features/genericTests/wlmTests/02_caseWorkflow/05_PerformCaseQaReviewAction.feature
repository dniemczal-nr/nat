#mvn clean verify -Dcucumber.filter.tags="@05_WlmPerformCaseQaReviewAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmCases
@05_WlmPerformCaseQaReviewAction

Feature: WLM - Permissions - 05 - Case - Perform case Qa Review action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can perform Qa Review action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value              |
      | Name              | Beast Case QA Test |
      | Description       | Beast Case QA Test |
      | Type/Sub-Type     | WLM                |
      | Organization Unit | Group              |
    And I click key action type: "Close" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    And I wait, refresh and check status with name: "Case QA"
    Then I assert that Case status is "Case QA" on Case Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |