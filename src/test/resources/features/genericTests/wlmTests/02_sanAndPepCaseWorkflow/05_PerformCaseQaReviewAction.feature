#mvn clean verify -Dcucumber.filter.tags="@05_WlmPerformCaseQaReviewAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmCases
@WlmSanAndPep
@05_WlmPerformCaseQaReviewAction

Feature: WLM - S&P - 005 - Case - Perform case Qa Review action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can perform Qa Review action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | Sanctions & PEP     |
      | Status        | Under Investigation |
      | Date From     | 01/05/2009          |
      | Risk          | High                |
    And I select the first not locked Case on All Cases Page
    Then I assert that Case status is "Under Investigation" on Case Details Page
    When I click key action type: "Close" on Case Details Page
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