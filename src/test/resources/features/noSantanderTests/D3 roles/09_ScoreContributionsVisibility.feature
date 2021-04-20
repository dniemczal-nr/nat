#mvn clean verify -Dcucumber.filter.tags="@D3_09_VisibilityOfScoreContributionsTab" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealSantander
@NetRevealD3
@D3_09_VisibilityOfScoreContributionsTab

Feature: D3 - 09 - Visibility Of Score Contributions Tab

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user without permissions can see Score Contributions tab with all of data
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am providing and submitting a search criteria on Customers Page:
      | field       | value        |
      | Customer ID | PROPID1REFID |
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I make sure that the sort is ascending by name in CDD Risk tab on Customer Details Page
    Then I assert that Score Contributions tab is displayed correctly on Customer Details Page

    Examples:
      | user                             |
      | kyc fi l1 analyst                |
      | kyc fi competence center manager |
      | kyc fi qa team                   |