#mvn clean verify -Dtags="@1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@1
@NetReveal
@P1
@CrossVerticals
@Alerts

Feature: Find alerts of all possible types on All Alerts screen

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"

  @1-1
  Scenario Outline: A test for NetReveal at least two alerts of selected type visible for user
    When I am providing and submitting a search criteria on All Alerts:
      | field                  | value           |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Alert Source           | <Alert Source>  |
      | Created Between (From) |                 |
      | Active/Inactive        |                 |
      | Status                 |                 |
    Then I see at least: "2" rows in All Alerts section

    Examples:
      | Type/Sub-Type          | Alert Source |
      | AML                    |              |
#      | CDD                    |              |
#      | Filtering Transactions | Real Time    |
      | Filtering Transactions | Batch        |
      | Sanctions & PEP        | Batch        |