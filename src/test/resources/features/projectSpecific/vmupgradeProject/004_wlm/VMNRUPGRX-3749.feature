#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3749
@wlm_regression
@full_regression
@mk_testing
Feature: [VMNRUPGRX-3749] - Verify that unauthorized users cannot modify the configuration of WLM alert types for IET

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified values are correctly displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Maintenance"

    Examples:
      | user  |
      |test_lpe_inv         |
      |test_lpe_supr        |
      |test_lpe_mgr         |
      |test_lpe_snrinv      |