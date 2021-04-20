#mvn clean verify -Dcucumber.filter.tags="@D3_01_ManualIncreaseCddRiskLevel" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealSantander
@NetRevealD3
@D3_01_ManualIncreaseCddRiskLevel

Feature: D3 - 01 - Manual Increase CDD Risk Level

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can manual increase CDD Risk level
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am providing and submitting a search criteria on Customers Page:
      | field       | value  |
      | Customer ID | %C%    |
      | CDD Risk    | Medium |
    And I make sure that the sort is Risk Source ascending on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I click Change Risk button on Customer Details Page
    And I set CDD Risk value to "High" on Customer Details Page
    Then I assert that success label is present on Customer Details Page
    And I assert that current CDD Risk level is "High" on Customer Details Page

    Examples:
      | user                             |
      | kyc fi l1 analyst                |
      | kyc fi competence center manager |