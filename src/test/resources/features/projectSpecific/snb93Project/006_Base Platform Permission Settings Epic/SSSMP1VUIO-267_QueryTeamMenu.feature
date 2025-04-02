#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-265 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-267Menu
@snb_apps_93_1.3.0

Feature: SSSMP1VUIO-267-Query Team Menu permissions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if Query Team can navigate to all required menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I assert that menu item: "Group Work->Query Team Alert Search" "is" available
    And I open menu item: "Group Work->Query Team Alert Search"
    And I wait here for: "5" seconds


    Examples:
      | users      |
      | query_user |

  Scenario Outline: Verify if Query Team does not see prohibited menu items
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I assert that menu item: "My Work" "is not" available
    And I am on Main Menu
    And I open menu item: "Group Work"
    And I assert that menu item: "Group Work->All Alerts" "is not" available
    And I am on Main Menu
    And I open menu item: "Group Work"
    And I assert that menu item: "Group Work->All Cases" "is not" available
    And I am on Main Menu
    And I open menu item: "Group Work"
    And I assert that menu item: "Group Work->Hibernated Alerts" "is not" available
    And I am on Main Menu
    And I open menu item: "Group Work"
    And I assert that menu item: "Group Work->Alerting Subjects" "is not" available
    And I am on Main Menu
    And I open menu item: "Group Work"
    And I assert that menu item: "Group Work->All Minor Groups" "is not" available
    And I am on Main Menu
    And I open menu item: "Group Work"
    And I assert that menu item: "Group Work->All E-Files" "is not" available
    And I am on Main Menu
    And I open menu item: "Group Work"
    And I assert that menu item: "Group Work->Transaction Worklist" "is not" available
    And I am on Main Menu
    And I open menu item: "Group Work"
    And I assert that menu item: "Group Work->All Screening Batches" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Back Office" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Dashboards" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Administration" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Application Builder" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Workflow Configurator" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Watchlist Manager" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Scenario Manager - IETWLMTF" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Scenario Manager - IETWLMSP" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Services Manager" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Command And Control" "is not" available
    And I am on Main Menu
    And I assert that menu item: "Compliance Simulation" "is not" available

    Examples:
      | users      |
      | query_user |