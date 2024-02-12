#mvn clean verify -Dcucumber.filter.tags="@PRO_316_WLM_S&P_Alerts_Subject_Prospect_Should_Have_Alert_Tag_As_CA"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_316_WLM_S&P_Alerts_Subject_Prospect_Should_Have_Alert_Tag_As_CA
@BHFSGEP-3539
@screenshot

Feature: Project Specific - 316 - WLM S&P alerts whose subject is a Prospect should have Alert_ Tag as a 'CA'

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM S&P alerts whose subject is a Prospect should have Alert_ Tag as a 'CA'
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see text: "Prospect" in: "pairRight fieldspan_EIMBHFS_CustomerCategoryDesc "
    When I click on link with text: "Alerts"
    And I clear field Alert Identifier
    And I clear and enter with alertid: "<wlm id>"
    Then I see text: "Sanctions & PEP" in: " DOMAIN_CODE"

    Examples:
      | user  | id                       | wlm id                |
      | admin | 001-GT_BULK_TESTINGMS-MS | WSR220401000000135797 |