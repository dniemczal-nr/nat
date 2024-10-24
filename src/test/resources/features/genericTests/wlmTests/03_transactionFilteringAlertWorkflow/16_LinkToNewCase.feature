#mvn clean verify -Dcucumber.filter.tags="@16_WlmTFLinkToNewCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@WlmSa
#@OOTB_WLM
#@WlmSaAlerts
#@WlmTf
#@WlmTfAlerts
@16_WlmTFLinkToNewCase

Feature: WLM - TF - 016 - Alert - Link Alert to New Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can link Unlinked alert to current case (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Inactive              |
      | Status          | Unlinked              |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Link to New Case" on Alert Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    And I create a new WLM case and fill the Case Details Pages with following data and save:
      | field       | value              |
      | Name        | NewCaseName        |
      | Description | NewCaseDescription |
    And I select the first available alert on Case Details Page
    Then I assert that Alert status is "Linked"

    Examples:
      | user  |
      | admin |

  Scenario Outline: Check if specified user can link Blocked alert to current case (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Inactive              |
      | Status          | Blocked               |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Link to New Case" on Alert Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    And I create a new WLM case and fill the Case Details Pages with following data and save:
      | field       | value              |
      | Name        | NewCaseName        |
      | Description | NewCaseDescription |
    And I reset result view on Case Details Page
    And I select the first available alert on Case Details Page
    Then I assert that Alert status is "Linked"

    Examples:
      | user  |
      | admin |

  Scenario Outline: Check if specified user can link Released alert to current case (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Inactive              |
      | Status          | Released              |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Link to New Case" on Alert Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    And I create a new WLM case and fill the Case Details Pages with following data and save:
      | field       | value              |
      | Name        | NewCaseName        |
      | Description | NewCaseDescription |
    And I select the first available alert on Case Details Page
    Then I assert that Alert status is "Linked"

    Examples:
      | user  |
      | admin |