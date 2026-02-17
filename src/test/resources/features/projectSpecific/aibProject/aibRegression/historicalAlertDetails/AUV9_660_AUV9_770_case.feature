#mvn clean verify -Dcucumber.filter.tags="@AUV9-769" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_HistoricalAlertDetails
@AUV9-660-AUV9-770

Feature: Historical Case Details - Case - AUV9-660/AUV9-770 - Check if Historical Case Details and Historical Case Audit Log displays values

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if there are proper fields values in Historical Case Details and Historical Case Audit Log screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching customer by Customer ID "CUST-AIB18-N-TEST1-5" on Customers Page
    And I select the first available Customer Name on Customers Page
    And I navigate to "Historical Data" tab on Customer Details Page
    And I click case by ID "C250401000" in Historical Data tab on Customer Details Page
    And I take screenshot and save page source named "Historical Case Details" and attach it to allure report
    Then I assert that there are following data presented in Historical Case Details tab on Customer Details Page:
      | field             | value               |
      | Case Number       | C250401000          |
      | Case Date         | 09/05/2025          |
      | Case Name         | AMTest001           |
      | Case Status       | Under Investigation |
      | Assigned To       | System User         |
      | Organisation Unit | GB                  |
      | Customer Name     | AIB18 TEST1-5       |
      | Narrative         | test_narrative      |
    When I store all entries from Historical Case Audit Log on Historical Case Details Page
    Then I assert that there is a row in Historical Data Audit Log entry that contains following columns values on Historical Details Page:
      | field        | value                                 |
      | Date         | 24/04/2025, 10:04:06                  |
      | Performed By | Tomasz Sznigir                        |
      | Action       | AML__iCloseAlertNonSusp_v32           |
      | From Status  | Under Investigation                   |
      | To Status    | Under Investigation                   |
      | Reason       | Alert must be Reported                |
      | Comment      | Linking alert, User Comment: TSZ test |

    Examples:
      | user  |
      | admin |