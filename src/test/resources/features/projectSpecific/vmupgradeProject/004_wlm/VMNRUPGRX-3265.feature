#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3265" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3265
@wlm_regression
@full_regression
@wlm_regression_set_02

  #Before running this feature, ensure that the following files are present in the specified directory:

Feature: [VMNRUPGRX-3265] - Export/Import WLM filtering configuration

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if WLM filtering configuration export/import is available for specified user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Import WLM config"
    And I click on checkbox with id: "checkbox_sys_wlm_sectionImportWLMConfig_input__sys_wlm_field_import_config_importNow"
    And I click browse button with id: "sys_wlm_sectionImportWLMConfig_input__sys_wlm_field_entirefilepath" and upload file: "testFiles/templates/filtering-export-2025-06-17-12h11m32s.zip"
    And I click button with label: "Next"
    And I wait here for: "100" seconds
    Then I assert that I can see any element with text "WLM Configuration Changes"
    When I click button with label: "Import"
    And I wait here for: "150" seconds
    Then I assert that I can see any element with text "Import has completed successfully"
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Export WLM config"
    And I click on checkbox with id: "checkbox_sys_wlm_section_ExportWLMConfig_all_choice__sys_wlm_field_configexportchoice"
    And I click button with label: "Next"
    And I wait here for: "2" seconds
    And I click button with label: "Next"
    And I click on checkbox with id: "allboxId_sys_wlm_section_ExportWLMConfig_listall_choice"
    And I click button with label: "Export"
    And I wait here for: "20" seconds
    Then I assert that I can see any element with text "Wlm Configuration exported successfully"

    Examples:
      | user                |
      | test_lpe_risksysmgr |