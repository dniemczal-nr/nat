#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_15 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_HO_Workflows
@T3_05_SP_A_HO_15

Feature: 05 Workflows - 15 - Assign to L1 supervisor on pending alerts (key action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can 'Assign to L1 Supervisor' 'Under Investigation L1' Alerts as key action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Pending         |
      | Type/Sub-Type   | Sanctions & PEP |
    And I filter results by "Description" column with "HOUDARY" value
    And I wait here for: "5" seconds
    And I select the first available alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "Assign to L1 supervisor"
    And I search for "<assignToUser>" user and select it in group on the Search EIM User Page
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I assert that Alert status is "Under Investigation L1"
    And I assert that Alert is assigned to "<assignToUser>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<assignedBy>"

    Examples:
      | user  | lastBy      | reason                       | assignToUser  | assignedBy  |
      | admin | System User | To be reviewed by supervisor | L1 Supervisor | System User |
