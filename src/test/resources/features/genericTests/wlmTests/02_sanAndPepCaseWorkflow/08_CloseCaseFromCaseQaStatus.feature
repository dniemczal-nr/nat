#mvn clean verify -Dcucumber.filter.tags="@08_WlmCloseCaseFromCaseQaStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmCases
@WlmSanAndPep
@08_WlmCloseCaseFromCaseQaStatus

Feature: WLM - S&P - 008 - Case - Close case from Case Qa status

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                  |
      | Name              | Beast Case Name        |
      | Description       | Beast Case Description |
      | Type/Sub-Type     | WLM                    |
      | Organization Unit | Group                  |
    And I click key action type: "Close" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Closed" on Case Details Page
    When I am getting Case ID from main content on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I search for stored Case ID on All Cases Page
    Then I assert that QA review automated action have changed the Case status to Case QA on All Cases Page
    And I am logging out

  Scenario Outline: Checking if user with permissions can perform Close from Case Qa action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Case QA" and type "WLM" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Close" on Case Details Page
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | Investigation Complete | REASON_CODE         |
      | Other                  | REASON_CODE         |
    When I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Closed" on Case Details Page

    Examples:
      | user  |
      | admin |