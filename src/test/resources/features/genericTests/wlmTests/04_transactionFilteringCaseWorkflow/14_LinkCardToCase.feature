#mvn clean verify -Dcucumber.filter.tags="@14_LinkCardToCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmCases
@WlmTf
@14_LinkCardToCase
@TESTAUTOAI-635

Feature: WLM - TF - 014 - Case - Link Card to Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Link Card to Case from Entities->Cards tab on Case Details Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Date From     | 01/05/2009            |
      | Status        | Under Investigation   |
    And I select the first available case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Cards" Tab in Entities Tab on Case Details Page
    And I link Card To Case in Cards tab on Case Details Page
    Then I assert that Card is linked to Case in Cards Tab on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Card to Existing Case from Cards Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Cards"
    And I search all Cards on Cards Page
    And I get first available Card Number on Cards Page
    And I select first available Card checkbox on Cards Page
    And I link Card to existing Case on Cards Page (mass action)
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Cards" Tab in Entities Tab on Case Details Page
    Then I assert that Card is linked to Case in Cards Tab on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Card to Current Case from Cards Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Date From     | 01/05/2009            |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Under Investigation   |
    And I store first available Case Name on All Cases Page
    And I select the first available case on All Cases Page
    And I am on Main Menu
    And I open menu item: "Back Office->Cards"
    And I search all Cards on Cards Page
    And I get first available Card Number on Cards Page
    And I select first available Card checkbox on Cards Page
    And I link Card to current Case (mass action) on Cards Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Cards" Tab in Entities Tab on Case Details Page
    Then I assert that Card is linked to Case in Cards Tab on Case Details Page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Link Card to New Case from Cards Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Cards"
    And I search all Cards on Cards Page
    And I get first available Card Number on Cards Page
    And I select first available Card checkbox on Cards Page
    And I link Card to new Case on Cards Page (Mass Action)
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Cards" Tab in Entities Tab on Case Details Page
    Then I assert that Card is linked to Case in Cards Tab on Case Details Page

    Examples:
      | user  |
      | admin |