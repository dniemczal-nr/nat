#mvn clean verify -Dtags="@AWorkflow_23" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@UnlinkAlert
Feature: Unlink Alert from case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"


  @AWorkflow_23
  Scenario Outline: Investigator unlink alert from case - KA
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
      | Status          | Linked       |
    And I am searching default alerts
    And I open first not locked alert on All Alerts Page
    And I click on Unlink in Key Actions on Alert Details Page
    And I verify the list of Alert reasons in Alerts Details:
      | Alert no longer suspicious |
      | Irrelevant grouping           |
    And I choose option "<reason>" from Reason dropdown on Alert Action Screen
    And I add default comment to Alert Reason key action
    And I click on save button on Alert Reason key action
    Then Success prompt is displayed on Any Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert default field comment saved in "Alert" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Alert" Audit Log
    And I assert field status from "<fromStatus>" saved in "Alert" Audit Log
    And I assert field to status "<toStatus>"saved in "Alert" Audit Log
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus | toStatus      | keyAction | reason                      |
      | Linked     | In Progress   | Unlink    | Alert no longer suspicious  |
