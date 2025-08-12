#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3150" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3150
@aml_regression
@full_regression

Feature: [VMNRUPGRX-3150] - SAR count and CTR count is blank in customers screen but it is coming as zero in Alerting subjects screen

  Background:
    Given I open NetReveal Environment

#  Scenario Outline: Verify SAR and CTR count at Corporate Customer Details screen
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I execute the following query and get a customer id
#      | SELECT c.CUSTOMER_SOURCE_REF_ID FROM CUSTOMER_DYNAMIC cd JOIN customers c ON cd.CUSTOMER_ID = c.CUSTOMER_ID WHERE cd.CTR_ALERT_COUNT IS NULL AND cd.DISCLOSURE_COUNT IS NULL AND c.CUSTOMER_TYPE_CODE = 'C' |
#    And I open menu item: "Back Office->Subjects->Customers"
#    And I enter the remembered customerId into the field with xpath "//input[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
#    And I click button with label: "Search"
#    And I select the first available Customer on Customers Page
#    And I expand section with id: "EIM_BioSummary_GeneralRiskFactorsDivider_1"
#    Then I see text: "0" in element with XPath: "//span[contains(@class,'fieldspan_EIM_BioSummary_SARCount_1')]//span[@class='ab-value ab-read-only ab-number-field']"
#    And I see text: "0" in element with XPath: "//span[contains(@class,'fieldspan_EIM_BioSummary_CTRCount_1')]//span[contains(@class,'ab-value')]"
#
#    Examples:
#      | user                |
#      | test_lpe_inv        |
#      | test_lpe_mgr        |
#      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#      | test_lpe_supr       |
#      | test_lpe_snrinv     |

  Scenario Outline: Verify SAR and CTR count at Personal Customer Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I execute the following query and get a customer id
      | SELECT c.CUSTOMER_SOURCE_REF_ID FROM CUSTOMER_DYNAMIC cd JOIN customers c ON cd.CUSTOMER_ID = c.CUSTOMER_ID WHERE cd.CTR_ALERT_COUNT IS NULL AND cd.DISCLOSURE_COUNT IS NULL AND c.CUSTOMER_TYPE_CODE = 'P' |
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//input[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I expand section with id: "EIM_BioSummary_GeneralRiskFactorsDivider_6"
    Then I see text: "0" in element with XPath: "//span[contains(@class,'fieldspan_EIM_BioSummary_SARCount_6')]//span[@class='ab-value ab-read-only ab-number-field']"
    And I see text: "0" in element with XPath: "//span[contains(@class,'fieldspan_EIM_BioSummary_CTRCount_6')]//span[contains(@class,'ab-value')]"

    Examples:
      | user                |
      | test_lpe_inv        |
#      | test_lpe_mgr        |
#      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#      | test_lpe_supr       |
#      | test_lpe_snrinv     |