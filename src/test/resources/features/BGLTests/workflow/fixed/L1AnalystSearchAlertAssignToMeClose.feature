#mvn clean verify -Dtags="@L1AnalystSearchAlertAssignToMeClose" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L1AnalystSearchAlertAssignToMeClose
@BGL
@BGLN
@workflow
@EBE000407-211
@todo

Feature: L1 Analyst, search --> assign to me -->close
  Alert requirements: CA Non Sensitive,
  customer has no ongoing case,
  no Fs incident customer,
  no employee of the bank customer,
  status new.

  Background:
    Given I open NetReveal Environment

  Scenario: L1 Analyst, search --> assign to me -->close
    When I find in database alert: ca non sensitive, status new, customer; no ongoing cases, with Fs no EoB
    And I log into NetReveal as "l1_analyst_commercial"
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Alerts L1" tab
    And I search for and select the alert on New Alerts L1
    #todo wkow, , map alert cat, business line, market, branch, fiscal flag
    Then I assert that the alert properties are correct:
      | Type/sub-type | CA - Non Sensitive |
      # | Alert Category | Norkom               |
      # | Business Line  | to fill              |
      # | Branch         | to fill              |
      # | Market         | to fill              |
      # | Fiscal flag    | No                   |
      | AssignedTo    | Tech L1 Analyst    |
    When I am on Alert Details Page and I assign the alert to myself
    Then I assert that the alert properties are correct:
      | Status      | Assigned                             |
      | Assigned To | Demo BGL group L1 Analyst Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                         |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible     |
      | New Alerts L1    | Not Visible |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Alerts" tab
    And I search for and select the alert on My Active Alerts
    And I click close button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | TBD              |
      | Comment | AutoTest - Close |
    Then I assert that the alert properties are correct:
      | Status      | Closed                               |
      | Assigned To | Demo BGL group L1 Analyst Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Close                                |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | Reason      | TBD                                  |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Analysis                             |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | Reason      | Other                                |
      | Comment     | AutoTest - update                    |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    And I am on Main Menu
    And I am logging out


