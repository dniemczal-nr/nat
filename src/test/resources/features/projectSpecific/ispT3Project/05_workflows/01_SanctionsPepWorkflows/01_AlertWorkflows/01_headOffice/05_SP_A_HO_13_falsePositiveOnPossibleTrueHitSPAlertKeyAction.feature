#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_13 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_HO_Workflows
@T3_05_SP_A_HO_13
  #  2.3.3.17

Feature: 05 Workflows - 13 - False positive on Possible True Hit S&P alerts (key action)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can 'False Positive' 'Possible true hit' Alerts as key action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value             |
      | Alert ID        | WS%               |
      | Active/Inactive | Active            |
      | Status          | Possible True Hit |
      | Type/Sub-Type   | Sanctions & PEP   |
    And I filter results by "Description" column with "HOUDARY" value
    And I wait here for: "5" seconds
    And I select the first available alert on All Alerts Page
    And I remember assignedBy, assignedTo and lastBy fields
    And I select key action type: "False Positive"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I assert that Alert status is "Pending"
    And I assert that the last updated by field is filled with "<lastBy>"

    Examples:
      | user  | lastBy      | reason                         |
      | admin | System User | Further investigation required |
