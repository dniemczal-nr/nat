#mvn clean verify -Dtags="@141" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.209 -Dapplication.port=9090 -DisCurrentIterationDelta=true -DcurrentIterationNumber=44

@Securities
@183
@Sanity

Feature: 183 Securities Sanity actions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 183 Verify that user with the <User Role> role can perform Securities Actions

    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Securities Watchlist Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value            |
      | Created Between (From) | 01/01/2023       |
      | Type/Sub-Type          | ISIN/Securities |
      | Active/Inactive        | Active           |
      | Status                 | <Status Before>  |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
    And I perform the "<Key action>" key action on the CSS Alert Details Screen
    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
    Then I assert that the alert status is "<Status After>" on the Securities Alert Details screen
    When I open the "Audit Log" tab on the Alert Details screen
    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
      | Action       | From Status     | To Status      |
      | <Key action> | <Status Before> | <Status After> |
    And I am on Main Menu
    And I log out


    @Sanity
    @Securities
    Examples:
      | User Role                  | Status Before | Key action      | Outcome                          | Status After    | Action Comment Section |
      | l3 securities investigator | L3 Pending    | Close           | Permissible – No Risk Identified | L3 Closed       | Securities save           |
      | l3 securities investigator | L3 Pending    | Block Performed | ISIN Blocked                     | L3 ISIN Blocked | Securities save           |

