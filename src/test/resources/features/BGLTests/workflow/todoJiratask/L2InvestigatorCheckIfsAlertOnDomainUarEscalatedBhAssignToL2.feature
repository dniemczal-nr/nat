#mvn clean verify -Dtags="@L2InvestigatorCheckIfsAlertOnDomainUarEscalatedBhAssignToL2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorCheckIfsAlertOnDomainUarEscalatedBhAssignToL2
@EBE000407-sth12
@BGL
@WORKFLOWS
@todo
  #todo: wkow: sprawdzići poprwić

Feature: L2 Investigator, search --> assign to me
  Alert description: Uar - Escalated BH, External, Escalated

  Background:
    Given I open NetReveal Environment
    And I find in database alerts:
      | Org Unit      | Commercial         |
      | Type/sub-type | UAR – Escalated BH |
      | Source        | Manual             |
      #todo, to chonge after generation external alerts in env      | Source        | External           |
      | Status        | Escalated          |

  Scenario: L2 Investigator - check alert properties --> 'assign to me'
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    Then I assert that the alert properties are correct:
      | Status        | Escalated            |
      | Assigned To   | Tech L2 Investigator |
      | Type/sub-type | External Trigger     |
    #todo, to chonge     | Type/sub-type | UAR - Escalated BH |
      # | Alert Category | Métiers              |
      # | Business Line  | to fill              |
      # | Branch         | to fill              |
      # | Market         | to fill              |
    And I am on Main Menu
    And I am logging out
    When I log into NetReveal as "l2_investigator_commercial"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    And I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I see success label
    And I assert that the alert properties are correct:
      | Status      | Escalated                                 |
      | Assigned To | Demo BGL group L2 Investigator Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                              |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | ToStatus    | Escalated                                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    And I am on Main Menu
    And I am logging out
