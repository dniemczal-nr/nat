#mvn clean verify -Dtags="@100" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@100
@NetReveal

Feature: 100 Integration Testing

  @ignore
  @100-1
  @EBE000320-1620
  Scenario: 100-1 Verify that alerts from International Units are available only in 'L3' statuses
    Then I assert that alerts from following Units are available only in 'L3' statuses
      | London   |
      | Shanghai |

  @ignore
  @100-2
  @EBE000320-1620
  Scenario Outline: 100-2 Verify that new alerts from International Units are always set to status L3 Pending
    When I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I change Data Source to "SWIFT_MX" on Ad hoc Lookup screen
    And I provide following values to Datasource fields section on Ad hoc Lookup screen
      | organisation | <Organization Unit> |
      | <DS Field>   | <DS Value>          |
    And I process values with storing alerts on Ad hoc Lookup screen
    Then I assert that I do not see any error or warning message
    And I assert that at least one alert was created on Ad hoc Lookup screen
    When I store ID of the "1" st/nd/rd/th created alert on Ad hoc Lookup screen
    Then I assert that alert with already stored ID is in status "L3 Pending" in the database
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value               |
      | Created Between (From) | 01/01/2018          |
      | Data Source            | SWIFT_MX            |
      | Active/Inactive        | Active              |
      | Organization Unit      | <Organization Unit> |
    And I filter the search results by stored alert ID on All Alerts screen
    And I open alert in the "1" row on by clicking on its ID on All Alerts screen
    Then I assert that match outcomes are empty on WLM SEPA Alert Details screen
    And I assert that audit log contains entry with following data on WLM SEPA Alert Details Screen
      | Comment                              | Performed By   | From Status | To Status  | Reason   |
      | 'Automatic escalation to L3 Pending' | admin lastname | L1 New      | L3 Pending | Escalate |
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                            | Organization Unit    | DS Field         | DS Value          |
      | L3 Investigator Nordea Bank London   | Nordea Bank London   | debtor_name      | Robert Mugabe     |
      | L3 Trainee Nordea Bank London        | Nordea Bank London   | creditor_account | US991111200000001 |
      | L3 Investigator Nordea Bank Shanghai | Nordea Bank Shanghai | debtor_name      | Robert Mugabe     |
      | L3 Trainee Nordea Bank Shanghai      | Nordea Bank Shanghai | creditor_account | US991111200000001 |