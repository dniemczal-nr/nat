#mvn clean verify -Dtags="@1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@1

Feature: 1 Search for alerts of all possible types

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu

  @1-1
    @Sanity1-1
    @AML
    @CSS
    @WLM
    @Securities
    @Alerts
    @Positive
  Scenario Outline: 1-1 Search for alert of type: <Type/Sub-Type>, <Alert Source> on All Alerts screen
    When I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Alert Source           | <Alert Source>  |
      | Created Between (From) | 01/01/2018      |
    Then I assert that I see at least one alert in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | Type/Sub-Type             | Alert Source  |
      | AML                       | MANUAL        |
      | AML                       | SM            |
      | AML - Suspicious Activity | MANUAL        |
      | AML - Suspicious Activity | SM            |
      | Filtering Transactions    | Batch         |
      | Filtering Transactions    | Real Time     |
      | Filtering Transactions    | Single Lookup |
      | WLM                       | Batch         |
      | WLM                       | Real Time     |
      | WLM                       | Single Lookup |
      | Sanctions & PEP           | Batch         |
      | Sanctions & PEP           | Real Time     |
      | Sanctions & PEP           | Single Lookup |
      | ISIN/Securities           | Batch         |
      | ISIN/Securities           | Single Lookup |

  @1-2
    @Sanity1-2
    @AML
    @CSS
    @WLM
    @Securities
    @Alerts
    @Positive
  Scenario Outline: 1-1 Search for alert of type: <Type/Sub-Type>, <Alert Source> on All Alerts screen
    When I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Securities Watchlist Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Alert Source           | <Alert Source>  |
      | Created Between (From) | 01/01/2018      |
    Then I assert that I see at least one alert in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | Type/Sub-Type   | Alert Source  |
      | ISIN/Securities | Batch         |
      | ISIN/Securities | Single Lookup |

  @1-3
    @Sanity1-3
    @WLM
    @Alerts
    @Positive
  Scenario Outline: 1-1 Search for alert of type: <Type/Sub-Type>, <Alert Source> on All Alerts screen
    When I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Data Source            | <Data Source>   |
      | Alert Source           | Batch           |
      | Created Between (From) | 01/01/2023      |
      | Active/Inactive        | Inactive        |
      | Status                 | Auto Cancelled  |
    Then I assert that I see at least one alert in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | Type/Sub-Type | Data Source   |
      | WLM           | CreditCardP2P |
