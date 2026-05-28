#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-2474 -Dheadless=false

@VMNRUPGRX-2474
@ncadisclosures_regression2
@ncadisclosures_regression_set_04
@full_regression

Feature: [VMNRUPGRX-2474] - Disclosure >> Subjects >> Other Party (Legal Entity) - LOV's which are listed under Association Reason drop-down, are showing from Other Party (Person)

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify values from drop-down menu at Other Party - Corporate
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click icon button with hint: "Link Customer To Case"
    And I select value: "Corporate" from dropdown list with name: "csr.CUSTOMER_TYPE_CODE"
    And I click button with label: "Search"
    And I select first available Customer on Customer Details Page
    And I click icon button with hint: "Link Customer To Case"
    And I select value: "Corporate" from dropdown list with name: "csr.CUSTOMER_TYPE_CODE"
    And I click button with label: "Search"
    And I click on element with XPath: "//th[contains(@class,'CUSTOMER_SOURCE_REF_ID')]"
    And I select first available Customer on Customer Details Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click icon button with hint: "Add Additional Subjects"
    And I ensure checkbox id "checkedRow3816_listrow0" is selected
    And I click button with label: "Select Checked Subjects"
    And I click the customer node for role "Other Party"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Accountant                | ASSOC_REASON        |
      | Beneficial Owner          | ASSOC_REASON        |
      | Board Member              | ASSOC_REASON        |
      | Business Associate        | ASSOC_REASON        |
      | Company Secretary         | ASSOC_REASON        |
      | Director                  | ASSOC_REASON        |
      | Employee                  | ASSOC_REASON        |
      | Employer                  | ASSOC_REASON        |
      | Financial Advisor         | ASSOC_REASON        |
      | Majority Shareholder      | ASSOC_REASON        |
      | Other                     | ASSOC_REASON        |
      | Parent Company            | ASSOC_REASON        |
      | Partner                   | ASSOC_REASON        |
      | Shareholder               | ASSOC_REASON        |
      | Sister Company            | ASSOC_REASON        |
      | Subsidiary                | ASSOC_REASON        |
      | Treasurer                 | ASSOC_REASON        |
      | Trustee                   | ASSOC_REASON        |
      | Ultimate Beneficial Owner | ASSOC_REASON        |

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify values from drop-down menu at Other Party - Personal
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I click icon button with hint: "Link Customer To Case"
    And I select value: "Personal" from dropdown list with name: "csr.CUSTOMER_TYPE_CODE"
    And I click button with label: "Search"
    And I select first available Customer on Customer Details Page
    And I click icon button with hint: "Link Customer To Case"
    And I select value: "Personal" from dropdown list with name: "csr.CUSTOMER_TYPE_CODE"
    And I click button with label: "Search"
    And I click on element with XPath: "//th[contains(@class,'CUSTOMER_SOURCE_REF_ID')]"
    And I select first available Customer on Customer Details Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click icon button with hint: "Add Additional Subjects"
    And I ensure checkbox id "checkedRow3816_listrow0" is selected
    And I click button with label: "Select Checked Subjects"
    And I click the customer node for role "Other Party"
    Then I see following values in dropdown field
      | VALUE       | DROPDOWN FIELD NAME |
      | Area        | ASSOC_REASON        |
      | Brother     | ASSOC_REASON        |
      | Co-habits   | ASSOC_REASON        |
      | Daughter    | ASSOC_REASON        |
      | Divorced    | ASSOC_REASON        |
      | Father      | ASSOC_REASON        |
      | Married     | ASSOC_REASON        |
      | Mother      | ASSOC_REASON        |
      | Operational | ASSOC_REASON        |
      | Owns        | ASSOC_REASON        |
      | Rents       | ASSOC_REASON        |
      | Separated   | ASSOC_REASON        |
      | Shares      | ASSOC_REASON        |
      | Sister      | ASSOC_REASON        |
      | Son         | ASSOC_REASON        |

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
