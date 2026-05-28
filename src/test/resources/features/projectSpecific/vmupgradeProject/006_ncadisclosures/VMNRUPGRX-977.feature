#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-977" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-977
@ncadisclosures_regression2
@ncadisclosures_regression_set_04
@full_regression

Feature: [VMNRUPGRX-977] 12.AML Suspicious Activity Investigations->12.6 Creating AML Manual SAR Cases

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Creating AML Manual SAR Cases
    When I log into NetReveal as "<user>"
    And I wait here for: "4" seconds
    And I hove over element with title: "Create New Case"
    And I click button with label: "EIM_buttonSection_14VM_AML_CreateSARCaseOneClick_CA440EIM_Toolbar_Item_1684_button23"
    Then I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab |
      | VMAML_CaseDetails_SARtab                      |
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    Then I assert that I can see any element with the following ids
      | EIM_CreateCase_VM__EIM_NameCreateCase_VM        |
      | EIM_CreateCase_VM__EIM_AlternateIdentifier_VM   |
      | EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM |
      | EIM_CreateCase_VM__DOMAIN_ID                    |
      | EIM_CreateCase_VM__ORGANIZATION_UNIT            |
      | null_spanicon                                   |
      | Continue                                        |
    #5
    And I enter value: "tz-sar-case-create" to text field with Id: "EIM_CreateCase_VM__EIM_NameCreateCase_VM"
    And I enter value: "tz-sar-case-create" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I select value: "AML - Manual SAR" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I enter value: "test123" to text field with Id: "EIM_CreateCase_VM__EIM_AlternateIdentifier_VM"
    And I click button with label: "Continue"
    #6
    Then I assert that field with id "VMAML__CreateCaseStep2_v32_SAR__VMAML__CaseName_Edit_v32_SAR" is mandatory
    And I assert that field with id "VMAML__CreateCaseStep2_v32_SAR__AML__CaseDescription_Edit_v32_SAR" is mandatory
    And I assert that field with id "VMAML__CreateCaseStep2_v32_SAR__CASE_RISK" is mandatory
    And I assert that field with id "VMAML__CreateCaseStep2_v32_SAR__VMAML__DueDate_Edit_v32_SAR" is mandatory
    And I assert that field with id "VMAML__CreateCaseStep2_v32_SAR__VM_AML_REPORTING_SEGMENT" is mandatory
    And I assert that I can see any element with the following ids
      | VMAML__CreateCaseStep2_v32_SAR__AML__CaseAlternativeIdentifier_RO_v32_SAR |
      | VMAML__CreateCaseStep2_v32_SAR__VM_AML_CASE_REASON                        |
      | VMAML__CreateCaseStep2_v32_SAR__VMAML_Q6_Code_SAR                         |
      | VMAML__CreateCaseStep2_v32_SAR__VMAML_ReportingLocation_SAR               |
      | VMAML__CreateCaseStep2_v32_SAR__VM_AML_TYPE_OF_SAR                        |
      | VMAML__CreateCaseStep2_v32_SAR__VM_AML_RAG_STATUS                         |
      | VMAML__CreateCaseStep2_v32_SAR__VMAML_ReportingMemberofStaff_SAR          |
      | null_spanicon                                                             |
      | Save                                                                      |
    And I assert that I can see any element with the following texts
      | Type/Sub-Type     |
      | Organization Unit |
      | Linked To         |
      | Assigned To       |
    #7
    When I enter value: "tz-case-create-modify" to text field with Id: "VMAML__CreateCaseStep2_v32_SAR__VMAML__CaseName_Edit_v32_SAR"
    And I enter value: "tz-case-create-modify" to text field with Id: "VMAML__CreateCaseStep2_v32_SAR__AML__CaseDescription_Edit_v32_SAR"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_SAR__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_SAR__VM_AML_CASE_REASON"
    And I enter date value with offset 10 days to text field with id: "VMAML__CreateCaseStep2_v32_SAR__VMAML__DueDate_Edit_v32_SAR"
    And I enter value: "test12345" to text field with Id: "VMAML__CreateCaseStep2_v32_SAR__AML__CaseAlternativeIdentifier_RO_v32_SAR"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab |
      | VMAML_CaseDetails_SARtab                      |
    #8
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Generic" screen on All Alerts Page
    When I enter value: "%a%" to text field with Id: "VMEIM_AlertsSearch__VMEIM_SearchAlertId"
    And I enter value: "01/01/2015" to text field with Id: "VMEIM_AlertsSearch__VMEIM_SearchAlertCreatedBetween__FROM"
    Then I assert that field "VMEIM__AllAlerts_SupplementaryAttributes" is expanded
    When I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I click on select checkbox in row: "1" in table id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I hove over element with title: "Link alert(s) to a new case"
    And I click button with label: "VMEIM_AlertsSearchResultsVM_AML_SAR_MyAlertCreateNewCaseLinkAlertOneClick_AL368EIM_Nutto_MyAlertCreateNewCaseLinkAlert_323"
    #9
    Then I assert that I can see any element with the following ids
      | EIM_ReasonAndCommentEdittab           |
      | EIM_ReasonAndCommentEdit__REASON_CODE |
      | EIM_ReasonAndCommentEdit__EIM_Comment |
      | null_spanicon                         |
      | Save                                  |
    And I assert that I can see any element with the following texts
      | Link to New Case (Mass Action) |
#10
    When I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test123" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab |
      | VMAML_CaseDetails_SARtab                      |
    #11
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I hover over element using xpath: "//*[@id='VMEIM_MyCasesEIM_CreateCase9']" and click element using xpath: "//*[@id='VMEIM_MyCasesVM_AML_CreateSARCaseOneClick_CA440EIM_CreateCase23']"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab |
      | VMAML_CaseDetails_SARtab                      |
    #12
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I enter value: "%a%" to text field with Id: "VMEIM_SearchAssociatedParties__EIM_SearchAssociatedPartyName"
    And I click button with label: "Search"
    And I click on select checkbox in row: "1" in table id: "VMEIM_ListAssociatedPartiesMatching_interactiveListTable"
    And I click element by id: "VMEIM_ListAssociatedPartiesMatchingEIM_AssociatedParty_CreateCase2"
    #13
    Then I assert that I can see any element with the following ids
      | EIM_CreateCase_VMtab                            |
      | EIM_CreateCase_VM__EIM_NameCreateCase_VM        |
      | EIM_CreateCase_VM__EIM_AlternateIdentifier_VM   |
      | EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM |
      | EIM_CreateCase_VM__DOMAIN_ID                    |
      | EIM_CreateCase_VM__ORGANIZATION_UNIT            |
      | null_spanicon                                   |
      | Continue                                        |
    And I assert that field with id "EIM_CreateCase_VM__EIM_NameCreateCase_VM" is mandatory
    And I assert that field with id "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM" is mandatory
    And I assert that field with id "EIM_CreateCase_VM__DOMAIN_ID" is mandatory
    And I assert that field with id "EIM_CreateCase_VM__ORGANIZATION_UNIT" is mandatory
    When I enter value: "tz-case-sar-create-subject" to text field with Id: "EIM_CreateCase_VM__EIM_NameCreateCase_VM"
    And I enter value: "tz-case-sar-create-subject" to text field with Id: "EIM_CreateCase_VM__EIM_DescriptionCreateCase_VM"
    And I select value: "AML - Manual SAR" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_UNIT"
    And I enter value: "test123" to text field with Id: "EIM_CreateCase_VM__EIM_AlternateIdentifier_VM"
    And I click button with label: "Continue"
    Then I assert that field with id "VMAML__CreateCaseStep2_v32_SAR__VMAML__CaseName_Edit_v32_SAR" is mandatory
    And I assert that field with id "VMAML__CreateCaseStep2_v32_SAR__AML__CaseDescription_Edit_v32_SAR" is mandatory
    And I assert that field with id "VMAML__CreateCaseStep2_v32_SAR__CASE_RISK" is mandatory
    And I assert that field with id "VMAML__CreateCaseStep2_v32_SAR__VMAML__DueDate_Edit_v32_SAR" is mandatory
    And I assert that field with id "VMAML__CreateCaseStep2_v32_SAR__VM_AML_REPORTING_SEGMENT" is mandatory
    And I assert that I can see any element with the following ids
      | VMAML__CreateCaseStep2_v32_SAR__AML__CaseAlternativeIdentifier_RO_v32_SAR |
      | VMAML__CreateCaseStep2_v32_SAR__VM_AML_CASE_REASON                        |
      | VMAML__CreateCaseStep2_v32_SAR__VMAML_Q6_Code_SAR                         |
      | VMAML__CreateCaseStep2_v32_SAR__VMAML_ReportingLocation_SAR               |
      | VMAML__CreateCaseStep2_v32_SAR__VM_AML_TYPE_OF_SAR                        |
      | VMAML__CreateCaseStep2_v32_SAR__VM_AML_RAG_STATUS                         |
      | VMAML__CreateCaseStep2_v32_SAR__VMAML_ReportingMemberofStaff_SAR          |
      | null_spanicon                                                             |
      | Save                                                                      |
    And I assert that I can see any element with the following texts
      | Type/Sub-Type     |
      | Organization Unit |
      | Linked To         |
      | Assigned To       |
    When I enter value: "tz-case-sar-create-modify" to text field with Id: "VMAML__CreateCaseStep2_v32_SAR__VMAML__CaseName_Edit_v32_SAR"
    And I enter value: "tz-case-sar-create-modify" to text field with Id: "VMAML__CreateCaseStep2_v32_SAR__AML__CaseDescription_Edit_v32_SAR"
    And I select value: "High" from dropdown list with name: "CASE_RISK"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_SAR__VM_AML_REPORTING_SEGMENT"
    And I select a random value from the dropdown with id "VMAML__CreateCaseStep2_v32_SAR__VM_AML_CASE_REASON"
    And I enter date value with offset 10 days to text field with id: "VMAML__CreateCaseStep2_v32_SAR__VMAML__DueDate_Edit_v32_SAR"
    And I enter value: "test12345" to text field with Id: "VMAML__CreateCaseStep2_v32_SAR__AML__CaseAlternativeIdentifier_RO_v32_SAR"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab |
      | VMAML_CaseDetails_SARtab                      |
        #14
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I enter value: "%a%" to text field with Id: "VMEIM_SearchAssociatedParties__EIM_SearchAssociatedPartyName"
    And I click button with label: "Search"
    And I click on element with XPath: "(//table//tbody/tr[1]//a[contains(@title,'Name')])[1]"
    And I hover over element using xpath: "//*[@id='VMEIM_AssociatedPartySummary_CasesEIM_AssociatedPartyCase_CreateCaseLink1']" and click element using xpath: "//*[@id='VMEIM_AssociatedPartySummary_CasesVM_AML_SAR_AssociatedPartyCase_CreateCaseLinkOneClick_AP095EIM_AssociatedPartyCase_CreateCaseLink23']"
    And I wait here for: "3" seconds
    Then I assert that I can see any element with the following ids
      | EIM_ViewAssembleCaseInformationCaseDetailstab |
      | VMAML_CaseDetails_SARtab                      |
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_supr   |
      | test_lpe_snrinv |
