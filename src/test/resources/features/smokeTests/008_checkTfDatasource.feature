#mvn clean verify -Dcucumber.filter.tags="@SmokeTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SmokeTest
  @WIP

Feature: 008 - Smoke - Check datasource status for MANUAL_TRADE_FINANCE_SCREENING

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if MANUAL_TRADE_FINANCE_SCREENING has status "S_WLM_RB_100 Hit"
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Manager"
    And I click element by text: "MANUAL_TRADE_FINANCE_SCREENING"
    Then I see text: "S_WLM_RB_100 Hit" in: ""

    Examples:
      | users     |
      | admin     |
