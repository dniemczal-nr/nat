#mvn clean verify -Dtags="@L2InvestigatorLinkAlertToCurrentCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorLinkAlertToCurrentCase
@EBE000407-179
@BGL
@WORKFLOWS
@todo
  #todo: lw0: sprawdzić czy działa / poprawić

Feature: L2 Investigator - Link Alert To Current Case
  Description: L2 Investigator Creates alert manually and links it to current case

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "Demo L2 Investigator Commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "CUST*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                   |
      | Description   | AutoTest                |
      | Type/Sub-Type | UAR - External Triggers |
      | Score         | 8888                    |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                    |
      | Name          | Test                     |
      | Description   | AutoTest - Existing Case |
      | Type/Sub-Type | UAR - External Triggers  |
      | Category      | Externe                  |
    Then The case is created and I am on alert details page
    And I click on case name link and go to case details page
    When I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "%"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                   |
      | Description   | AutoTest                |
      | Type/Sub-Type | UAR - External Triggers |
      | Score         | 8888                    |
    And I click save button to create new alert
    Then The alert is created and I am on details page

  Scenario: L2 Investigator - Link Alert To Current Case (1)
    When I am on Alert Details Page and I click Link To Current Case Action button
    Then I am on Alert Details Page and I see success label
    And I assert that the alert properties are correct:
      | Status | Linked |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link To Current Case                      |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Linked                                    |
    When I am on Alert Details Page and I go to attached case
    Then I am on Case Details page and I see the alert on list on Current Alerts tab
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Link To Current Case                      |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Under Investigation                       |
    And I am on Main Menu
    And I open menu item: "Home Page"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Alerts L2 | Not Visible |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator - Link Alert To Current Case (2)
    When I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    When I am on Alert Details Page and I click Link To Current Case Action button
    Then I am on Alert Details Page and I see success label
    And I assert that the alert properties are correct:
      | Status | Linked |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link To Current Case                      |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Linked                                    |
    And I am on Main Menu
    And I open menu item: "Home Page"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Alerts L2 | Not Visible |
    And I am on Main Menu
    And I am logging out