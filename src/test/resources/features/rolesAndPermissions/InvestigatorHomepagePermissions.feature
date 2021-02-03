#mvn clean verify -Dtags="@AXAGC-1375" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@NoWLM
#@MainMenu
@NetReveal
@NetRevealAxa
@NetRevealSanity
@P1
@MenuItemsAccesss
@UserRolesAccess
@TestCaseId:TESTAUTOAI-507
@AXAGC-991
@AXAGC-1375
@AXAGC-1567

Feature: NetReveal User Roles Access test - Homepage 06 permissions check

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test to check if Homepage, Customer and Lookup pages are correct for <USER>
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the screen ID of the page contains: "AXAGC_InvestigatorHomePage"
    And I assert that there is no error message on Common NetReveal page
    And I assert that following tabs are not present on Home page:
      | My Open Cases |
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    And I assert that there is no error message on Common NetReveal page
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    Then I assert that the screen ID of the page contains: "Lookup"
    And I assert that there is no error message on Common NetReveal page
    Then I am on Main Menu
    And I log out

    Examples:
      | USER                |
      | test_coe_analyst    |
      | test_coe_qa_analyst |
      | test_coe_analyst2   |

  Scenario Outline: Test to check if Homepage, Customer and Lookup pages are correct for <USER>
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the screen ID of the page contains: "AXAGC_InvestigatorHomePage"
    And I assert that there is no error message on Common NetReveal page
    And I assert that following tabs are not present on Home page:
      | My Open Cases |
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    And I assert that there is no error message on Common NetReveal page
    When I am on Main Menu
    And I log out

    Examples:
      | USER                      |
      | test_aml_alert_analyst    |
      | test_aml_alert_supervisor |

  Scenario Outline: Test to check if Homepage page is correct for <USER>
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the screen ID of the page contains: "AXAGC_InvestigatorHomePage"
    And I assert that there is no error message on Common NetReveal page
    And I assert that following tabs are not present on Home page:
      | My Open Cases |
    And I assert that following tabs are present on Home page:
      | CRR Alerts Pending Review |
    And I log out

    Examples:
      | USER                  |
      | test_cdd_investigator |

  Scenario Outline: Test to check if Homepage page is correct for <USER>
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the screen ID of the page contains: "AXAGC_InvestigatorHomePage"
    And I assert that there is no error message on Common NetReveal page
    And I assert that following tabs are not present on Home page:
      | My Open Cases |
    And I assert that following tabs are present on Home page:
      | AMM Alerts Pending Review |
    And I log out

    Examples:
      | USER                         |
      | test_aml_entity_investigator |


  Scenario Outline: Test to check if Homepage page is correct for <USER>
    When I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    Then I assert that the screen ID of the page contains: "AXAGC_InvestigatorHomePage"
    And I assert that there is no error message on Common NetReveal page
    And I assert that following tabs are not present on Home page:
      | My Open Cases |
    And I assert that following tabs are present on Home page:
      | WLM Alerts Pending Review |
    And I log out

    Examples:
      | USER                  |
      | test_coe_investigator |