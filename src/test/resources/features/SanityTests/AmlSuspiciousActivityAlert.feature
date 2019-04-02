#mvn clean verify -Dtags="@Aml" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Aml
@NetReveal
@NetRevealSanity
@NoWLM
@P1
@ignore
Feature: NetReveal sanity tests - Aml Suspicious Activity Alert

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
    And In Matching Alerts Section in Status field type "New" and submit
    And In "Key Actions" section click on a "Assign button"
    And I type "admin lastname" in Name section and press Search button
    And I click element by id: "admin lastname hyperlink ID"
    Then I assert that  Alert is assigned to "admin lastname"
    And I confirm new statuses:
      | Button to click         | Status                   |
      | Close as Suspicious ID  | Closed Suspicious        |
      | Reopen                  | Triage                   |
      | Close as Non Suspicious | Closed as Non Suspicious|