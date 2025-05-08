@all
@screen
@P2
@Screen_AccessToCreateAMLAlerts
Feature: [DNBPLATMIG-6264][PERMISSIONS] Limited access to create AML alerts

  Background:
    Given I open environment

  @DNBPLATMIG-6264
  Scenario Outline: Check if button is NOT visible
    When I log into application by login: "<login>" and password: "<password>"
    Then I do not see any element with id: "DNB_WLM_buttonSection_14_context_alertEIM_Toolbar_Item_1686_button_130"
    When I am on Main Menu
    Then I do not see menu option: "My Work->My Alerts->Create Alert"
    And I logout from application

    Examples:
      | login                        | password  |
      | dnb_norwegian_aml_controller | Password1 |

    @DNBPLATMIG-6264
  Scenario Outline: Check if button is visible and user can perform action
    When I log into application by login: "<login>" and password: "<password>"
    And I see any element with id: "DNB_WLM_buttonSection_14_context_alertEIM_Toolbar_Item_1686_button_130"
    And I click element by id: "DNB_WLM_buttonSection_14_context_alertEIM_Toolbar_Item_1686_button_130"
    And I enter value: "Test description" to text field: "ALERT_TEXT"
    And I click button with label: "Continue"
    And I enter value: "100" to text field: "ALERT_SCORE"
    And I click button with label: "Save"
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I see screen ID: "AML__iAlertDetails_Manual_v32"
    When I see menu option: "My Work->My Alerts->Create Alert"
    Then I logout from application

    Examples:
      | login           | password  |
      | dnb_aml_analyst | Password1 |