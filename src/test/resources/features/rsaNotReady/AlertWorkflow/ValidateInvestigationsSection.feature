#mvn clean verify -Dtags="@AWorkflow_42" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@AWorkflow
@InvestigationSection
Feature: Validate Investigations section

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @AWorkflow_41
  Scenario: Validate Investigations section
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
    | field           | value        |
    | Active/Inactive | Active       |
#    | Active/Inactive | Inactive     |
    | Date From       | 01/01/2005   |
    And I open first not locked alert on All Alerts Page
    And I assert that field "date closed" is displayed in Alert Details
    And I assert that field "decision" is displayed in Alert Details
    And I assert that field "risk" is displayed in Alert Details
    And I assert that field "fraud type" is displayed in Alert Details
    And I assert that field "fraud category" is displayed in Alert Details
    And I assert that field "investigators" is displayed in Alert Details
    And I am on Main Menu
    And I am logging out
