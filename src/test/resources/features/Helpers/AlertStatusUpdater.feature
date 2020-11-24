#mvn clean verify -Dtags="@AlertStatusUpdater" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23 -Dheadless=true

# Alert Status Changer allows you to generate alerts for testing purposes
# It bases on SVN messages, so it is important to use Message ID

@AlertStatusChanger
Feature: Alert Status Changer

  Background:
    Given I open NetReveal Environment

#mvn clean verify -Dtags="@L1NewToL3Pending" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23 -Dheadless=true
  @L1NewToL3Pending
  Scenario Outline: Update alert workflow status: 'L1 New' -> 'L3 Pending'
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                  |
      | Alert Source    | Real Time              |
      | Type/Sub-Type   | Filtering Transactions |
      | Active/Inactive | Active                 |
      | Status          | <Status before>        |
      | Message ID      | <Msg Id>               |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "Escalate to L2" for all matches
    And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L2 Pending" on the WLM SEPA RT Alert Details screen
    And I provide outcome "Escalate to L3" for all matches
    And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Pending" on the WLM SEPA RT Alert Details screen
    When I am on Main Menu
    And I log out

    Examples:
      | User Role                       | Status before | Msg Id                   |
      | tss sepa all level investigator | L1 New        | 3014_3015_loc_matches_dk |
      | tss sepa all level investigator | L1 New        | 3014_no_loc_matches_dk   |
      | tss sepa all level investigator | L1 New        | 3014_fraud_matches_dk    |

#mvn clean verify -Dtags="@L3PendingToL3ReviewRequested" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23 -Dheadless=true
  @L3PendingToL3ReviewRequested
  Scenario Outline: Update alert workflow status: 'LX ...' -> 'LX Review Requested'
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value                  |
      | Alert Source    | Real Time              |
      | Type/Sub-Type   | Filtering Transactions |
      | Active/Inactive | Active                 |
      | Status          | <Status before>        |
      | Message ID      | <Msg Id>               |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "Review Requested" on the WLM SEPA RT Alert Details screen
    When I am on Main Menu
    And I log out

    Examples:
      | User Role                       | Status before | Msg Id                   | Outcome |
      | tss sepa all level investigator | L3 Pending    | 3014_3015_loc_matches_dk | Cancel  |
      | tss sepa all level investigator | L3 Pending    | 3014_no_loc_matches_dk   | Cancel  |
      | tss sepa all level investigator | L3 Pending    | 3014_fraud_matches_dk    | Cancel  |