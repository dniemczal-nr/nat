#mvn clean verify -Dcucumber.filter.tags="@D3_04_ReportingFunctionality" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealSantander
@NetRevealD3
@D3_04_ReportingFunctionality

Feature: D3 - 04 - Reporting Functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can see FI Questionnaire Screen with all required data
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I am providing and submitting a search criteria on Report Builder Page:
      | field              | value                           |
      | Channel            | CDD - Financial Institutions    |
      | Data Source        | Financial Institution Customers |
      | Dimension (X-axis) | Fi Flag                         |
      | Metric (Y-axis)    | Count of Financial Institutions |
      | Graph Type         | Chart: Bar                      |
    And I click plot on Report Builder Page
    Then I assert that Graph is present on Report Builder Page
    And I navigate to "Saved Reports" tab on Report Builder Page
    And I am providing and submitting a search criteria on Report Builder Page:
      | field   | value                        |
      | Channel | CDD - Financial Institutions |
    And I click search on Report Builder Page
    Then I assert that Saved Reports Section is not empty on Report Builder Page
    When I click on first Saved Report on Report Builder Page
    Then I assert that Graph is present on Report Builder Page

    Examples:
      | user                             |
      | kyc fi l1 analyst                |
      | kyc fi competence center manager |
      | organizzazione                   |
      | kyc fi qa team                   |