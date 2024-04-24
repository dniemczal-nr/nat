#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_12 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_HO_Workflows
@T3_05_SP_A_HO_12
  #  2.3.3.16
    # TODO QA FLAG on Alert Details screen


Feature: 05 Workflows - 12 - Reopen on QA Review S&P alerts (key action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can 'Close' QAed Alerts as mass action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value              |
      | Alert ID        | WS%                |
      | Active/Inactive | Active             |
      | Status          | QA Review (WLM SP) |
      | Type/Sub-Type   | Sanctions & PEP    |
    And I filter results by "Description" column with "HOUDARY" value
    And I wait here for: "5" seconds
    And I select the first available alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "Reopen"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I assert that Alert status is "Pending"
#    As anticipated by the ISP, the alert should go back to the original status L1/L2
#    Pending is temporary, but reflects current specification state
#    Then I assert that Alert status is "Possible True Hit"
    And I assert that the assignee did not change if the alert was assigned already
    And I assert that the alert is assigned to a "<assignToUser>" if it was unassigned
    And I assert that the assigner did not change if the alert was assigned already
    And I assert that the alert is assigned by a "<assignedBy>" if it was unassigned
    And I assert that the last updated by field is filled with "<lastBy>"

    Examples:
      | user  | assignedBy  | assignToUser | lastBy      | reason          |
      | admin | System User | System User  | System User | Suspected Match |
