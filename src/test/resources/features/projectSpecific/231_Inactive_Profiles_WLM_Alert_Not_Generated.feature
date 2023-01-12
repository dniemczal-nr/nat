#mvn clean verify -Dcucumber.filter.tags="@PRO_231_Inactive_Profiles_WLM_Alert_Not_Generated" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_231_Inactive_Profiles_WLM_Alert_Not_Generated
@BHFSGEP-6554
@screenshot

Feature: Project Specific - 231 - Inactive profiles - WLM alert not generated

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Inactive profiles - WLM alert not generated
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
    And I clear and enter with alertid: "W%"
    Then I see text: "No records found" in: "dataTables_empty"

    Examples:
      | user  | id                   |
      | admin | BHS_CUST_3891_QA_002 |
      | admin | BHS_CUST_3891_QA_003 |


