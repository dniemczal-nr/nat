#mvn clean verify -Dcucumber.filter.tags="@PRO_191_Partner_Risk_Rating_Manual_Override" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_191_Partner_Risk_Rating_Manual_Override
@BHFSGEP-5791
@screenshot

Feature: Project Specific - 191 - Partner risk rating manual override (CDD Manual Risk Adjustment) - range (-2410;200)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Partner risk rating manual override (CDD Manual Risk Adjustment) - range (-2410;200)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "EIMBHFS_OtherCustAttributesPartition"
    And I select value: "<customerType>" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click on link with text: "CDD Risk"
    And I click element by text: "Adjust Risk"
    And I enter value: "<cfg 10059>" to text field with Id: "CDDBHFS__ManuallyAdjustCustomerRiskPopUp__CDDBHFS__ExternalInformationScoreContribution"
    And I enter value: "test" to text field with Id: "CDDBHFS__ManuallyAdjustCustomerRiskPopUp__CDDBHFS_Comments"
    And I click element by text: "Save"
    Then I see notification text: "There were validation errors" in: "ab-notification error"
    When I click element by text: "Adjust Risk"
    And I enter value: "<success>" to text field with Id: "CDDBHFS__ManuallyAdjustCustomerRiskPopUp__CDDBHFS__ExternalInformationScoreContribution"
    And I enter value: "test" to text field with Id: "CDDBHFS__ManuallyAdjustCustomerRiskPopUp__CDDBHFS_Comments"
    And I click element by text: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click element by text: "Adjust Risk"
    And I enter value: "<negative>" to text field with Id: "CDDBHFS__ManuallyAdjustCustomerRiskPopUp__CDDBHFS__ExternalInformationScoreContribution"
    And I enter value: "test" to text field with Id: "CDDBHFS__ManuallyAdjustCustomerRiskPopUp__CDDBHFS_Comments"
    And I click element by text: "Save"
    Then I see notification text: "CDD Risk Score score cannot be negative" in: "ab-notification warning"
    When I click element by text: "Adjust Risk"
    And I enter value: "<zero>" to text field with Id: "CDDBHFS__ManuallyAdjustCustomerRiskPopUp__CDDBHFS__ExternalInformationScoreContribution"
    And I enter value: "test" to text field with Id: "CDDBHFS__ManuallyAdjustCustomerRiskPopUp__CDDBHFS_Comments"
    And I click element by text: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"

    Examples:
      | user         | customerType | id   | cfg 10059 | success | negative | zero |
#      | cdd-test3-l5 | Personal     | %0%  | 560       | -240    | -580     | -500 |
      | cdd-test3-l5 | Corporate    | ACN% | 560       | -60     | -240     | -60  |