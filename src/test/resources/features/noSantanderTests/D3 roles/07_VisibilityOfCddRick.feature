#mvn clean verify -Dcucumber.filter.tags="@D3_07_VisibilityOfCddRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealSantander
@NetRevealD3
@D3_07_VisibilityOfCddRisk

Feature: D3 - 07 - Visibility of CDD risk (negative test case)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user without permissions can see CDD risk tab
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am providing and submitting a search criteria on Customers Page:
      | field       | value  |
      | Customer ID | %C% |
    And I select the first available Customer on Customers Page
    Then I assert that "CDD Risk" tab is not present on Customer Details Page
    And I assert that CDD Risk information is not present on Customer Details Page

    Examples:
      | user           |
      | organizzazione |