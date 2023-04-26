#mvn clean verify -Dcucumber.filter.tags=" @16_LinkToExistingCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cdd
@CddCustomers
@01_ReWork
@TESTAUTOAI-577

Feature: CDD - 001 - Customer - 16_LinkToExistingCase

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform Rescore Customer Action and log it on Audit Log
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Type/Sub-Type   | CDD - Customer Acceptance |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Status          | Recommend to Reject       |
    And I select the first available alert on All Alerts Page
    And I select key action "Re-Work" on Alert Details Page


    Examples:
      | user  |
      | admin |