#mvn clean verify -Dcucumber.filter.tags="@PRO_274_Verifying_Investigation_Outcome_Aligns_With_KYC_CDD_Risk_Factors"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_274_Verifying_Investigation_Outcome_Aligns_With_KYC_CDD_Risk_Factors
@BHFSGEP-7088
@screenshot

Feature: Project Specific - 274 - Verifying the investigation outcome aligns with KYC/CDD Risk Factors - Existing batch customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verifying the investigation outcome aligns with KYC/CDD Risk Factors - Existing batch customer
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "CDD Risk"
    When I click on link with text: "CDD Risk"
    Then I see text: "Adverse Media Risk" in: "cell_CDD_ContributionCheckName_1"
    When I click element by text: "Adjust Risk"
    And I enter value: "test" to text field with Id: "CDDBHFS__ManuallyAdjustCustomerRiskPopUp__CDDBHFS_Comments"
    And I click element by text: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click element with label: "Rescore"
    And I enter value: "test" to text field with Id: "CDD_RescoreCustomerPopUp__CDD_Comments"
    And I click element with label: "Submit"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click element with label: "[Alt+R] Refresh"
    Then I see value: "High" in cell: "3" in row: "1" in section id: "sectionContent-section3981"
    When I click element by id: "back"
    Then I see text: "High" in: "pairRight fieldspan_EIMBHFS_CustomerCDDRisk  platformRedBackground"

    Examples:
      | user  | id                   |
      | admin | BAE_CUST_6992_QA_004 |