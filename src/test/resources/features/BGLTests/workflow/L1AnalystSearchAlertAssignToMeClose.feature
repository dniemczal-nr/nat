#mvn clean verify -Dtags="@L1AnalystSearchAlertAssignToMeClose" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L1AnalystSearchAlertAssignToMeClose
@EBE000407-211
@BGL
@WORKFLOWS
@todo
  #todo: wkow - sprawdzić i poprawić

Feature: L1 Analyst, search --> assign to me --> close

  Background:
    Given I open NetReveal Environment
    When I find in database alert:
      | Org Unit                      | Commercial         |
      | Employee of bank              | No                 |
      | Type/sub-type                 | CA - Non Sensitive |
      | Fs flag                       | No                 |
      | customer has any ongoing case | No                 |
      | Status                        | New                |
    And I log into NetReveal as "l1_analyst_commercial"

  Scenario: L1 Analyst, search --> check alert properties
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Alerts L1" tab
    And I search for and select the alert on New Alerts L1
    #todo wkow, , map alert cat, business line, market, branch, fiscal flag --> after fix by Marteen
    Then I assert that the alert properties are correct:
      | Type/sub-type | CA - Non Sensitive |
      # | Business Line  | to fill              |
      # | Branch         | to fill              |
      # | Market         | to fill              |
      | Assigned To   | Tech L1 Analyst    |
      | Fiscal flag   | Empty              |
    Then I assert on database that alert category equals "Norkom"
    And I am on Main Menu
    And I am logging out

  Scenario: L1 Analyst, search --> assign to me -->close
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Alerts L1" tab
    And I search for and select the alert on New Alerts L1
    When I am on Alert Details Page and I assign the alert to myself
    Then I assert that the alert properties are correct:
      | Status      | Assigned                             |
      | Assigned To | Demo BGL group L1 Analyst Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                         |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible     |
      | New Alerts L1    | Not Visible |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Alerts" tab
    And I search for and select the alert on My Active Alerts
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Details Page and I click close button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Other            |
      | Comment | AutoTest - Close |
    Then I assert that the alert properties are correct:
      | Status      | Closed                               |
      | Assigned To | Demo BGL group L1 Analyst Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Close                                |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | Reason      | Other                                |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Analysis                             |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | Reason      | Other                                |
      | Comment     | AutoTest                             |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l1_analyst_commercial"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    And I am on Main Menu
    And I am logging out


