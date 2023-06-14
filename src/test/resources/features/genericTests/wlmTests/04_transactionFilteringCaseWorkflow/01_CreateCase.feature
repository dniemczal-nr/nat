#mvn clean verify -Dcucumber.filter.tags="01_CreateCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmCases
@WlmTf
@01_CreateCase
@TESTAUTOAI-629

Feature: WLM - TF - 001 - Case - Create Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user can create case from "Create Case" menu item
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                 |
      | Name              | Create TF Case Test   |
      | Description       | Beast Create TF Case  |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | Group                 |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation" on Case Details Page
    And I assert that Workflow completion success message is visible on Confirmation page

    Examples:
      | user  |
      | admin |

  Scenario Outline: Checking if user can create case from My Cases page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I click create case button on My Cases page
    And I create WLM case with following data and save:
      | field             | value                 |
      | Name              | Create TF Case Test   |
      | Description       | Beast Create TF Case  |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | Group                 |
    Then I see successfully created Case on case Details Page
    And I assert that Case status is "Under Investigation" on Case Details Page
    And I assert that WLM Case Reason value is: "Further Investigation on Case"

    Examples:
      | user  |
      | admin |