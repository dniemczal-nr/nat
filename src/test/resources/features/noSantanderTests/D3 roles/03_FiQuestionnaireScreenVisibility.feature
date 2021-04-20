#mvn clean verify -Dcucumber.filter.tags="@D3_03_FiQuestionnaireScreenVisibility" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealSantander
@NetRevealD3
@D3_03_FiQuestionnaireScreenVisibility

Feature: D3 - 03 - FI Questionnaire Screen Visibility

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can see FI Questionnaire Screen with all required data
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am providing and submitting a search criteria on Customers Page:
      | field         | value     |
      | Customer ID   | %C%       |
      | Customer Type | Corporate |
    And I select the first available Customer on Customers Page
    And I navigate to "FI Questionnaire" tab on Customer Details Page
    Then I assert that FI Questionnaire Page is displayed correctly on Customer Details Page

    Examples:
      | user                             |
      | kyc fi l1 analyst                |
      | kyc fi competence center manager |
      | kyc fi qa team                   |