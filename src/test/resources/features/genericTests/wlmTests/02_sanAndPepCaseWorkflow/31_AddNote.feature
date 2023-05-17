#mvn clean verify -Dcucumber.filter.tags="@31_AddNote" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmCases
@WlmSanAndPep
@31_AddNote
@TESTAUTOAI-708

Feature: WLM - S&P - 031 - Case - Add Note to The Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Case - Add Note to The Case on Case Details Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new WLM case with following data and save
      | field             | value             |
      | Name              | Create Case Test  |
      | Description       | Beast Create Case |
      | Type/Sub-Type     | Sanctions & PEP   |
      | Organization Unit | Group             |
    Then I see successfully created Case on case Details Page
    When I add a note on Case Details Page
    Then I assert that correct note is present on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Case - Add Note to The Case on Case Details Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | Sanctions & PEP     |
      | Status        | Under Investigation |
      | Date From     | 01/05/2009          |
    And I store first available Case ID on All Cases Page
    And I select first available Case checkbox on all Cases Page
    And I add a note on All Cases Page (mass action)
    And I search for stored Case ID on All Cases Page
    And I select the first available case on All Cases Page
    Then I assert that correct note is present on Case Details Page

    Examples:
      | user  |
      | admin |