#mvn clean verify -Dcucumber.filter.tags="@PRO_200_Visibility_BiometircConsentGiven_IDV_Section_PersonalCustomer_Value_Abc" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_200_Visibility_BiometircConsentGiven_IDV_Section_PersonalCustomer_Value_Abc
@BHFSGEP-5964
@screenshot

Feature: Project Specific - 200 - Visibility of 'Biometirc Consent Given' in IDV section for Personal Customer - Value set to 'ABC'

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Visibility of 'Biometirc Consent Given' in IDV section for Personal Customer - Value set to 'ABC'
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "EIMBHFS_OtherCustAttributesPartition"
    And I select value: "<customerType>" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I select value: "<customer category>" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click element by id: "Search"
    Then I see text: "No records found" in: "dataTables_empty"

    Examples:
      | user  | customerType | customer category | id    |
      | admin | Personal     | IDV-Review        | %ABC% | 


