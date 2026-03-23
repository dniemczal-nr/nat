#mvn clean verify -Dcucumber.filter.tags="@PRO_257_WLM_Alert_Workflow_Disprove_Action_Available_Alert_Status_Referred"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_257_WLM_Alert_Workflow_Disprove_Action_Available_Alert_Status_Referred
@BHFSGEP-6548
@screenshot

Feature: Project Specific - 257 - WLM Alert workflow - Disprove action is available for alert status "Referred"

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM Alert workflow - Disprove action is available for alert status "Referred"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in Days From"
    And I clear field with title: "Age in Days To"
    And I am searching for all alerts on All Alerts Page
    And I wait here for: "2" seconds
    And I clear field with title: "Number of Matches From"
    And I clear field with title: "Number of Matches To"
    And I enter value: "1" to text field with title: "Number of Matches From"
    And I enter value: "1" to text field with title: "Number of Matches To"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Referred: Key Actions"
    And I see value: "Disprove" in field: "textbutton left" in section name: "Referred: Key Actions"
    And I click element by id: "WLM__uBatchAlertDisprove(Referred)_v46_EimInt"
    Then I see notification text: "Matches should be excluded by using the outcome button on the All matches or Individual Score Details sections" in: "ab-notification warning"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Suspected" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I wait here for: "2" seconds
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Suspected: Key Actions"
    And I see value: "Disprove" in field: "textbutton left" in section name: "Suspected: Key Actions"
    And I click element by id: "WLM__uBatchAlertDisprove(Suspected)_v46_EimInt_spanicon"
    Then I see notification text: "Cannot Disprove" in: "ab-notification warning"

    Examples:
      | user                 | id | status id |
      | test-wlminvestigator | W% | Referred  |