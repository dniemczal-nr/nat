#mvn clean verify -Dcucumber.filter.tags=" @01_ReWork" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@WIP
@Cdd
@CddCustomers
@01_ReWork
@TESTAUTOAI-577

Feature: CDD - 001 - Customer - Re-work

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform Rescore Customer Action and log it on Audit Log
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Type/Sub-Type   | CDD - ODD                 |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Status          |                           |
    And I open alert in status "Recommend to Reject" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I select key action "Rework" on Alert Details Page


    Examples:
      | user  |
      | admin |