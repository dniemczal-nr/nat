#mvn clean verify -Dcucumber.filter.tags="@AUV9-768" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_HistoricalAlertDetails
@AUV9-749

Feature: Historical Alert Details - CDD - AUV9-749 - Check if fields in Historical CDD Risk History section are shown properly

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if there are proper fields in Historical CDD Risk History Section
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching customer by Customer ID "CUST-AIB18-N-TEST1-5" on Customers Page
    And I select the first available Customer Name on Customers Page
    And I navigate to "Historical Data" tab on Customer Details Page
    Then I assert that table "MigratedCDDScoreHistory" contains headers and rows:
      | Score Date | Alert Number | Performed By | Assigned Risk Levels | Risk Owners | Calculated Risk Level | Risk Score | Risk Model | Comment | Contribution |
      | 08/05/2025 |              |              |                      |             |                       | 50         | 1002       |         | View         |
      | 08/05/2025 |              |              |                      |             |                       | 50         | 1002       |         | View         |
      | 21/05/2025 |              |              |                      |             |                       | 50         | 1002       |         | View         |
    And I take screenshot and save page source named "Historical CDD Risk History Section" and attach it to allure report

    Examples:
      | user  |
      | admin |