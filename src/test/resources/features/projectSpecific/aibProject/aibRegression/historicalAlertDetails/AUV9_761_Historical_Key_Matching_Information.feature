#mvn clean verify -Dcucumber.filter.tags="@AUV9-761" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_HistoricalAlertDetails
@EAUV9-761

Feature: Historical Key Matching Information - AUV9-761 - Check if Historical Key Matching Information displays values

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if there are proper fields values in Historical Key Matching Information screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching customer by Customer ID "CUST-AIB18-N-TEST1-5" on Customers Page
    And I select the first available Customer Name on Customers Page
    And I navigate to "Historical Data" tab on Customer Details Page
    And I click alert by ID "A211000001000" in Historical Data tab on Customer Details Page
    And I navigate to "Historical Key Matching Information" tab on Customer Details Page
    And I wait until the table containing "AllMatches" in its id disappears
    Then I assert that table "AlertKeyMatchingInformation" contains headers and rows:
      | Label Details     | Subject Details              | Watchperson Details |
      | NAME              | AIB18 TEST1-5                |                     |
      | GENDER            | Male                         |                     |
      | ADDRESS           | Kolola Pushta Street  555000 |                     |
      | DATEOFBIRTH       | 21/04/1964, 00:00:00         |                     |
      | COUNTRY           | YUGOSLAVIA                   |                     |
      | PASSPORT          |                              |                     |
      | REGISTERED_NUMBER |                              |                     |
      | CUSTOMER_TYPE     | Personal                     |                     |
      | POSITION          | POLITICAN                    |                     |
    And I take screenshot and save page source named "Historical Key Matching Information" and attach it to allure report

    Examples:
      | user  |
      | admin |