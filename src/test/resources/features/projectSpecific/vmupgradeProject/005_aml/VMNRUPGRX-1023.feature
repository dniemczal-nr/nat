#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-1023" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1023
@aml_regression
@aml_regression_set_01
@full_regression

Feature: [VMNRUPGRX-1023] Wizard Screen AML DAML Case creation failing

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Wizard Screen AML DAML Case creation failing
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I enter value: "test_case_tz" to text field with Id: "EIM_CreateCase_VM__EIM_NameCreateCase_VM"
    And I enter value: "test_case_tz" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I select value: "AML - DAML" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Continue"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I select value: "Commercial Business" from dropdown list with name: "VM_AML_REPORTING_SEGMENT"
    And I enter current date value to text field with id: "VMAML__CreateCaseStep2_v32_DAML__AML__DueDate_Edit_v32_DAML"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with the following texts
      | Assemble and View Case Information |
      | Case Details                       |
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I enter value: "test_case_tz2" to text field with Id: "EIM_CreateCase_VM__EIM_NameCreateCase_VM"
    And I enter value: "test_case_tz2" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Continue"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I enter current date value to text field with id: "VMAML__CreateCaseStep2_v32_SA__VMAML__DueDate_Edit_v32_SA"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with the following texts
      | Assemble and View Case Information |
      | Case Details                       |
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I enter value: "test_case_tz1" to text field with Id: "EIM_CreateCase_VM__EIM_NameCreateCase_VM"
    And I enter value: "test_case_tz1" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I select value: "AML - Legal Order" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Continue"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I select value: "Exhibit labels/authentication certificate" from dropdown list with name: "VM_AML_CASE_REASON"
    And I select value: "Account Monitoring Order" from dropdown list with name: "VM_AML_ORDER_TYPE"
    And I select value: "Adult Support and Protection (Scotland) Act 2007" from dropdown list with name: "VM_AML_LEGISLATION"
    And I select value: "No" from dropdown list with name: "VM_AML_DISCLOSURE_LINKED"
    And I enter current date value to text field with id: "VMAML__CreateCaseStep2_v32_LO__VMAML__DueDate_Edit_v32_LO"
    And I select value: "Excluded" from dropdown list with name: "VM_AML_REPORTING_SEGMENT"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with the following texts
      | Assemble and View Case Information |
      | Case Details                       |
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I enter value: "test_case_tz3" to text field with Id: "EIM_CreateCase_VM__EIM_NameCreateCase_VM"
    And I enter value: "test_case_tz3" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I select value: "AML - Manual SAR" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Continue"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I enter current date value to text field with id: "VMAML__CreateCaseStep2_v32_SAR__VMAML__DueDate_Edit_v32_SAR"
    And I select value: "Commercial Business" from dropdown list with name: "VM_AML_REPORTING_SEGMENT"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with the following texts
      | Assemble and View Case Information |
      | Case Details                       |
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I enter value: "test_case_tz4" to text field with Id: "EIM_CreateCase_VM__EIM_NameCreateCase_VM"
    And I enter value: "test_case_tz4" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I select value: "AML - DAML" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Continue"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I enter current date value to text field with id: "VMAML__CreateCaseStep2_v32_DAML__AML__DueDate_Edit_v32_DAML"
    And I select value: "Commercial Business" from dropdown list with name: "VM_AML_REPORTING_SEGMENT"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with the following texts
      | Assemble and View Case Information |
      | Case Details                       |

    Examples:
      | user  |
      | admin |

