#mvn clean verify -Dcucumber.filter.tags="@ImportWlmConfig" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@preConfig
@ImportWlmConfig
@ImportWlmConfig15

Feature: Import WLM Configuration

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Import WLM Business Configuration 8.4 -> 9.2
    When I log into NetReveal as "<user>"
    And I wait for indexation to end
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Text Normalization Rule Sets"
    And I click element by id: "sys_norm_section_RuleSetListNEsys_norm_button_RuleSetsImport1"
    And I upload Text Normalization configuration
    And I click element by id: "Import Now_spanicon"
    And I assert that Workflow completion success message is visible on Confirmation page
    And I set connection with App server
    And I set SFTP Channel connection with App server
    And I upload WLM config zip file to App server
    And I check if WLM import was successfully ended
    When I try login into NetReveal as "<user>"
    And I set connection with App server
    And I set SFTP Channel connection with App server
    And I execute WLM configuration SQL clean up matching
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Import WLM config"
    And I click on import now box
    And I upload 92 WLM config merge file part 1
    And I click element by id: "Next"
    And I click element by id: "Import"
    And I assert that Import completion success message is visible on Confirmation page
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Import WLM config"
    And I click on import now box
    And I upload 92 WLM config merge file part 2
    And I click element by id: "Next"
    And I click element by id: "Import"
    And I assert that Import completion success message is visible on Confirmation page
    And I execute WLM configuration SQL clean up GTfield
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Import Match Exclusion Configuration"
    And I select value: "Refresh" from dropdown list with name: "METHOD"
    And I upload match exclusion configuration
    And I click element by id: "Import"
    And I assert that Import completion success message is visible on Confirmation page
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Synonyms->Import Synonyms"
    And I select value: "Refresh" from dropdown list with name: "METHOD"
    And I upload Synonyms configuration
    And I click element by id: "Import"
    And I assert that Import completion success message is visible on Confirmation page
    And I set SFTP Channel connection with App server
    And I upload SQL config files to App server
    And I execute 1 SQL script via bash

    Examples:
      | user      |
      | admin     |

  Scenario Outline: Import WLM TF Business Configuration 7.2 -> 9.2
    When I log into NetReveal as "<user>"
    And I set connection with App server
    And I set SFTP Channel connection with App server
    And I execute 2 SQL script via bash
    And I try login into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Import WLM config"
    And I click on import now box
    And I upload WLM config 2
    And I click element by id: "Next"
    And I click element by id: "Import"
    And I assert that Import completion success message is visible on Confirmation page
    And I execute 3 SQL script via bash
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Model Repository"
    And I click element by id: "popup_SYSWLMAP_ModelVersionsrow1__SYSWLMAP_BuildIndexes__SYSWLMAP_Bulid_Indexes"
    And I click on Rebuild all indexes in model box
    And I click element by id: "Build_spanicon"
    And I wait for indexation to end
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Model Repository"
    And I click element by id: "SYSWLMAP_ModelVersionsSYSWLMAP_Create_Snapshot10_spanicon"
    And I enter value: "WLM Detection Model BEAST test" to text field with Id: "SYSWLMAP_Create_SnapshotPopUp__SYSWLMAP_NewModelName"
    And I enter value: "general test for WLM config BEAST" to text field with Id: "SYSWLMAP_Create_SnapshotPopUp__SYSWLMAP_NewModelDesc"
    And I click element by id: "Save"
    And I wait for indexation to end
    And I try login into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Model Repository"
    And I click element by id: "popup_SYSWLMAP_ProcessingGroupsrow0__SYSWLMAP_Model_Publish__SYSWLMAP_PublishModel"
    And I click element by id: "SYSWLMAP_PublishModelSYSWLMAP_PublishModel10_spanicon"
    And I wait here for: "8" seconds
    And I wait for indexation to end
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Model Repository"
    And I click element by id: "popup_SYSWLMAP_ModelVersionsrow1__SYSWLMAP_BuildIndexes__SYSWLMAP_Bulid_Indexes"
    And I click on Rebuild all indexes in model box
    And I click element by id: "Build_spanicon"
    And I wait for indexation to end
    And I execute 4 SQL script via bash

    Examples:
      | user      |
      | admin     |