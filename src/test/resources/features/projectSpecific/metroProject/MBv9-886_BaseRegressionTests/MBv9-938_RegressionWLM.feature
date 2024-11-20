#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_WLM" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_WLM
  # Grouping tickets
@MBv9-886
@MBv9-1144
  # Regression WLM tickets
@MBv9-937
@MBV9-1147

Feature: Regression testing WLM

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Confirmation that WLM configuration is loaded correctly - checks
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I select data source "<dataSource>" on Data Source Checks Page
    Examples:
      | user  | dataSource |
      | admin | SWIFT      |
      | admin | Subject    |

