#mvn clean verify -Dcucumber.filter.tags="@07_WlmReopenCaseFromCaseQaStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmCases
@WlmSanAndPep
@07_WlmReopenCaseFromCaseQaStatus

Feature: WLM - S&P - 007 - Case - Reopen case from Case Qa status

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | WLM                 |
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
    And I am logging out

  Scenario Outline: Checking if user with permissions can perform Reopen from Case Qa status action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Case QA" and type "WLM" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Re-Open" on Case Details Page
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME |
      | Additional Information Received From Other Source | REASON_CODE         |
      | Additional Information Received From Business     | REASON_CODE         |
      | Additional Alert                                  | REASON_CODE         |
      | Other                                             | REASON_CODE         |
    When I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Under Investigation" on Case Details Page

    Examples:
      | user  |
      | admin |