#mvn clean verify -Dtags="@RT" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@RT
@NetReveal
@NetRevealSanity
@NoWLM
@P1

Feature: NetReveal sanity tests - Batch Message Uploading To Server

  Background:
    Given Transactions are loaded
    And I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value            |
      | Type/Sub-Type | Filtering Transactions  |
    |   Alert Source            |  Real Time                       |
    And I click on link in row: "1" in field "Status" in Matching Alerts Section
    And I assign new Key Action
    And I am providing and submitting a search criteria on Matching users
      | field         | value            |
      | Name          | admin lastname   |
    Then I assert that alert is assigned to "admin lastname"
    When In Key Actions Section I submit a Request review
    Then I assert that Alert has now Review Requested status
    When I click element by id: "Review Completed button ID"
    And I click element by id: "Confirm Release button ID"
    And I click element by id: "Save button ID"
    Then I assert that Status is updated to Released
