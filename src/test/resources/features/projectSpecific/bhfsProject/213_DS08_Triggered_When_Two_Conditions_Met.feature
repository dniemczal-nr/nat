#mvn clean verify -Dcucumber.filter.tags="@PRO_213_DS08_Triggered_When_Two_Conditions_Met" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_213_DS08_Triggered_When_Two_Conditions_Met
@BHFSGEP-6094
@BHFSGEP-6095
@BHFSGEP-6096
@screenshot

Feature: Project Specific - 213 - DS08 - triggered when two conditions are met

  Background:
    Given I open NetReveal Environment

  Scenario Outline: DS08 - triggered when two conditions are met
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
      | user  | id                              |
      | admin | Customer_QAR5_6094_01_PROPERTY1 |
      | admin | Customer_QAR5_6094_02_PROPERTY2 |
      | admin | Customer_QAR5_6096_03_MAIN      |
      | admin | Customer_QAR5_6096_04_MAIN      |
      | admin | Customer_QAR5_6096_01_MAIN      |
      | admin | Customer_QAR5_6096_02_MAIN      |
      | admin | Customer_QAR5_6096_02_PROPERTY2 |
      | admin | Customer_QAR5_6096_01_PROPERTY1 |
