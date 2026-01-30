#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-5571" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-5571
@2.9_regression
@full_regression
@ncadisclosures_regression

Feature: [VMNRUPGRX-5571] Case Search - Supplementary Attributes: (2) Glossary Codes

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify functionality of Glossary Codes
    When I log into NetReveal as "<user>"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I am getting Case ID from main content on Case Details Page
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Reasons')]"
    And I click on tab with label: "Add Glossary"
    And I ensure checkbox id "checkedRow4008_listrow0" is selected
    And I click button with label: "Add Selected Glossary Codes"
    And I remember value at "//input[@id='checkedRow4008_listrow0']" and store it as "GlossaryCode"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I click on element with XPath: "//*[@id='VMEIM_SearchCase__VMEIM_SearchCreatedDate__FROM']"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I expand section with id: "VMEIM_SearchOtherAttributes"
    And I click on element with XPath: "//*[@id='VMEIM_SearchCase__NCA_GLOSSARY_CODES']"
    And I click on element with XPath: "//*[@value='XXCVDXX']"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value   |
      | Case ID | $caseId |
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I enter remembered case id value into the field with id "DISC_VM_SearchDisclosuresSearchDisclosures_1__DISC_SearchDisclosuresCaseId_1"
    And I expand section with id: "DISC_SearchDiscSupplementaryRegion_1"
    And I click on element with XPath: "//*[@id='DISC_VM_SearchDisclosuresSearchDisclosures_1__GLOSSARY_CODE']"
    And I click on element with XPath: "//*[@value='XXCVDXX']"
    And I click button with label: "Search"
    And I get table with name "DISC_VM_SearchDisclosuresSearchDisclosuresMatching_1_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value   |
      | Case ID | $caseId |
    When I click element by id: "hrefDISC_VM_SearchDisclosuresSearchDisclosuresMatching_1__DISC_Search_Matching_ActionCode_1_1__0"
    And I click button with label: "Delete"
    And I click button with label: "Confirm"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I click on element with XPath: "//*[@id='VMEIM_SearchCase__VMEIM_SearchCreatedDate__FROM']"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I expand section with id: "VMEIM_SearchOtherAttributes"
    And I click on element with XPath: "//*[@id='VMEIM_SearchCase__NCA_GLOSSARY_CODES']"
    And I click on element with XPath: "//*[@value='XXCVDXX']"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the absence of values in the table
      | field   | value   |
      | Case ID | $caseId |
    When I select first value from dropdown list with id: "VMEIM_SearchCase__NCA_GLOSSARY_CODES"
    And I enter remembered case id value into the field with id "VMEIM_SearchCase__VM_EIM_SearchCaseIdentifier"
    And I click button with label: "Search"
    And I select the first available case on All Cases Page
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//a[contains(normalize-space(.),'Reasons')]"
    And I click on tab with label: "Add Glossary"
    And I ensure checkbox id "checkedRow4008_listrow0" is selected
    And I click button with label: "Add Selected Glossary Codes"
    And I remember value at "//input[@id='checkedRow4008_listrow0']" and store it as "GlossaryCode1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I click on element with XPath: "//*[@id='VMEIM_SearchCase__VMEIM_SearchCreatedDate__FROM']"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I expand section with id: "VMEIM_SearchOtherAttributes"
    And I click on element with XPath: "//*[@id='VMEIM_SearchCase__NCA_GLOSSARY_CODES']"
    And I click on element with XPath: "//*[@value='XXCVDXX']"
    And I click button with label: "Search"
    And I get table with name "VM_EIM_ListCaseSearchResults_2_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value   |
      | Case ID | $caseId |
    And I logout

    Examples:
      | user                |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_inv        |
      | test_lpe_supr       |
      | test_lpe_snrinv     |



