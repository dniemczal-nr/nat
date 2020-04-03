#mvn clean verify -Dtags="@AWorkflow_07" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@CloseFraud
Feature: Alert Workflow - Suspicious Validated Action from status

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

    @AWorkflow_07
  Scenario Outline: Suspicious Validated Action from In Progress status
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I save Alert ID from alert details page
    And I click on "<keyAction>" key action on Alert Details
    And I verify the "reason" dropdown of Fraud Alert reasons:
      | Investigation complete (fraud confirmed) |
      | Other                                    |
    And I verify the "category" dropdown of Fraud Alert reasons:      
      | Opportunistic        |
      | Organised            |
      | Pre-meditated        |
    And I verify the "risk" dropdown of Fraud Alert reasons:
      | High  |
      | Low   |
      | Medium|
    And I fill the rest of fraud options:
      | field        | value             |
      | Reason       | <reason>          |
      | Comment      | <comment>         |
      | Category     | Opportunistic     |
      | Subcategory  | Exaggerated claim |
      | Risk         | High              |
    And I perform key action after verification
    Then Success prompt is displayed on Any Page
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for alert with ID "alertid" on all alerts page
    And I open first alert in All Alerts Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<action>" saved in "Alert" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert field status from "<fromStatus>" saved in "Alert" Audit Log
    And I assert field to status "<toStatus>"saved in "Alert" Audit Log
    And I assert field comment "<comment>" saved in "Alert" Audit Log
    And I assert date from Audit Log with date saved to temporary container
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus    | toStatus       | keyAction        | reason   | comment   | path                    | action        |
      | In Progress   | Closed Fraud   | Close Fraud      | Other    | default   | Group Work->All Alerts  | Close (Fraud) |