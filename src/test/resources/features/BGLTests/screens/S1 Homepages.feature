#mvn clean verify -Dtags="@S1CheckColumnsButtonsHomepages" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@BGL
@BGLN
@Screens
@S1CheckColumnsButtonsHomepages
@ok

Feature: S1 Check columns and buttons on homepages

  Background:
    Given I open NetReveal Environment

  @HomepageNewAlertsL1Section
  Scenario: Check if changes on New Alerts L1 section are correctly displayed
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Alerts L1" tab
    Then I am on homepage on "New Alerts L1" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "New Alerts L1" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageNewAlertsL1Section
  Scenario: Check if changes on New Alerts L1 section are correctly displayed
    When I log into NetReveal as "l1_supervisor_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Alerts L1" tab
    Then I am on homepage on "New Alerts L1" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "New Alerts L1" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageNewAlertsL1Section
  Scenario: Check if changes on New Alerts L1 section are correctly displayed
    When I log into NetReveal as "l1_support_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Alerts L1" tab
    Then I am on homepage on "New Alerts L1" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "New Alerts L1" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageMyActiveAlertsSection
  Scenario: Check if changes on My Active Alerts section are correctly displayed
    When I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Alerts" tab
    Then I am on homepage on "My Active Alerts" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "My Active Alerts" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageMyActiveAlertsSection
  Scenario: Check if changes on My Active Alerts section are correctly displayed
    When I log into NetReveal as "l1_qa_reviewer_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Alerts" tab
    Then I am on homepage on "My Active Alerts" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "My Active Alerts" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageMyActiveAlertsSection
  Scenario: Check if changes on My Active Alerts section are correctly displayed
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Alerts" tab
    Then I am on homepage on "My Active Alerts" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "My Active Alerts" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageMyActiveAlertsSection
  Scenario: Check if changes on My Active Alerts section are correctly displayed
    When I log into NetReveal as "l2_senior_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Alerts" tab
    Then I am on homepage on "My Active Alerts" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "My Active Alerts" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageMyActiveAlertsSection
  Scenario: Check if changes on My Active Alerts section are correctly displayed
    When I log into NetReveal as "l3_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Alerts" tab
    Then I am on homepage on "My Active Alerts" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "My Active Alerts" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageMyActiveAlertsSection
  Scenario: Check if changes on My Active Alerts section are correctly displayed
    When I log into NetReveal as "l3_senior_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Alerts" tab
    Then I am on homepage on "My Active Alerts" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "My Active Alerts" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageQaAlertsSection
  Scenario: Check if changes on QA Alerts section are correctly displayed
    When I log into NetReveal as "l1_qa_reviewer_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "qa alerts" tab
    Then I am on homepage on "qa alerts" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "qa alerts" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageQaFlaggingAlertsSection
  Scenario: Check if changes on QA Flagging section are correctly displayed
    When I log into NetReveal as "l1_qa_reviewer_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "QA Flagging" tab
    Then I am on homepage on "QA Flagging" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "QA Flagging" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageWorkloadL1Section
  Scenario: Check if changes on Workload L1 section are correctly displayed
    When I log into NetReveal as "l1_supervisor_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "Workload L1" tab
    Then I am on homepage on "Workload L1" section and I assert that table field:
     | Branch        | is hidden |
     | Market        | is hidden |
     | Business Line | is hidden |
    Then I am on homepage on "Workload L1" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageWorkloadL1Section
  Scenario: Check if changes on Workload L1 section are correctly displayed
    When I log into NetReveal as "l1_support_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "Workload L1" tab
    Then I am on homepage on "Workload L1" section and I assert that table field:
      | Branch        | is hidden |
      | Market        | is hidden |
      | Business Line | is hidden |
    Then I am on homepage on "Workload L1" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageClosedAlertsSection
  Scenario: Check if changes on Closed Alerts section are correctly displayed
    When I log into NetReveal as "l1_support_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "Closed Alerts" tab
    Then I am on homepage on "Closed Alerts" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "Closed Alerts" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageNewEscalatedAlertsL2Section
  Scenario: Check if changes on New Escalated Alerts L2 section are correctly displayed
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    Then I am on homepage on "New Escalated Alerts L2" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "New Escalated Alerts L2" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageNewEscalatedAlertsL2Section
  Scenario: Check if changes on New Escalated Alerts L2 section are correctly displayed
    When I log into NetReveal as "l3_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    Then I am on homepage on "New Escalated Alerts L2" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "New Escalated Alerts L2" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageNewEscalatedAlertsL2Section
  Scenario: Check if changes on New Escalated Alerts L2 section are correctly displayed
    When I log into NetReveal as "l3_senior_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    Then I am on homepage on "New Escalated Alerts L2" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "New Escalated Alerts L2" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageNewEscalatedAlertsL2Section
  Scenario: Check if changes on New Escalated Alerts L2 section are correctly displayed
    When I log into NetReveal as "l2_support_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    Then I am on homepage on "New Escalated Alerts L2" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "New Escalated Alerts L2" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageNewEscalatedAutomatedAlertsL2Section
  Scenario: Check if changes on New Escalated Automated Alerts L2 section are correctly displayed
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    Then I am on homepage on "New Escalated Automated Alerts L2" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "New Escalated Automated Alerts L2" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageNewEscalatedAutomatedAlertsL2Section
  Scenario: Check if changes on New Escalated Automated Alerts L2 section are correctly displayed
    When I log into NetReveal as "l3_senior_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    Then I am on homepage on "New Escalated Automated Alerts L2" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "New Escalated Automated Alerts L2" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageNewEscalatedAutomatedAlertsL2Section
  Scenario: Check if changes on New Escalated Automated Alerts L2 section are correctly displayed
    When I log into NetReveal as "l2_support_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    Then I am on homepage on "New Escalated Automated Alerts L2" section and I assert that table field:
      | Branch        | is visible |
      | Market        | is visible |
      | Business Line | is visible |
    Then I am on homepage on "New Escalated Automated Alerts L2" section and I assert that button:
      | Send Email | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageMyActiveCasesSection
  Scenario: Check if changes on My Active Cases section are correctly displayed
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    Then I am on homepage on "My Active Cases" section and I assert that button:
      | Send Email          | is not visible |
      | Link to Minor Group | is not visible |
      | Add to Minor Group  | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageMyActiveCasesSection
  Scenario: Check if changes on My Active Cases section are correctly displayed
    When I log into NetReveal as "l2_senior_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    Then I am on homepage on "My Active Cases" section and I assert that button:
      | Send Email          | is not visible |
      | Link to Minor Group | is not visible |
      | Add to Minor Group  | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageMyActiveCasesSection
  Scenario: Check if changes on My Active Cases section are correctly displayed
    When I log into NetReveal as "l3_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    Then I am on homepage on "My Active Cases" section and I assert that button:
      | Send Email          | is not visible |
      | Link to Minor Group | is not visible |
      | Add to Minor Group  | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageMyActiveCasesSection
  Scenario: Check if changes on My Active Cases section are correctly displayed
    When I log into NetReveal as "l3_senior_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "My Active Cases" tab
    Then I am on homepage on "My Active Cases" section and I assert that button:
      | Send Email          | is not visible |
      | Link to Minor Group | is not visible |
      | Add to Minor Group  | is not visible |
    And I am on Main Menu
    And I am logging out

  @Homepage4EyeCasesSection
  Scenario: Check if changes on 4 Eye Cases section are correctly displayed
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "4 Eye Cases" tab
    Then I am on homepage on "4 Eye Cases" section and I assert that button:
      | Send Email          | is not visible |
      | Link to Minor Group | is not visible |
      | Add to Minor Group  | is not visible |
    And I am on Main Menu
    And I am logging out

  @Homepage4EyeCasesSection
  Scenario: Check if changes on 4 Eye Cases section are correctly displayed
    When I log into NetReveal as "l2_senior_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "4 Eye Cases" tab
    Then I am on homepage on "4 Eye Cases" section and I assert that button:
      | Send Email          | is not visible |
      | Link to Minor Group | is not visible |
      | Add to Minor Group  | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageSarReviewCasesSection
  Scenario: Check if changes on Sar Review Cases section are correctly displayed
    When I log into NetReveal as "l3_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "Sar Review Cases" tab
    Then I am on homepage on "Sar Review Cases" section and I assert that button:
      | Send Email          | is not visible |
      | Link to Minor Group | is not visible |
      | Add to Minor Group  | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageSarReviewCasesSection
  Scenario: Check if changes on Sar Review Cases section are correctly displayed
    When I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "Sar Review Cases" tab
    Then I am on homepage on "Sar Review Cases" section and I assert that button:
      | Send Email          | is not visible |
      | Link to Minor Group | is not visible |
      | Add to Minor Group  | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageWorkloadL2/L3Section
  Scenario: Check if changes on Workload L2/L3 section are correctly displayed
    When I log into NetReveal as "l3_senior_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "Workload L2/L3" tab
    Then I am on homepage on "Workload L2/L3" section and I assert that button:
      | Send Email          | is not visible |
      | Link to Minor Group | is not visible |
      | Add to Minor Group  | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageWorkloadL2/L3Section
  Scenario: Check if changes on Workload L2/L3 section are correctly displayed
    When I log into NetReveal as "l2_support_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "Workload L2/L3" tab
    Then I am on homepage on "Workload L2/L3" section and I assert that button:
      | Send Email          | is not visible |
      | Link to Minor Group | is not visible |
      | Add to Minor Group  | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageChallengeCasesSection
  Scenario: Check if changes on Challenge Cases section are correctly displayed
    When I log into NetReveal as "l3_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "Challenge Cases" tab
    Then I am on homepage on "Challenge Cases" section and I assert that button:
      | Send Email          | is not visible |
      | Link to Minor Group | is not visible |
      | Add to Minor Group  | is not visible |
    And I am on Main Menu
    And I am logging out

  @HomepageChallengeCasesSection
  Scenario: Check if changes on Challenge Cases section are correctly displayed
    When I log into NetReveal as "l3_senior_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "Challenge Cases" tab
    Then I am on homepage on "Challenge Cases" section and I assert that button:
      | Send Email          | is not visible |
      | Link to Minor Group | is not visible |
      | Add to Minor Group  | is not visible |
    And I am on Main Menu
    And I am logging out




