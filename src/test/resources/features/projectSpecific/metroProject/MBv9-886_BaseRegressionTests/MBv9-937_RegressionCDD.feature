#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_CDD" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_CDD
@MBv9-886
@MBv9-937

  # Steps:
#Confirmation that configuration is loaded correctly (processingmodel & risk-model)
#
#On-demand run confirming that customers are scored correctly
#
#running RT message with High risk PROSPECT data - score created, alert created
#
#Batch re-score

Feature: Regression testing CDD

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Confirmation that configuration is loaded correctly - Processing model
    When I log into NetReveal as "<user>"
    And I open menu item: "Scenario Manager - CDD->Scenario Manager"
    And I click on the Configuration in Production on Scenario Manager Page
    And I click on the "Overview" tab on Configuration Page
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user  |
      | admin |