#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3749
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3749] - Verify that unauthorized users cannot modify the configuration of WLM alert types for IET

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified menu items are not displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I assert that menu item: "Administration->Maintenance->IET WLM Alert Types" "is not" available

    Examples:
      | user  |
      |test_lpe_inv         |
      |test_lpe_supr        |
      |test_lpe_mgr         |
      |test_lpe_snrinv      |