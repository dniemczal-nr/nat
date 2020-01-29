#mvn clean verify -Dtags="@L1AnalystSearchAlertAssignToMeClose" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L1AnalystSearchAlertAssignToMeClose
@EBE000407-211
@EBE000407-367
@BGL
@WORKFLOWS


Feature: L1 Analyst, search alert, assign to me, close

  Background:
    Given I open NetReveal Environment

  Scenario: L1 Analyst Commercial, search alert, assign to me, close
    When I find in database alert:
      | Assigned to   | Tech L1 Analyst    |
      | Org Unit      | Commercial         |
      | Type/sub-type | CA - Non Sensitive |
      | Status        | New                |
    And I log into NetReveal as "l1_analyst_commercial"
    And At Home Page I switch to "New Alerts L1" tab
    And I search for and select the alert on New Alerts L1
    Then I assert that the alert properties are correct:
      | Assigned to   | Tech L1 Analyst    |
      | Org Unit      | Commercial         |
      | Type/sub-type | CA - Non Sensitive |
      | Status        | New                |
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
    And I am logging out
    And I log into NetReveal as "l1_analyst_commercial"
    And At Home Page I switch to "My Active Alerts" tab
    And I search for and select the alert on My Active Alerts
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Details Page and I click close button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Duplicate        |
      | Comment | AutoTest - Close |
    Then I assert that the alert properties are correct:
      | Status      | Closed                               |
      | Assigned To | Demo BGL group L1 Analyst Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Close                                |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | Reason      | Duplicate                            |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Analysis                             |
      | PerformedBy | Demo BGL group L1 Analyst Commercial |
      | Reason      | Other                                |
      | Comment     | AutoTest                   |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_commercial"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    And I am on Main Menu
    And I am logging out

  Scenario: L1 Analyst Merchant, search alert, assign to me, close
    When I find in database alert:
      | Assigned to   | Tech L1 Analyst    |
      | Org Unit      | Merchant         |
      | Type/sub-type | CA - Non Sensitive |
      | Status        | New                |
    And I log into NetReveal as "l1_analyst_Merchant"
    And At Home Page I switch to "New Alerts L1" tab
    And I search for and select the alert on New Alerts L1
    Then I assert that the alert properties are correct:
      | Assigned to   | Tech L1 Analyst    |
      | Org Unit      | Merchant         |
      | Type/sub-type | CA - Non Sensitive |
      | Status        | New                |
    When I am on Alert Details Page and I assign the alert to myself
    Then I assert that the alert properties are correct:
      | Status      | Assigned                             |
      | Assigned To | Demo BGL group L1 Analyst Merchant |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                         |
      | PerformedBy | Demo BGL group L1 Analyst Merchant |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible     |
      | New Alerts L1    | Not Visible |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_Merchant"
    And At Home Page I switch to "My Active Alerts" tab
    And I search for and select the alert on My Active Alerts
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Details Page and I click close button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Duplicate        |
      | Comment | AutoTest - Close |
    Then I assert that the alert properties are correct:
      | Status      | Closed                               |
      | Assigned To | Demo BGL group L1 Analyst Merchant |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Close                                |
      | PerformedBy | Demo BGL group L1 Analyst Merchant |
      | Reason      | Duplicate                            |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Analysis                             |
      | PerformedBy | Demo BGL group L1 Analyst Merchant |
      | Reason      | Other                                |
      | Comment     | AutoTest                   |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_Merchant"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    And I am on Main Menu
    And I am logging out

  Scenario: L1 Analyst Retail Banking, search alert, assign to me, close
    When I find in database alert:
      | Assigned to   | Tech L1 Analyst    |
      | Org Unit      | Retail Banking     |
      | Type/sub-type | CA - Non Sensitive |
      | Status        | New                |
    And I log into NetReveal as "l1_analyst_Retail_Banking"
    And At Home Page I switch to "New Alerts L1" tab
    And I search for and select the alert on New Alerts L1
    Then I assert that the alert properties are correct:
      | Assigned to   | Tech L1 Analyst    |
      | Org Unit      | Retail Banking         |
      | Type/sub-type | CA - Non Sensitive |
      | Status        | New                |
    When I am on Alert Details Page and I assign the alert to myself
    Then I assert that the alert properties are correct:
      | Status      | Assigned                             |
      | Assigned To | Demo BGL group L1 Analyst Retail Banking |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                         |
      | PerformedBy | Demo BGL group L1 Analyst Retail Banking |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible     |
      | New Alerts L1    | Not Visible |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_Retail_Banking"
    And At Home Page I switch to "My Active Alerts" tab
    And I search for and select the alert on My Active Alerts
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Details Page and I click close button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Duplicate        |
      | Comment | AutoTest - Close |
    Then I assert that the alert properties are correct:
      | Status      | Closed                               |
      | Assigned To | Demo BGL group L1 Analyst Retail Banking |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Close                                |
      | PerformedBy | Demo BGL group L1 Analyst Retail Banking |
      | Reason      | Duplicate                            |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Analysis                             |
      | PerformedBy | Demo BGL group L1 Analyst Retail Banking |
      | Reason      | Other                                |
      | Comment     | AutoTest                   |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_Retail_Banking"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    And I am on Main Menu
    And I am logging out

  Scenario: L1 Analyst Private Banking, search alert, assign to me, close
    When I find in database alert:
      | Assigned to   | Tech L1 Analyst    |
      | Org Unit      | Private Banking         |
      | Type/sub-type | CA - Non Sensitive |
      | Status        | New                |
    And I log into NetReveal as "l1_analyst_Private_Banking"
    And At Home Page I switch to "New Alerts L1" tab
    And I search for and select the alert on New Alerts L1
    Then I assert that the alert properties are correct:
      | Assigned to   | Tech L1 Analyst    |
      | Org Unit      | Private Banking         |
      | Type/sub-type | CA - Non Sensitive |
      | Status        | New                |
    When I am on Alert Details Page and I assign the alert to myself
    Then I assert that the alert properties are correct:
      | Status      | Assigned                             |
      | Assigned To | Demo BGL group L1 Analyst Private Banking |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                         |
      | PerformedBy | Demo BGL group L1 Analyst Private Banking |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Visible     |
      | New Alerts L1    | Not Visible |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_Private_Banking"
    And At Home Page I switch to "My Active Alerts" tab
    And I search for and select the alert on My Active Alerts
    And I am on Alert Details Page and I complete Analysis section
    And I am on Alert Details Page and I click close button from Key Actions
    And I provide reason and comment and click save button:
      | Reason  | Duplicate        |
      | Comment | AutoTest - Close |
    Then I assert that the alert properties are correct:
      | Status      | Closed                               |
      | Assigned To | Demo BGL group L1 Analyst Private Banking |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Close                                |
      | PerformedBy | Demo BGL group L1 Analyst Private Banking |
      | Reason      | Duplicate                            |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Analysis                             |
      | PerformedBy | Demo BGL group L1 Analyst Private Banking |
      | Reason      | Other                                |
      | Comment     | AutoTest                   |
    When I am on Main Menu
    And I am logging out
    And I log into NetReveal as "l1_analyst_Private_Banking"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts | Not Visible |
    And I am on Main Menu
    And I am logging out


































