#mvn clean verify -Dcucumber.filter.tags="@PRO_202_Same_Creditcard_Booked_HighRiskPartners_Positive_Test" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_202_Same_Creditcard_Booked_HighRiskPartners_Positive_Test
@BHFSGEP-5874
@screenshot

Feature: Project Specific - 411 - IDV Process

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Same Credit card booked for High Risk partners - Positive test
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "<summary>"

    Examples:
      | user  | id         | summary          |
      | admin | CDD_QA_142 | Company Overview |