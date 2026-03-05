#mvn clean verify -Dcucumber.filter.tags="@AUV9-753" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_HistoricalAlertDetails
@EAUV9-753

Feature: Historical Disclosure Section - AUV9-753 - Check if Historical Disclosure Section displays values

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if there are proper fields values in Historical Disclosure Section
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching customer by Customer ID "AJ1-Test-AJ188" on Customers Page
    And I select the first available Customer Name on Customers Page
    And I navigate to "Historical Data" tab on Customer Details Page
    Then I assert that table "MigratedDisclosures" contains headers and rows:
      | Disclosure Number | Disclosure Date | Organization Unit | Case Number |
      | 9902              | 04/03/2026      | GB                | C250409902  |

    And I take screenshot and save page source named "Historical Disclosure Section" and attach it to allure report

    Examples:
      | user  |
      | admin |