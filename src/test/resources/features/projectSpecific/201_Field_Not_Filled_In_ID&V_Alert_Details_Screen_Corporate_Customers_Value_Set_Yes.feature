#mvn clean verify -Dcucumber.filter.tags="@PRO_201_Field_Not_Filled_In_ID&V_Alert_Details_Screen_Corporate_Customers_Value_Set_Yes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_201_Field_Not_Filled_In_ID&V_Alert_Details_Screen_Corporate_Customers_Value_Set_Yes
@BHFSGEP-5956
@BHFSGEP-5957
@BHFSGEP-5958
@screenshot

Feature: Project Specific - 201 - Field is not filled in the ID&V alert details screen in case of corporate customers - Value set to 'Yes'

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Field is not filled in the ID&V alert details screen in case of corporate customers - Value set to 'Yes'
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "EIMBHFS_OtherCustAttributesPartition"
    And I select value: "<customerType>" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I select value: "<customer category>" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_SubjectDetAlertsHeadAlertstab"
    And I clear field Alert Identifier
    And I clear and enter with alertid: "IDV"
    And I click on link with text: "CDDIDV"
    Then I see text: "Biometric Consent Given" in: "pairLeft captionspan_CDDBHFS_IDV_BioConsent"
    And I see value: "<consent given>" in field: "pairRight fieldspan_CDDBHFS_IDV_BioConsent "

    Examples:
      | user  | customerType | customer category | id    | consent given |
      | admin | Corporate    | IDV-Review        | %IDV% |               |
      | admin | Corporate    | IDV-Review        | %No%  |               |
      | admin | Corporate    | IDV-Review        | %Na%  |               |