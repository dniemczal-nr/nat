#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-209 -Dheadless=false
@snb_apps_93
@snb_apps_93_003
@SSSMP1VUIO-2440
@snb_apps_93_2.03.0


Feature: SSSMP1VUIO-2440-Routing from Recorded Match Exclusion screen for all datasources

  Background:
    Given I open NetReveal Environment

  Scenario: Create the data for Recorded Match Exclusion screen
    When I execute SQL query from file "SSSMP1VUIO-2440_QUERY.sql" from SVN

  Scenario Outline: Test route from this screen for all available Datasources
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Match Exclusion->Recorded Match Exclusions"
    And I see page with title: "Recorded Match Exclusions"
    And I enter value: "<Datasource>" to text field with Id: "SYSWLMAP_RME_FilterSection__SYSWLMAP_RMEFilter_ExclusionText"
    And I click button with label: "Submit"
    Then I open first Alert on Recorded Match Exclusions Page
    And I wait here for: "5" seconds
    And I assert that I can see any element with text "<ScreenID>"
    Then I am logging out

    Examples:
      | Datasource                | ScreenID                          |
      | AML_SARIE_ALERT           | SNB_WLM_SwiftMTAlertDetailsScreen |
      | AML_SWIFT_ALERT           | SNB_WLM_SwiftMTAlertDetailsScreen |
      | EXPLC_BANKTRADE_ALERT     | SNB_WLM_AlertDetailsScreen        |
      | PAYOPS_GT_ALERT           | SNB_WLM_AlertDetailsScreen        |
      | AML_QUICKPAY_ALERT        | SNB_WLM_AlertDetailsScreen        |
      | PAYOPS_SARIEMX_ALERT      | SNB_WLM_AlertDetailsScreen        |
      | AML_MONEYGRAM_ALERT       | SNB_WLM_AlertDetailsScreen        |
      | PAYOPS_NEOINDONESIA_ALERT | SNB_WLM_AlertDetailsScreen        |
      | PRE_PRESCREENING_ALERT    | SNB_WLM_AlertDetailsScreen        |


