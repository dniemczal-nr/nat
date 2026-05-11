#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-2876" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-2876
@aml_regression
@aml_regression_set_02
@full_regression

Feature: [VMNRUPGRX-2876] On Change case type step 2 screen, field 'Linked To' is displaying which is not expected for this screen.

  Background: Check if 'Linked To' field is displayed on Change case type step 2 screen
    Given I open NetReveal Environment

  Scenario Outline:
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I enter value: "changing type tz" to text field with Id: "EIM_CreateCase_VM__EIM_NameCreateCase_VM"
    And I enter value: "changing type tz" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I select value: "AML - DAML" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Continue"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I select date "5" days from now for field: "VMAML__CreateCaseStep2_v32_DAML__AML__DueDate_Edit_v32_DAML"
    And I select value: "Commercial Business" from dropdown list with name: "VM_AML_REPORTING_SEGMENT"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click button with label: "Change Case Type"
    And I enter value: "test2" to text field with Id: "EIM_ChangeCseType__EIM_ChangeTypeDescriptionCreateCase"
    And I select value: "AML - DAML" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Continue"
    Then I see text: "VMAML__iChangeCaseTypeStep2_v32_DAML" in element with XPath: "//*[@id='screenId']/a"
    But I assert that I cannot see any element with the following texts
      | Linked to |
    When I click on element with XPath: "//div[@id='bottomButtons-VMAML__CreateCaseStep2_v32_DAML_1']//a[span[text()='Cancel']]"
    Then I assert that I can see any element with the following texts
      | Assemble and View Case Information |
    When I click button with label: "Change Case Type"
    And I enter value: "test3" to text field with Id: "EIM_ChangeCseType__EIM_ChangeTypeDescriptionCreateCase"
    And I select value: "AML - Legal Order" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Continue"
    Then I see text: "VMAML__iChangeCaseTypeStep2_v32_LO" in element with XPath: "//*[@id='screenId']/a"
    But I assert that I cannot see any element with the specific defined texts
      | Linked to |
    When I click on element with XPath: "//div[@id='bottomButtons-VMAML__CreateCaseStep2_v32_LO_1']//a[span[text()='Cancel']]"
    Then I assert that I can see any element with the following texts
      | Assemble and View Case Information |
    When I click button with label: "Change Case Type"
    And I enter value: "test4" to text field with Id: "EIM_ChangeCseType__EIM_ChangeTypeDescriptionCreateCase"
    And I select value: "AML - Manual SAR" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Continue"
    Then I see text: "VMAML__iChangeCaseTypeStep2_v32_SAR" in element with XPath: "//*[@id='screenId']/a"
    But I assert that I cannot see any element with the following texts
      | Linked to |
    When I click on element with XPath: "//div[@id='bottomButtons-VMAML__CaseChangeTypeStep2_v32_SAR']//a[span[text()='Cancel']]"
    Then I assert that I can see any element with the following texts
      | Assemble and View Case Information |
    When I click button with label: "Change Case Type"
    And I enter value: "test5" to text field with Id: "EIM_ChangeCseType__EIM_ChangeTypeDescriptionCreateCase"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Continue"
    Then I see text: "VMAML__iChangeCaseTypeStep2_v32_SA" in element with XPath: "//*[@id='screenId']/a"
    But I assert that I cannot see any element with the following texts
      | Linked to |
    When I click on element with XPath: "//div[@id='bottomButtons-VMAML__CreateCaseStep2_v32_SA_1']//a[span[text()='Cancel']]"
    Then I assert that I can see any element with the following texts
      | Assemble and View Case Information |
    When I click button with label: "Change Case Type"
    And I enter value: "test6" to text field with Id: "EIM_ChangeCseType__EIM_ChangeTypeDescriptionCreateCase"
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Continue"
    Then I see text: "CDD__iCddTlCaseChangeTypeStep2_1" in element with XPath: "//*[@id='screenId']/a"
    But I assert that I cannot see any element with the following texts
      | Linked to |
    When I click on element with XPath: "//div[@id='bottomButtons-VMCDD_ChangeCaseTypeODDStep2']//a[span[text()='Cancel']]"
    Then I assert that I can see any element with the following texts
      | Assemble and View Case Information |

    Examples:
      | user  |
      | admin |
