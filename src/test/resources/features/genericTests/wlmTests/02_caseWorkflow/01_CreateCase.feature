#mvn clean verify -Dcucumber.filter.tags="@01_WlmCreateCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmCases
@01_WlmCreateCase

Feature: WLM - Permissions - 01 - Case - Create Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create case from menu item
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                 |
      | Name              | Create WLM Case Test  |
      | Description       | Beast Create Case WLM |
      | Type/Sub-Type     | WLM                   |
      | Organization Unit | Group                 |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation" on Case Details Page
    And I assert that WLM Case Reason value is: "Further Investigation on Case"

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |

  Scenario Outline: Checking if user with permissions can create case from create case button
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I click create case button on My Cases page
    And I create WLM case with following data and save:
      | field             | value                 |
      | Name              | Create WLM Case Test  |
      | Description       | Beast Create Case WLM |
      | Type/Sub-Type     | WLM                   |
      | Organization Unit | Group                 |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation" on Case Details Page
    And I assert that WLM Case Reason value is: "Further Investigation on Case"

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |

#  BELOW HAS NOT BEEN PREVIOUSLY TESTED DUE TO LACK OF WLM ALERT DATA
#  Scenario Outline: Checking if user with permissions can create case from alert details screen
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am searching for alerts in status "New", and type "WLM" on All Alerts Page
#    And I select the first available alert on All Alerts Page
#    And I select key action type: "Link to New Case"
#    And I enter the comment on Action Comment Section on Alert Details Page
#    And I create WLM case with following data and save:
#      | field             | value                                 |
#      | Name              | Create WLM Case Test on Alert Details |
#      | Description       | Beast Create Case on Alert Details    |
#      | Type/Sub-Type     | WLM                                   |
#      | Organization Unit | Group                                 |
#    Then I see successfully created Case on case Details Page
#    And I assert that Case status is "Under Investigation" on Case Details Page
#    And I assert that WLM Case Reason value is: "Further Investigation on Case"
#    And I assert that Case Priority value is: "Medium"
#
#    Examples:
#      | user  |
#      | admin |