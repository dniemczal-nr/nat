#mvn clean verify -Dtags="@L2InvestigatorCheckIfsAlertOnDomainUarEscalatedBhAssignToL2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorCheckIfsAlertOnDomainUarEscalatedBhAssignToL2
@BGL
@BGLN
@workflow
@EBE000407-sth

Feature: L2 Investigator, search --> assign to me
  Description:  L2 Investigator check alert properties
                L2 Investigator assign the alert to himself

  Background:
    Given I open NetReveal Environment
    And I find in database alert: UAR – Escalated BH domain

  Scenario: L2 Investigator - check alert properties
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    Then I assert that the alert properties are correct:
      | Status      | Escalated            |
      | Assigned To | Tech L2 Investigator |
      | Type/sub-type  | UAR – Escalated BH   |
      # | Alert Category | Métiers              |
      # | Business Line  | to fill              |
      # | Branch         | to fill              |
      # | Market         | to fill              |
    And I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator -  link alert to new case - assert domain options
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "New Escalated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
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

  Scenario: L2 Investigator - Assign to Me action
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Alerts L2
    And I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I see success label
    And I assert that the alert properties are correct:
      | Status      | Assigned                                  |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                              |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Assigned                                  |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    And I am on Main Menu
    And I am logging out