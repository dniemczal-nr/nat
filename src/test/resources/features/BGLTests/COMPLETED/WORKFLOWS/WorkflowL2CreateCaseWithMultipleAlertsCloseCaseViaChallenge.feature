#mvn clean verify -Dtags="@L2InvestigatorCreateCaseWithMultipleAlertsCloseCaseViaChallenge" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorCreateCaseWithMultipleAlertsCloseCaseViaChallenge
@BGL
@WORKFLOWS
@TESTBUGS


Feature: Workflow: Create case with multiple alerts and close via challenge
  Description:
  L2 Investigator link automated alert X to new case
  L2 Investigator create manual alert Y
  L2 Investigator link manual alert Y to existing case X
  L2 Investigator suspicious fact analysis
  L2 Investigator SAR Sign-off
  L3 Investigator decline case
  L3 Senior Investigator close case
  L3 Senior Investigator reopen case to challenge


  Background:
    Given I open NetReveal Environment
    And  I find in database alert:
      | Assigned to   | Tech L2 Investigator |
      | Org Unit      | Commercial           |
      | Type/sub-type | CA - Sensitive       |
      | Status        | Escalated            |
      | Fs Flag       | Yes                  |

  Scenario: L2 Investigator, check alert X properties and homepage sections display
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    Then I assert that the alert properties are correct:
      | Assigned to   | Tech L2 Investigator |
      | Type/sub-type | CA - Sensitive       |
      | Status        | Escalated            |
      | Fs Flag       | Yes                  |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts                  | Not Visible |
      | New Escalated Automated Alerts L2 | Visible     |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator, check alert Y properties, audit log and homepage sections display
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                       |
      | Description   | AutoTest - L2, Create a manual alert Y (L2) |
      | Type/Sub-Type | UAR - Other Department                      |
      | Score         | 8888                                        |
    And I click save button to create new alert
    Then The alert Y is created and I am on details page
    Then I assert that the alert properties are correct:
      | Assigned to   | Tech L2 Investigator                        |
      | Type/sub-type | UAR - Other Department                      |
      | Status        | Escalated                                   |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create L2 Alert                           |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | AssignedTo  | Tech L2 Investigator                      |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert Y is correctly displayed on Home Page Sections:
      | My Active Alerts        | Not Visible |
      | New Escalated Alerts L2 | Visible     |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator, link alert X to new case - assert domain options
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    When I click Link Alert to New Case button from Key Actions
    Then I am on create case page and I assert that domain dropdown contains only options:
      | CA - Non Sensitive      |
      | CA - Sensitive          |
      | UAR - Other Department  |
      | UAR - External Triggers |
      | UAR - Escalated BH      |
      | UAR - Spontaneous       |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator, link alert X to new case
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                            |
      | Name          | Test                             |
      | Description   | Link Automated Alert to New Case |
      | Type/Sub-Type | CA - Sensitive                   |
      | Category      | CAF                              |
    Then The case is created and I am on alert details page
    And I assert that the alert properties are correct:
      | Status        | Linked                                    |
      | Assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/sub-type | CA - Sensitive                            |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link to New Case                          |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Linked                                    |
      | Reason      | Linked to New Case (auto)                 |
    When I am on Alert Details Page and I go to attached case
    Then I assert that case properties are correct:
      | Status      | Under Investigation                       |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Automated Alerts L2 | Not Visible |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Visible |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator, link alert Y to existing case
     When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                            |
      | Name          | Test                             |
      | Description   | Link Automated Alert to New Case |
      | Type/Sub-Type | CA - Sensitive                   |
      | Category      | CAF                              |
    Then The case is created and I am on alert details page
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                       |
      | Description   | AutoTest - L2, Create a manual alert Y (L2) |
      | Type/Sub-Type | UAR - Other Department                      |
      | Score         | 8888                                        |
    And I click save button to create new alert
    Then The alert Y is created and I am on details page
    And I click Link Alert to Existing Case button from Key Actions
    And I am on Search Case Page and search and select matching case using caseName
    And I provide reason and comment and click save button:
      | Reason  | Linked to Existing Case (auto) |
      | Comment | AutoTest                       |
    Then I assert that the alert properties are correct:
      | status        | Linked                                    |
      | assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/Sub-Type | UAR - Other Department                    |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link to Existing Case                     |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Linked                                    |
      | Reason      | Linked to Existing Case (auto)            |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    When I am on Alert Details Page and I go to attached case
    Then I am on Case Details page and I see "alertY" on list on Current Alerts tab
    And I assert that case properties are correct:
      | Status      | Under Investigation                       |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Link to Existing Case                     |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Under Investigation                       |
      | Reason      | Linked to Existing Case (auto)            |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert Y is correctly displayed on Home Page Sections:
      | New Escalated Alerts L2 | Not Visible |
    When I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator, suspicious fact analysis
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                            |
      | Name          | Test                             |
      | Description   | Link Automated Alert to New Case |
      | Type/Sub-Type | CA - Sensitive                   |
      | Category      | CAF                              |
    Then The case is created and I am on alert details page
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                       |
      | Description   | AutoTest - L2, Create a manual alert Y (L2) |
      | Type/Sub-Type | UAR - Other Department                      |
      | Score         | 8888                                        |
    And I click save button to create new alert
    Then The alert Y is created and I am on details page
    And I click Link Alert to Existing Case button from Key Actions
    And I am on Search Case Page and search and select matching case using caseName
    And I provide reason and comment and click save button:
      | Reason  | Linked to Existing Case (auto) |
      | Comment | AutoTest                       |
    And I am on Alert Details Page and I go to attached case
    And I am on case details page and I complete "Investigation" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Narrative        |
      | Comment | Investigation test narrative |
    When I am on case details page and I complete "SAR" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative |
      | Comment | SAR test narrative   |
    And I am on case details page and select "Analyse" button
    And I search for and select "Demo BGL role EIM Case Inves*" user on case reassign user search page
    Then I assert that there are following options available on Reason Dropdown:
      | Suspicious |
    And I provide reason and comment and click save button:
      | Reason  | Suspicious                     |
      | Comment | Suspicious Facts Analysis Test |
    Then I assert that New Case properties are correct:
      | Assigned To   | Demo BGL role EIM Case Investigator BGL |
      | Status        | Suspicious Facts Analysis               |
      | Type/Sub-Type | CA - Sensitive                          |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status      | Linked                                  |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Assigned to | Demo BGL role EIM Case Investigator BGL |
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Analyse                        |
      | Comment | Suspicious Facts Analysis Test |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator Y, SAR Sign Off
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                            |
      | Name          | Test                             |
      | Description   | Link Automated Alert to New Case |
      | Type/Sub-Type | CA - Sensitive                   |
      | Category      | CAF                              |
    Then The case is created and I am on alert details page
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                       |
      | Description   | AutoTest - L2, Create a manual alert Y (L2) |
      | Type/Sub-Type | UAR - Other Department                      |
      | Score         | 8888                                        |
    And I click save button to create new alert
    Then The alert Y is created and I am on details page
    And I click Link Alert to Existing Case button from Key Actions
    And I am on Search Case Page and search and select matching case using caseName
    And I provide reason and comment and click save button:
      | Reason  | Linked to Existing Case (auto) |
      | Comment | AutoTest                       |
    And I am on Alert Details Page and I go to attached case
    And I am on case details page and I complete "Investigation" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Narrative        |
      | Comment | Investigation test narrative |
    When I am on case details page and I complete "SAR" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative |
      | Comment | SAR test narrative   |
    And I am on case details page and select "Analyse" button
    And I search for and select "Demo BGL role EIM Case Invest*" user on case reassign user search page
    Then I assert that there are following options available on Reason Dropdown:
      | Suspicious |
    When I provide reason and comment and click save button:
      | Reason  | Suspicious                     |
      | Comment | Suspicious Facts Analysis Test |
    Then I am on Case Details page and I see success label
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo.eimcaseinvestigatorbgl"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    And I am on case details page and select "SAR Sign Off" button
    Then I assert that case properties are correct:
      | Assigned To   | Tech L3 Investigator |
      | Status        | SAR Review           |
      | Type/Sub-Type | CA - Sensitive       |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status        | Linked               |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Assigned to   | Tech L3 Investigator |
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Narrative               |
      | Comment | Investigation test narrative update |
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative      |
      | Comment | SAR test narrative update |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo.eimcaseinvestigatorbgl"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Not Visible |
      | SAR Review Cases | Visible     |
    And I am on Main Menu
    And I am logging out

  Scenario: L3 Investigator, assign to me and decline
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                            |
      | Name          | Test                             |
      | Description   | Link Automated Alert to New Case |
      | Type/Sub-Type | CA - Sensitive                   |
      | Category      | CAF                              |
    Then The case is created and I am on alert details page
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                       |
      | Description   | AutoTest - L2, Create a manual alert Y (L2) |
      | Type/Sub-Type | UAR - Other Department                      |
      | Score         | 8888                                        |
    And I click save button to create new alert
    Then The alert Y is created and I am on details page
    And I click Link Alert to Existing Case button from Key Actions
    And I am on Search Case Page and search and select matching case using caseName
    And I provide reason and comment and click save button:
      | Reason  | Linked to Existing Case (auto) |
      | Comment | AutoTest                       |
    And I am on Alert Details Page and I go to attached case
    And I am on case details page and I complete "Investigation" section
    When I am on case details page and I complete "SAR" section
    And I am on case details page and select "Analyse" button
    And I search for and select "Demo BGL role EIM Case Invest*" user on case reassign user search page
    When I provide reason and comment and click save button:
      | Reason  | Suspicious                     |
      | Comment | Suspicious Facts Analysis Test |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo.eimcaseinvestigatorbgl"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    And I am on case details page and select "SAR Sign Off" button
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l3_investigator_commercial"
    And At Home Page I switch to "SAR Review Cases" tab
    And I search for and select the case on SAR Review Cases tab
    And I am on Case Details Page and I click Assign to me action button
    Then I assert that case properties are correct:
      | Assigned To   | Demo BGL group L3 Investigator Commercial |
      | Status        | SAR Review                                |
      | Type/Sub-Type | CA - Sensitive                            |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status      | Linked                                    |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Assigned to | Demo BGL group L3 Investigator Commercial |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l3_investigator_commercial"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Visible |
      | SAR Review Cases | Visible |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l3_investigator_commercial"
    And At Home Page I switch to "SAR Review Cases" tab
    And I search for and select the case on SAR Review Cases tab
    Then I am on case details page and I assert that content of "Investigation" section is visible
    And I am on case details page and I assert that content of "SAR" section is visible
    When I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    And I am on case details page and select "Decline" button
    And I search for and select "*L3 Senior Investigator Commer*" user on case reassign user search page
    Then I assert that case properties are correct:
      | Assigned To   | Demo BGL group L3 Senior Investigator Commercial |
      | Status        | Challenge                                        |
      | Type/Sub-Type | CA - Sensitive                                   |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status      | Linked                                           |
      | Assigned to | Demo BGL group L3 Senior Investigator Commercial |
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Narrative                        |
      | Comment | Investigation test narrative updated updated |
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative               |
      | Comment | SAR test narrative updated updated |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Decline                                   |
      | Comment     | SAR submission declined                   |
      | PerformedBy | Demo BGL group L3 Investigator Commercial |
      | FromStatus  | SAR Review                                |
      | ToStatus    | Challenge                                 |
      | Reason      | Disagreement After SAR                    |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l3_investigator_commercial"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Not Visible |
      | SAR Review Cases | Not Visible |
      | Challenge Cases  | Visible     |
    And I am on Main Menu
    And I am logging out

  Scenario: L3 Senior Investigator, close via challenge
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I select searched alert on All Alerts Page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field         | value                            |
      | Name          | Test                             |
      | Description   | Link Automated Alert to New Case |
      | Type/Sub-Type | CA - Sensitive                   |
      | Category      | CAF                              |
    Then The case is created and I am on alert details page
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                       |
      | Description   | AutoTest - L2, Create a manual alert Y (L2) |
      | Type/Sub-Type | UAR - Other Department                      |
      | Score         | 8888                                        |
    And I click save button to create new alert
    Then The alert Y is created and I am on details page
    And I click Link Alert to Existing Case button from Key Actions
    And I am on Search Case Page and search and select matching case using caseName
    And I provide reason and comment and click save button:
      | Reason  | Linked to Existing Case (auto) |
      | Comment | AutoTest                       |
    And I am on Alert Details Page and I go to attached case
    And I am on case details page and I complete "Investigation" section
    When I am on case details page and I complete "SAR" section
    And I am on case details page and select "Analyse" button
    And I search for and select "Demo BGL role EIM Case Invest*" user on case reassign user search page
    When I provide reason and comment and click save button:
      | Reason  | Suspicious                     |
      | Comment | Suspicious Facts Analysis Test |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "demo.eimcaseinvestigatorbgl"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    And I am on case details page and select "SAR Sign Off" button
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l3_investigator_commercial"
    And At Home Page I switch to "SAR Review Cases" tab
    And I search for and select the case on SAR Review Cases tab
    And I am on Case Details Page and I click Assign to me action button
    Then I am on case details page and I assert that content of "Investigation" section is visible
    And I am on case details page and I assert that content of "SAR" section is visible
    When I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    And I am on case details page and select "Decline" button
    And I search for and select "*L3 Senior Investigator Commer*" user on case reassign user search page
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l3_senior_investigator_commercial"
    When I log into NetReveal as "l3_investigator_commercial"
    And At Home Page I switch to "Challenge Cases" tab
    And I search for and select the case on Challenge Cases tab
    Then I am on case details page and I assert that content of "Investigation" section is visible
    And I am on case details page and I assert that content of "SAR" section is visible
    When I am on case details page and I complete "Investigation" section
    And I am on case details page and I complete "SAR" section
    And I am on case details page and select "Close" button
    And I provide reason and comment and click save button:
      | Reason  | Confirmed Irrelevant     |
      | Comment | Close via Challenge Test |
    Then I am on Case Details page and I see success label
    Then I assert that case properties are correct:
      | Assigned To   | Demo BGL group L3 Senior Investigator Commercial |
      | Status        | Closed                                           |
      | Type/Sub-Type | CA - Sensitive                                   |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status      | Linked Closed                                    |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Assigned to | Demo BGL group L3 Senior Investigator Commercial |
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Narrative                                |
      | Comment | Investigation test narrative updated updated updated |
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative                       |
      | Comment | SAR test narrative updated updated updated |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Close                                            |
      | Comment     | Close via Challenge Test                         |
      | PerformedBy | Demo BGL group L3 Senior Investigator Commercial |
      | FromStatus  | Challenge                                        |
      | ToStatus    | Closed                                           |
      | Reason      | Confirmed Irrelevant                             |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l3_senior_investigator_commercial"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Not Visible |
      | Challenge Cases  | Not Visible |
    And I am on Main Menu
    And I am logging out


