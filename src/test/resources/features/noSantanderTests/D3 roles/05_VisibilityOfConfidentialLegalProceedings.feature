#mvn clean verify -Dcucumber.filter.tags="@D3_05_VisibilityOfConfidentialLegalProceedings" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealSantander
@NetRevealD3
@D3_05_VisibilityOfConfidentialLegalProceedings

Feature: D3 - 05 - Visibility of Confidential Legal Proceedings (negative test case)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user without permissions can see Confidential Legal Proceedings
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am providing and submitting a search criteria on Customers Page:
      | field       | value  |
      | Customer ID | %0033% |
    And I select the first available Customer on Customers Page
    And I click view full details on Customer Details Page
    Then I assert that information about Legal Proceedings is not present on Customer Details Page

    Examples:
      | user                             |
      | kyc fi l1 analyst                |
      | kyc fi competence center manager |
      | organizzazione                   |
      | kyc fi qa team                   |