#mvn clean verify -Dtags="@142-1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@142
@NetReveal
@SWIFT
@Transformers
@WLM

Feature: 142 Send MX Messages With Signature
  Background:
    Given I open NetReveal Environment

  @142-1
  @Positive
  @MQ
  @SWIFT
  @REFMTMT760#I#1
  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit current date on All Alerts screen
    Then I filter the search results by "3TEST-g-sanc-ind-alt" Message ID and I see corresponding alerts on the All Alerts screen
    And I will remember alerts count string on All Alerts screen
    Given I have a real time SWIFT message named "EBE000320-6427#" with IDs:
      | 1 |
    Then I am sending the real time SWIFT messages to MQ server
    And I am on Main Menu
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit current date on All Alerts screen
    Then I assert that remembered alerts count has changed on All Alerts screen
    And I am on Main Menu
    And I log out