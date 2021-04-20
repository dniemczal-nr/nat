#mvn clean verify -Dcucumber.filter.tags="@KYC_FI_L1_Analyst" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderBasePlatform
@NetRevealSantanderMenuItems
@NetRevealSantanderMenuItemsD3
@KYC_FI_L1_Analyst

Feature: NetReveal Menu Items test for KYC FI L1 Analyst

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "kyc fi l1 analyst" - ISP

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"

    Examples:
      | page                                      | title                        |
      | My Work->Home                             | ISP HomePage                 |
      | Back Office->Subjects->Customers          | EIM: Search Subjects         |
      | Back Office->Subjects->Associated Parties | EIM: Search Subjects         |
      | Back Office->Subjects->Counterparties     | EIM: Search Subjects         |
      | Back Office->Accounts                     | EIM: Search Accounts         |
      | Back Office->Transactions                 | EIM: Search Transactions     |
      | Back Office->Transactions_CB              | EIM: Search for Transactions |
      | Back Office->Cards                        | EIM: Search Cards            |
      | Command And Control->Report Builder       | Report Builder               |