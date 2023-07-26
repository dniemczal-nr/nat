#mvn clean verify -Dcucumber.filter.tags="@PRO_199_Visibility_BiometircConsentGiven_IDV_Section_PersonalCustomer_Value_Yes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@Smoke_Tests
@PRO_199_Visibility_BiometircConsentGiven_IDV_Section_PersonalCustomer_Value_Yes
@BHFSGEP-5938
@BHFSGEP-5954
@BHFSGEP-5955
@screenshot

Feature: Project Specific - 199 - Visibility of 'Biometirc Consent Given' in IDV section for Personal Customer - Value set to 'Yes'

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Visibility of 'Biometirc Consent Given' in IDV section for Personal Customer - Value set to 'Yes'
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
    And I click on link with text: "ID&V"
    Then I see text: "Biometric Consent Given" in: "pairLeft captionspan_EIMBHFS_IDV_BioConsent"
    And I see text: "<consent given>" in: "pairRight fieldspan_EIMBHFS_IDV_BioConsent "
    When I click element by id: "EIM_SubjectDetAlertsHeadAlertstab"
    And I clear field Alert Identifier
    And I clear and enter with alertid: "IDV"
    And I click on link with text: "CDDIDV"
    Then I see text: "Biometric Consent Given" in: "pairLeft captionspan_CDDBHFS_IDV_BioConsent"
    And I see text: "<consent given>" in: "pairRight fieldspan_CDDBHFS_IDV_BioConsent "

    Examples:
      | user  | customerType | customer category | id   | consent given |
      | admin | Personal     | IDV-Review        | %I%  | Yes           |
      | admin | Personal     | IDV-Review        | %No% | No            |
      | admin | Personal     | IDV-Review        | %Na% | N/A           |

