#mvn clean verify -Dtags="@Batch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Batch
@NetReveal
@NetRevealSanity
@NoWLM
@P1
@ignore
Feature: NetReveal sanity tests - Filtering Transactions Batch Alert

  Background:
    Given Transactions are loaded via Batch
    And I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
      | Alert Source  | Batch                  |
    And I click on link in row: "1" in field "Status" in Matching Alerts Section
    And In "Key Actions" section click on a "Assign button"
    And I type "admin lastname" in Name section and press Search button
    And I click element by id: "admin lastname hyperlink ID"
    And I click element by id: "Save button ID"
    Then I assert that  Alert is assigned to "admin lastname"
    When I click element by id: "Match button ID"
    And I click element by id: "Confirm button ID"
    And I click element by id: "Save button ID"
    Then I assert that alert status is changed to "Confirmed"