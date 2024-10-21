#mvn clean verify -Dcucumber.filter.tags="@15_WlmTFLinkToCurrentCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@WlmSa
#@OOTB_WLM
#@WlmSaAlerts
#@WlmTf
#@WlmTfAlerts
@15_WlmTFLinkToCurrentCase

Feature: WLM - TF - 015 - Alert - Link Alert to Current Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can link Unlinked alert to current case (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Under Investigation   |
      | Date From     | 01/05/2009            |
    And I select the first not locked Case on All Cases Page
    And I get Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Inactive              |
      | Status          | Unlinked              |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Link to Current Case" on Alert Details Page
    And I enter and remember comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "Under Investigation"

    Examples:
      | user  |
      | admin |

  Scenario Outline: Check if specified user can link Blocked alert to current case (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Under Investigation   |
      | Date From     | 01/05/2009            |
    And I select the first not locked Case on All Cases Page
    And I get Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Inactive              |
      | Status          | Blocked               |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Link to Current Case" on Alert Details Page
    And I enter and remember comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "Under Investigation"

    Examples:
      | user  |
      | admin |

  Scenario Outline: Check if specified user can link Released alert to current case (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Under Investigation   |
      | Date From     | 01/05/2009            |
    And I select the first not locked Case on All Cases Page
    And I get Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Inactive              |
      | Status          | Released              |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Link to Current Case" on Alert Details Page
    And I enter and remember comment on Action Comment Section on Alert Details Page
    Then I assert that Alert status is "Under Investigation"

    Examples:
      | user  |
      | admin |

  Scenario Outline: Check if specified user can link Blocked alert to current case (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Under Investigation   |
      | Date From     | 01/05/2009            |
    And I select the first not locked Case on All Cases Page
    And I get Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Inactive              |
      | Status          | Blocked               |
    And I select first not locked Alert checkbox on All Alerts Page
    And I select Link to Current Case mass action icon on All Alerts Page
    And I enter and remember comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "Under Investigation"

    Examples:
      | user  |
      | admin |