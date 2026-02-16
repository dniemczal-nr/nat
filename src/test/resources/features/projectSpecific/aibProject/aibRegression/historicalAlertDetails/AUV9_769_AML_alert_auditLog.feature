#mvn clean verify -Dcucumber.filter.tags="@AUV9-769" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_HistoricalAlertDetails
@AUV9-769

Feature: Historical Alert Details - AML - AUV9-769 - Check if Historical Alert Audit Log displays values

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if there are proper fields values in Historical Alert Audit Log screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching customer by Customer ID "CUST-AIB18-N-TEST1-5" on Customers Page
    And I select the first available Customer Name on Customers Page
    And I navigate to "Historical Data" tab on Customer Details Page
    And I click alert by ID "A202505098031" in Historical Data tab on Customer Details Page
    And I take screenshot and save page source named "Historical AML Alert Details" and attach it to allure report
    Then I assert that there are following data presented in Historical Alert Details tab on Customer Details Page:
      | field             | value                                                                                                                                                                                                                                                                                                                                                                                                                          |
      | Alert Number      | A202505098031                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | Alert Date        | 31/01/2016, 00:00:00                                                                                                                                                                                                                                                                                                                                                                                                           |
      | Case Number       | empty                                                                                                                                                                                                                                                                                                                                                                                                                          |
      | Customer Number   | CUST-AIB18-N-TEST1-5                                                                                                                                                                                                                                                                                                                                                                                                           |
      | Alert Status      | New                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | Alert Reason      | AIB04: Total Cash Deposited in past month where Customer’s which country of Origin is Low of Medium risk was: 150000.0. Total Cash Deposited in past month where Customer’s which country of Origin is High risk was: 0.0. Total Cash Deposited in past month where Customer’s which country of Origin is Sudan was: 0.0. Total Cash Deposited in past month where Customer’s which country of Origin is Extreme risk was: 0.0 |
      | Assigned To       | empty                                                                                                                                                                                                                                                                                                                                                                                                                          |
      | Organisation Unit | ROI                                                                                                                                                                                                                                                                                                                                                                                                                            |
    When I store all entries from Historical Alert Audit Log on Historical Alert Details Page
    Then I assert that there is a row in Audit Logs entry that contains following columns values on Alert Details Page:
      | field        | value                             |
      | Date         | 04/03/2025, 15:39:11              |
      | Performed By | System User                       |
      | From Status  | No Status                         |
      | To Status    | New                               |
      | Reason       | Additional investigation required |
      | Comment      | Alert Created                     |

    Examples:
      | user  | userFullName | action | initStatus | toStatus |
      | admin | System User  | Assign | New        | New      |