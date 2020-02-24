#mvn clean verify -Dtags="@AWorkflow_22" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@Export
Feature: Alert Workflow - Export queued alert to CSV file
  User export selected alerts to CSV file and save them into Download folder in home directory

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_22
    Scenario: Export Queued Alert to CSV
    When I click on Queued Claim Alerts tab
    And I check more then one not lock alert on Queued Alert Home page
    And I click on Export to csv button on Queued Alerts Page
    Then I am on Main Menu
    And I am logging out

