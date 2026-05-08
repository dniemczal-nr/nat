#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-4820" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-4820
@aml_regression
@aml_regression_set_03
@full_regression

Feature: [VMNRUPGRX-4820] - Restrictions in Progress incorrect status name

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Restrictions in Progress status name at Key Actions
    When I log into NetReveal as "<user>"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM customers WHERE CUSTOMER_SEGMENT_1 = 'Personal' AND ORGUNIT_CODE = 'SHA' |
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateLegalOrderCaseOneClick_CA440EIM_Toolbar_Item_1684_button22']"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_LO__VMAML__CaseName_Edit_v32_LO"
    And I enter value: "NAT - AB Testing" to text field with Id: "VMAML_CaseDetails_LO__VMAML__CaseDescription_SpellCheck_Edit_v32_LO"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_LO__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_LO__VM_AML_ORDER_TYPE"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_LO__VM_AML_LEGISLATION"
    And I select a random value from the dropdown with id "VMAML_CaseDetails_LO__VM_AML_DISCLOSURE_LINKED"
    And I click button with label: "Update Case Details"
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click element by id: "EIM_AssociatedCustomersEIM_AssociatedCustomers_btnLink13"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM__SearchCustomer_Search__VMEIM_SearchCustomer_CustomerSourceRefID"]"
    And I click button with label: "Search"
    And I select first available Customer on Customer Details Page
    And I hove over Key Actions button
    And I select key action type: "Restrain Assets"
    Then I assert that Case status is "Restriction in Progress" on Case Details Page
    And I click element with label: "Audit"
    And I get table with name "EIM_CaseAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field     | value                   |
      | Action    | Restrain Assets         |
      | To Status | Restriction in Progress |

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify Restrictions in Progress status name at CDD Risk Score History
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID FROM customers WHERE CUSTOMER_SEGMENT_1 = 'Personal' AND ORGUNIT_CODE = 'SHA' |
    And I enter the remembered customerId into the field with xpath "//*[@id="VMEIM_SearchCustomer__VMEIM_SearchCustomerSourceRefId"]"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "VMCDD_CustRiskHeadtab"
    And I click button with label: "Rescore"
    And I enter value: "NAT - AB Testing" to text field with Id: "CDD_RescoreCustomerPopUp__CDD_Comments"
    And I click button with label: "Submit"
    And I wait here for: "10" seconds
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    And I click on element with XPath: "//table[@id='VMCDD_CDDScoreHistory_listTable']//tr[1]//a[@title='Contributions: View']"
    And I click on element with XPath: "//a[@id='CDD_CDDScoreContributionList_1_sort0']"
    And I wait here for: "1" seconds
    Then I see value: "Restriction in Progress" in element with xpath: "//table[@id='CDD_CDDScoreContributionList_1_listTable']//tr[2]/td[3]//span"

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |

  Scenario Outline: Verify Restrictions in Progress status name in Application Parameters
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Application Builder->Application Parameters"
    And I enter value: "Case_Statuses_Active" to text field with Id: "sys_application_parameters_filter_section__sys_application_parameter_name_field"
    And I click button with label: "Filter"
    And I click on element with XPath: "//a[@id='sys_application_parameters_list_section_sort1']"
    And I get table with name "sys_application_parameters_list_section_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                                                                                                     |
      | Description     | All Active Case statuses - used in case search filters for active cases. Status : Restriction in Progress |

    Examples:
      | user  |
      | admin |
