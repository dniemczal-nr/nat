#mvn clean verify -Dtags="@RT" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@RT
@NetReveal
@NetRevealSanity
@NoWLM
@P1
@ignore
Feature: NetReveal sanity tests - Batch Message Uploading To Server

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Services Manager->Send Test Message"
    And I type SWIFT message and click Send button
    And I am on Main Menu
    And I open menu item: "Group Work -> All Alerts"
    And I set search criteria then click Search button
      | Date         | Alert Source |
      | Current date | Real Time    |
    And I click element by id: "alert hyperlink ID"
    And In "Key Actions" section click on a "Assign button"
    And I type "admin lastname" in Name section and press Search button
    And I click element by id: "admin lastname hyperlink ID"
    And I click element by id: "Save button ID"
    And I click element by id: "Alert Details bar ID"
    And I click element by id: "Request Block button ID"
    Then I save Actions:
      | Review Completed      |
      | Confirm Block         |
      | Confirm Not To Report |
    And I confirm that Alert Status is Blocked - Not Reported
