#mvn clean verify -Dcucumber.filter.tags="@PRO_217_AML_Alert_Not_Triggered_Two_Conditions_Met_Negative_Case"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_217_AML_Alert_Not_Triggered_Two_Conditions_Met_Negative_Case
@BHFSGEP-6180
@screenshot

Feature: Project Specific - 217 - AML alert Not triggered either two conditions are met - Negative Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: AML alert Not triggered either two conditions are met - Negative Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Alerts"
    When I click on link with text: "Alerts"
    And I clear field Alert Identifier
    And I clear and enter with alertid: "A%"
    Then I see text: "No records found" in: "dataTables_empty"

    Examples:
      | user  | id                      |
      | admin | CUS_DT_3731_6180_A-R_P1 |
      | admin | CUS_DT_3731_6180_A-R_P2 |
      | admin | CUS_DT_3731_6180_B_P1   |
      | admin | CUS_DT_3731_6180_B_P2   |
