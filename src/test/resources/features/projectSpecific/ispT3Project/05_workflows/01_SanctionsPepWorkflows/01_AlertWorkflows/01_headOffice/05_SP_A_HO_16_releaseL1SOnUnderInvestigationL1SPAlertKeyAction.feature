#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_16 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_HO_Workflows
@T3_05_SP_A_HO_16
#  2.3.3.20

Feature: 05 Workflows - 16 - Release L1 on Under Investigation L1 alerts (key action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can 'Release L1 (S)' 'Under Investigation L1' Alerts as key action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L1 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I filter results by "Description" column with "HOUDARY" value
    And I wait here for: "5" seconds
    And I select the first available alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "Release L1 (S)"
    And I click on stay on this alert checkbox
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I assert that Alert status is "Released L1 (S)"
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the last updated by field is filled with "<lastBy>"

    Examples:
      | user  | reason                       | lastBy        |
      | admin | To be reviewed by supervisor | L1 Supervisor |
