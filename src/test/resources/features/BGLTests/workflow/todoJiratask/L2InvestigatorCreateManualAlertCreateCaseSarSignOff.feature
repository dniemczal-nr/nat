#mvn clean verify -Dtags="@L2InvestigatorCreateManualAlertCreateCaseSarSignOff" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorCreateManualAlertCreateCaseSarSignOff
@EBE000407-sth15
@BGL
@WORKFLOWS
@todo
  #todo: wkow: sprawdzići poprwić


Feature: L2 Investigator, create manual alert, create new case, SAR Sign Off
  Description:  L2 Investigator check alert properties
  L2 Investigator create manual alert
  L2 Investigator SAR Sign Off

  Background:
    Given I open NetReveal Environment
    And I find in database customer:
      | Customer has any ongoing case | Yes |
      | Employee of Bank              | No  |
      | Fs Flag                       | No  |

  Scenario: L2 Investigator, create a manual alert  - assert domain options
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create L2 Alert"
    And I search for a customer using Id from database
    And I select first customer from the list
    Then I assert that domain dropdown contains only options:
      | UAR - Other Department  |
      | UAR - External Triggers |
      | UAR - Escalated BH      |
      | UAR - Spontaneous       |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator, create a manual alert
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create L2 Alert"
    And I search for a customer using Id from database
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                     |
      | Description   | AutoTest - L2, Create a manual alert (L2) |
      | Type/Sub-Type | UAR - Other Department                    |
      | Score         | 8888                                      |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    And I assert that the alert properties are correct:
      | Status        | New                    |
      | Assigned To   | Tech L2 Investigator   |
      | Type/Sub-Type | UAR - Other Department |
    # | Branch         | to fill              |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Create Alert                              |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | My Active Alerts        | Not Visible |
      | New Escalated Alerts L2 | Visible     |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator -  link alert to new case - assert domain options
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create L2 Alert"
    And I search for a customer using Id from database
    And I select first customer from the list
    And I fill the step2 fields with the following data:
      | field         | value                                     |
      | Description   | AutoTest - L2, Create a manual alert (L2) |
      | Type/Sub-Type | UAR - Other Department                    |
      | Score         | 8888                                      |
    And I click save button to create new alert
    Then The alert is created and I am on details page
    When I click Link Alert to New Case button from Key Actions
    Then I am on create case page and I assert that domain dropdown contains only options:
      | AML - SA Compliance     |
      | CA - Non Sensitive      |
      | CA - Sensitive          |
      | UAR - Other Department  |
      | UAR - External Triggers |
      | UAR - Escalated BH      |
      | UAR Spontaneous         |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator -  link alert to new case
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create L2 Alert"
    And I search for a customer using Id from database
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
      | Type/Sub-Type     | UAR - Escalated BH                          |
      | Organization Unit | BGL                                         |
    Then The case is created and I am on alert details page
    And I assert that the alert properties are correct:
      | Status        | Linked                                    |
      | Assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/sub-type | UAR - Escalated BH                        |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Link to New Case                          |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Linked                                    |
      | Reason      | Linked to New Case (auto)                 |
    When I am on Alert Details Page and I go to attached case
    Then I assert that case properties are correct:
      | Status      | Under Investigation                       |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    #  | Branch        | to fill              |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Alerts L2 | Not Visible |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases | Visible |
    When I search for and select the case on My Active Cases tab
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator - analysis
  #todo L2 Investigator - analysis

  Scenario: L2 Investigator - SAR sign off
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create L2 Alert"
    And I search for a customer using Id from database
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
      | Type/Sub-Type     | UAR - Escalated BH                          |
      | Organization Unit | BGL                                         |
    Then The case is created and I am on alert details page
    When I am on Alert Details Page and I go to attached case
    And I am on case details page and I complete "Investigation" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update Case Narrative        |
      | Comment | Investigation test narrative |
    When I am on case details page and I complete "SAR" section
    Then I assert that action is visible in case audit log and has correct data:
      | Action  | Update SAR narrative |
      | Comment | SAR test narrative   |
    When I am on case details page and select "SAR Sign Off" button
    Then I assert that New Case properties are correct:
      | Assigned To   | Tech L3 Investigator   |
      | Status        | SAR Review             |
      | Type/Sub-Type | UAR - Other Department |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Status | Linked |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Assigned to | Tech L3 Investigator |
    And I am on case details page and  assert that linked alerts properties are correct:
      | Type/sub-type | UAR - Other Department |
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the case is correctly displayed on Home Page Sections:
      | My Active Cases  | Not Visible |
      | SAR Review Cases | Visible     |
    And I am on Main Menu
    And I am logging out