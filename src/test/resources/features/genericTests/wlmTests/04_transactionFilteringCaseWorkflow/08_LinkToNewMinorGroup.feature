#mvn clean verify -Dcucumber.filter.tags="@08_LinkToNewMinorGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmCases
@WlmTf
@08_LinkToNewMinorGroup
@TESTAUTOAI-629

Feature: WLM - TF - 008 - Case - Link Case to new Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Link Case to new Minor Group (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Under Investigation   |
      | Date From     | 01/05/2009            |
    And I select first available Case checkbox on all Cases Page
    And I store first available Case ID on All Cases Page
    And I link Case to new Minor Group (mass action) on all Cases Page
    And I search for stored Case ID on All Cases Page
    And I wait here for unlocking first case on All Cases Page
    And I select the first available case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Minor Group" Tab in Entities Tab on Case Details Page
    And I click on link with text: "Name"
    And I make sure that value is set to descending
    Then I assert that new Minor Group is linked to Case in Entities Tab on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Case to new Minor Group (single action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Under Investigation   |
      | Date From     | 01/05/2009            |
    And I select the first available case on All Cases Page
    And I click key action type: "Link to a New Minor Group" on Case Details Page
    And I link Case to new Minor Group (single action) on Case Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Minor Group" Tab in Entities Tab on Case Details Page
    And I click on link with text: "Name"
    And I make sure that value is set to descending
    Then I assert that new Minor Group is linked to Case in Entities Tab on Case Details Page

    Examples:
      | user  |
      | admin |