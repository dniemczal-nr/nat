#mvn clean verify -Dtags="@L2InvestigatorCreateManualAlertCreateCaseSarSignOff" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorCreateManualAlertCreateCaseSarSignOff
@EBE000407-246
@BGL
@WORKFLOWS



Feature: L2 Investigator, create alert, create case, suspicious fact analysis, SAR Sign Off
  Description:
  L2 Investigator create manual alert
  L2 Investigator link manual alert to new case
  L2 Investigator suspicious fact analysis to himself
  L2 Investigator SAR sign off

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Level 2 Alert"
    And I search for a customer using Customer ID: "*"
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                     |
      | Description   | AutoTest - L2, Create a manual alert (L2) |
      | Type/Sub-Type | UAR - Other Department                    |
      | Score         | 8888                                      |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I click Link Alert to New Case button from Key Actions
    And I create a new case with the following data:
      | field             | value                                       |
      | Name              | Test                                        |
      | Description       | AutoTest - Link Automated Alert to New Case |
      | Type/Sub-Type     | UAR - Other Department                      |
      | Organization Unit | Commercial                                  |
      | Category          | CAF                                         |
    Then The case is created and I am on alert details page
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator, analyse, SAR sign off
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Narrative        |
      | Comment | Investigation test narrative |
    When I am on case details page and I complete "SAR" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative |
      | Comment | SAR test narrative   |
    And I am on case details page and select "Analyse" button
    And I search for and select "Demo BGL group L2 Investigator*" user on case reassign user search page
    Then I assert that there are following options available on Reason Dropdown:
      | Suspicious |
    And I provide reason and comment and click save button:
      | Reason  | Suspicious                     |
      | Comment | Suspicious Facts Analysis Test |
    Then I assert that New Case properties are correct:
      | Assigned To   | Demo BGL group L2 Investigator Commercial |
      | Status        | Suspicious Facts Analysis                 |
      | Type/Sub-Type | UAR - Other Department                    |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status        | Linked                                    |
      | Assigned to   | Demo BGL group L2 Investigator Commercial |
      | Type/sub-type | UAR - Other Department                    |
    And I assert that action is visible in case audit log and has correct data:
      | Action  | Analyse                        |
      | Comment | Suspicious Facts Analysis Test |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "Home Page"
    And At Home Page I switch to "My Active Cases" tab
    And I search for and select the case on My Active Cases tab
    And I am on case details page and I complete "Investigation" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Narrative               |
      | Comment | Investigation test narrative update |
    When I am on case details page and I complete "SAR" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative      |
      | Comment | SAR test narrative update |
    When I am on case details page and select "SAR Sign Off" button
    Then I assert that New Case properties are correct:
      | Assigned To   | Tech L3 Investigator   |
      | Status        | SAR Review             |
      | Type/Sub-Type | UAR - Other Department |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator_commercial"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Not Visible |
      | SAR Review Cases | Visible     |
    And I am on Main Menu
    And I am logging out