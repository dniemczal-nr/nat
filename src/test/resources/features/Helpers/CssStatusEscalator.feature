#mvn clean verify -Dtags="@144" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dapplication.port=9090 -DisCurrentIterationDelta=true -DcurrentIterationNumber=44


@cssStatusEscalatorL1toL2
Feature: CSS alert escalator from L1 to L2

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 144 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 1 to level 2

    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I switch to CSS Watchlist Manager view on All Alerts page
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2023      |
#      | Data Source            | Customer        |
      | Alert Source           | Batch           |
      | Type/Sub-Type          | Sanctions & PEP |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
    And I perform the "<Key action>" key action on the CSS Alert Details Screen
    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
    When I open the "Audit Log" tab on the Alert Details screen
    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
      | Action       | From Status     | To Status      |
      | <Key action> | <Status Before> | <Status After> |
    And I am on Main Menu
    And I log out

    @cssStatusEscalatorL1toL2
    Examples:
      | User Role           | Status Before | Key action | Outcome        | Status After | Action Comment Section |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |
      | L1 CSS Investigator | L1 New        | Escalate   | Escalate to L2 | L2 Pending   | Comment save and stay  |

  @cssStatusEscalatorL2toL3

  Scenario Outline: 144 Verify that a CSS user with the <User Role> role can perform the Escalate action on level 2 to level 3

    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I switch to CSS Watchlist Manager view on All Alerts page
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2023      |
      | Data Source            | Customer        |
      | Alert Source           | Batch           |
      | Type/Sub-Type          | Sanctions & PEP |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
#    And I filter results by "Business Area" column with "B1" value
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
    And I perform the "<Key action>" key action on the CSS Alert Details Screen
    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
    When I open the "Audit Log" tab on the Alert Details screen
    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
      | Action       | From Status     | To Status      |
      | <Key action> | <Status Before> | <Status After> |
    And I am on Main Menu
    And I log out

    @cssStatusEscalatorL2toL3
    Examples:
      | User Role           | Status Before | Key action | Outcome        | Status After | Action Comment Section |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |
      | L2 CSS Investigator | L2 Pending    | Escalate   | Escalate to L3 | L3 Pending   | Comment save and stay  |