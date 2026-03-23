#mvn clean verify -Dcucumber.filter.tags="@PRO_172_ConfigureRiskFactor_ActiveAMLAlertRisk"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_172_ConfigureRiskFactor_ActiveAMLAlertRisk
@BHFSGEP-5246
@screenshot

Feature: Project Specific - 172 - Configure Risk Factor - Active AML Alert Risk

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Configure Risk Factor - Active AML Alert Risk
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I click on supplementary attributes : "ab-section-divider"
    And I select value: "AML" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<status>" from dropdown list with name: "ACTIVE_FLAG"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I enter value: "%" to text field with Id: "EIMBHFS_AlertsSearchResults_interactiveListTable_EIMBHFS_Customer_2_filterCell_0"
    And I select the first available link on customer All Alerts Page
    And I click on link with text: "CDD Risk"
    And I click element with label: "Rescore"
    And I enter value: "test" to text field with Id: "CDD_RescoreCustomerPopUp__CDD_Comments"
    And I click element with label: "Submit"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click element with label: "[Alt+R] Refresh"
    Then I see text: "Active AML Alert" in: "cell_CDD_ContributionCheckName_1"
    And I see text: "<value>" in: "cell_CDD_ContributionScore_1"
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers with type "<cType>" and category "Connected Party"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click on link with text: "CDD Risk"
    And I click element with label: "Rescore"
    And I enter value: "test" to text field with Id: "CDD_RescoreCustomerPopUp__CDD_Comments"
    And I click element with label: "Submit"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click element with label: "[Alt+R] Refresh"
    And I click element with label: "[Alt+R] Refresh"
    Then I see text: "Active AML Alert" in: "cell_CDD_ContributionCheckName_1"
    And I see text: "0" in: "cell_CDD_ContributionScore_1"

    Examples:
      | user  | cType | value | status   |
      | admin |       | 100   | Active   |
      | admin |       | 0     | Inactive |