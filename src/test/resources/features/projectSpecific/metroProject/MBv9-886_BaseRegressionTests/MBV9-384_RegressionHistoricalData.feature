#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_HistoricalData" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_HistoricalData
  # Epic
@MBV9-384

  # For now just feature file is created, which checks if empty screens are available. It will be developed, when
  # further tickets will be done

Feature: Checking Historical Screens

  Background:
    Given I open NetReveal Environment

  @MBV9-1190
  Scenario Outline: Historical Data tab
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "Historical Data" tab on Customer Details Page
    And I logout

    Examples:
      | user  |
      | admin |