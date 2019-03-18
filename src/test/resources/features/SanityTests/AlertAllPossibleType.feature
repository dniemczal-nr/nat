#mvn clean verify -Dtags="@NetRevealSanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Alerts
@NetReveal
@NetRevealSanity
@NetRevealNoWLMRT
@P1
Feature: NetReveal sanity tests - selected type of alerts visible for user

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"

  Scenario Outline: A test for NetReveal at least two alerts of selected type visible for user
    When I am providing and submitting a search criteria on All Alerts:
      | field         | value            |
      | Type/Sub-Type | <Type/Sub-Type>  |
      | Alert Source  | <Alert Source>   |
    Then I see at least: "2" rows in All Alerts section

    Examples:
      | Type/Sub-Type          | Alert Source |
      | AML                    |              |
      | CDD                    |              |
      | Filtering Transactions | Real Time    |
      | Filtering Transactions | Batch        |
      | Sanctions & PEP        | Batch        |