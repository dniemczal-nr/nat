#mvn clean verify -Dtags="@1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@1
@AML
@WLM
@CDD
@Alerts

Feature: 1 Search for alerts of all possible types

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu

  @1-1
  @NetReveal
  @P1
  Scenario Outline: 1-1 Search for alert of type: <Type/Sub-Type>, <Alert Source> on All Alerts screen
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Alert Source           | <Alert Source>  |
      | Created Between (From) | 01/01/2018      |
    Then I see at least one alert in Matching Alerts section
    And I am on Main Menu
    And I log out

    Examples:
      | Type/Sub-Type          | Alert Source |
      | AML                    |              |
      | CDD                    |              |
      | Filtering Transactions | Real Time    |
      | Filtering Transactions | Batch        |
      | Sanctions & PEP        | Batch        |