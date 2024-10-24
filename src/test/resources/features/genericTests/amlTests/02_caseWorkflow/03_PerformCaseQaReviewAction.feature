#mvn clean verify -Dcucumber.filter.tags="@03_AmlPerformCaseQaReviewAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AmlSa
#@OOTB_AML
@AmlSaCases
@03_AmlPerformCaseQaReviewAction

Feature: AML - Permissions - 03 - Case - Perform case Qa Review action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can perform Qa Review action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create case with following data and save:
      | field             | value                     |
      | Name              | Test Case QA Test         |
      | Description       | Test Case QA Test         |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Group                     |
    And I click key action type: "Close" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Closed" on Case Details Page
    When I am getting Case ID from main content on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I search for stored Case ID on All Cases Page
    Then I assert that QA review automated action have changed the Case status to Case QA on All Cases Page

    Examples:
      | user  |
      | admin |
