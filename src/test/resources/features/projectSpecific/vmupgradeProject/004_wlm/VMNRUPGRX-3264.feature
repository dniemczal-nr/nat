#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3264" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3264
@wlm_regression
@full_regression
@wlm_regression_set_02

Feature: [VMNRUPGRX-3264] - Export VM's custom WLM Matching Algorithms

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if VM's custom WLM Matching Algorithms export is available for specified user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Export WLM config"
    And I click on checkbox with id: "checkbox_sys_wlm_section_ExportWLMConfig_all_choice__sys_wlm_field_configexportchoice"
    And I click button with label: "Next"
    And I click button with label: "Next"
    And I click button with label: "Export"
    And I wait here for: "10" seconds
    Then I should not see any error message
    And I assert that I can see any element with text "Wlm Configuration exported successfully"

    Examples:
      | user                |
      | test_lpe_risksysmgr |