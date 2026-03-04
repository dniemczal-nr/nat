#mvn clean verify -Dcucumber.filter.tags="@AUV9-762" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_HistoricalAlertDetails
@AUV9-762

Feature: Historical FPFA Watchperson Details - AUV9-762 - Check if Historical FPFA Watchperson Details displays values

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if there are proper fields values in Historical FPFA Watchperson Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching customer by Customer ID "CUST-AIB18-N-TEST1-5" on Customers Page
    And I select the first available Customer Name on Customers Page
    And I navigate to "Historical Data" tab on Customer Details Page
    And I click alert by ID "A211000001000" in Historical Data tab on Customer Details Page
    And I click first link with title: "Detailed"
    And I take screenshot and save page source named "Historical FPFA Watchperson Details" and attach it to allure report
    And I assert that there exist pairs label-value:
      | label             | value                                                                                                                                                               |
      | List Name         | EC 1012/2003-Al-Qaida & Taliban List_52                                                                                                                             |
      | List Description  | EC 1012/2003-Al-Qaida & Taliban List (Sanctions Reference Id:52 Description1Id:4:Special Interest Entity (SIE) Description2Id:3:Sanctions Lists status : suspended) |
      | Record Type       | Person                                                                                                                                                              |
      | U ID              | 500872                                                                                                                                                              |
      | Gender            | Female                                                                                                                                                              |
      | Category 1        | Relative or Close Associate (RCA)                                                                                                                                   |
      | Category 2        | TEST - Sanctions Lists TEST - Sanctions Lists TEST - Sanctions Lists                                                                                                |
      | Category 3        | TEST - Production/Supply Chain Issues                                                                                                                               |
      | Addresses         |                                                                                                                                                                     |
      | Active Status     | Active                                                                                                                                                              |
      | Create Date       | 30/08/2024 GMT+0100                                                                                                                                                 |
      | Last Updated Date | 30/08/2024 GMT+0100                                                                                                                                                 |
      | Deceased          | No                                                                                                                                                                  |
    Then I assert that table "multi-value-field-table data ab-generic-list" contains headers and rows:
      | TYPE                  | TITLE | FIRST_NAME | MIDDLE_NAME | LAST_NAME | MAIDEN_NAME | FULL_NAME                | SUFFIX | ORIGINAL_SCRIPT_NAME | SINGLE_STRING_NAME |
      | Primary Name          |       | María      | del Carmen  | Fuentes   |             | María del Carmen Fuentes |        |                      |                    |
      | Alternative Spelling  |       | Maria      | del Carmen  | Fuentes   |             | Maria del Carmen Fuentes |        |                      |                    |
      | Alias (Also Known As) |       | María      | del Carmen  | Fuentes   |             | María del Carmen Fuentes |        |                      |                    |

    Examples:
      | user  |
      | admin |