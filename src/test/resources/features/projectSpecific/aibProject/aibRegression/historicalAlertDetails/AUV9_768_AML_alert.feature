#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@AIB_HistoricalAlertDetails
@AUV9-768

Feature: Historical Alert Details - AML - AUV9-768 - Check if Historical Data fields are shown properly

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if there are proper fields in Historical Data Details and Historical Data Audit Log screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching customer by Customer ID "CUST-AIB18-N-TEST1-5" on Customers Page
    And I select the first available Customer Name on Customers Page
    And I navigate to "Historical Data" tab on Customer Details Page
    And I click alert by ID "A202505098030" in Historical Data tab on Customer Details Page
    And I take screenshot and save page source named "Historical AML Alert Details" and attach it to allure report
    And I assert that there are following data presented in Historical Alert Details tab on Customer Details Page:
      | field             | value                                                                                                                                                                                                         |
      | Alert Number      | A202505098030                                                                                                                                                                                                 |
      | Alert Date        | 31/01/2016, 00:00:00                                                                                                                                                                                          |
      | Case Number       | C250401000                                                                                                                                                                                                    |
      | Customer Number   | CUST-AIB18-N-TEST1-5                                                                                                                                                                                          |
      | Alert Status      | New                                                                                                                                                                                                           |
      | Alert Reason      | AIB46: No High Risk Customer has made cash transactions this month over a threshold: 10000.0, or over a threshold: 15000.0 over the last two months, or over a threshold: 17500.0 over the last three months. |
      | Assigned To       |                                                                                                                                                                                                               |
      | Organisation Unit | GB                                                                                                                                                                                                            |




    Examples:
      | user  | userFullName | action | initStatus | toStatus |
      | admin | System User  | Assign | New        | New      |