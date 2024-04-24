#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_08 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_HO_Workflows
@T3_05_SP_A_HO_08
  #  2.3.3.12
  # TODO QA FLAG on Alert Details screen

Feature: 05 Workflows - 08 - QA Review on an Released L1 S&P alert (key action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can 'QA review' an Alert as key action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Inactive        |
      | Status          | Released L1     |
      | Type/Sub-Type   | Sanctions & PEP |
    # In order to get single-match alert
    And I filter results by "Description" column with "HOUDARY" value
    And I wait here for: "5" seconds
    And I select the first available alert on All Alerts Page
    And I select key action type: "QA Review"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I assert that Alert status is "QA Review (WLM SP)"
    And I assert that Alert is assigned to "<assignToUser>"
    And I assert that Alert is assigned by the "<assignedBy>"
    And I assert that the last updated by field is filled with "<lastBy>"

    Examples:
      | user  | assignedBy  | assignToUser | lastBy      | reason                         |
      | admin | System User | System User  | System User | Match Closed as False Positive |
