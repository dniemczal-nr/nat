#clean verify -Dcucumber.filter.tags=@SNBFeature386 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@TestOnDemand102
@SNBFeature386
@screenshot


Feature: 386_import_AML_Monitoring_Exclusion List – SARIE

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Import   AML Monitoring Exclusion List – SARIE
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Lists"
    And I wait here for: "2" seconds
    And I click link with title: "List Name: AML Monitoring Exclusion List-SARIE"
    And I wait here for: "2" seconds
    And I click element by id: "sys_wlm_section_ListData_StdListsys_wlm_button_StdList_Import8_spanicon"
    And I wait here for: "2" seconds
    And I click button with label: "Next"
    And I wait here for: "1" seconds
    And I upload Standard List with name "AML Monitoring Exclusion List-SARIE.txt" and choose load method "Refresh" on Lists Page
    And I wait here for: "1" seconds
    And I click button with label: "Import"
    And I wait here for: "15" seconds
    And I click button with label: "Refresh Import"
    Then I assert that I can see any element with text "Importing Lists completed successfully"
    When I click link with title: "List Name: AML Monitoring Exclusion List-SARIE"
    And I assert that I can see any element with text "ACCOUNT_013"
    And I assert that I can see any element with text "ACCOUNT_014"
    And I assert that I can see any element with text "ACCOUNT_015"

    Examples:
      | user  |
      | admin |