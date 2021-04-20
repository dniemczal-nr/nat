#mvn clean verify -Dcucumber.filter.tags="@D3_06_VisibilityOfSar" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealSantander
@NetRevealD3
@D3_06_VisibilityOfSar

Feature: D3 - 06 - Visibility of SAR (negative test case)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user without permissions can see SAR tab
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am providing and submitting a search criteria on Customers Page:
      | field       | value  |
      | Customer ID | %0033% |
    And I select the first available Customer on Customers Page
    Then I assert that "SAR" tab is not present on Customer Details Page

    Examples:
      | user                             |
      | kyc fi l1 analyst                |
      | kyc fi competence center manager |
      | organizzazione                   |
      | kyc fi qa team                   |