#mvn clean verify -Dcucumber.filter.tags="@PRO_202_Same_Creditcard_Booked_HighRiskPartners_Positive_Test" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_202_Same_Creditcard_Booked_HighRiskPartners_Positive_Test
@BHFSGEP-5874
@screenshot

Feature: Project Specific - 202 - Same Credit card booked for High Risk partners - Positive test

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
    And I see link with text: "Alerts"
    When I click on link with text: "Alerts"
    And I clear field Alert Identifier
    And I clear and enter with alertid: "<alert>"
    Then I see link with text: "<alert>"
    And I see text: "AML - Suspicious Activity" in: " DOMAIN_CODE"
    And I see text: "<describe>" in: " DESCRIPTION"

    Examples:
      | user  | id                            | summary              | alert           | describe                                                                                                                                             |
      | admin | ACN-CUST-TM_QA3730_P8_4-00014 | Company Overview     | A20221010375337 | The same credit card was used to book more than one property linked to an CDD high risk partner in the last 7 days for a total amount of: € 11700.0. |
      | admin | ACN-CUST-TM_QA3730_P8_4-00018 | Biographical Summary | A20221010375336 | The same credit card was used to book more than one property linked to an CDD high risk partner in the last 7 days for a total amount of: € 8700.0.  |
