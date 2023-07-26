#mvn clean verify -Dcucumber.filter.tags="@PRO_203_Same_Creditcard_Booked_HighRiskPartners_Negative_Test_For_Condition3" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_203_Same_Creditcard_Booked_HighRiskPartners_Negative_Test_For_Condition3
@BHFSGEP-5875
@screenshot

Feature: Project Specific - 203 - Same Credit card booked for High Risk partners - Negative test for condition 3

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Same Credit card booked for High Risk partners - Negative test for condition 3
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
    Then I see link with text: "All Alerts"
    When I click on link with text: "Open AML Alerts"
    Then I see text: "No records found" in: "dataTables_empty"

    Examples:
      | user  | id                            | summary              |
      | admin | ACN-CUST-TM_QA3730_5875-00014 | Company Overview     |
      | admin | ACN-CUST-TM_QA3730_5875-00018 | Biographical Summary |
