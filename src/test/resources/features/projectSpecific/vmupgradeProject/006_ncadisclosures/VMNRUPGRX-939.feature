#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-939" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-939
@ncadisclosures_regression2
@ncadisclosures_regression_set_02
@full_regression

Feature: [VMNRUPGRX-939] 2 New NCA Disclosure ->2.4.2 Reasons Section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Reason Section in NCA Disclosure checking
    When I log into NetReveal as "<user>"
    And I wait here for: "4" seconds
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_14EIM_Toolbar_Item_1684_button20']" and click element using xpath: "//*[@id='EIM_buttonSection_14VM_AML_CreateDAMLCaseOneClick_CA440EIM_Toolbar_Item_1684_button21']"
    And I hover over element using xpath: "//*[@id='EIM_buttonSection_1EIM_Toolbar_Item_1686_button30']" and click element using xpath: "//*[@id='EIM_buttonSection_1AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20']"
    And I hove over Key Actions button
    And I select key action type: "Link to Current Case"
    And I click radio button with label: "Go to case details"
    And I add and save comment on the Reason and Comment page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    And I click button with label: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnNarrative5"
    And I enter value: "test-tz" to text field with Id: "EIM_Narrative__EIM_CaseNarrative"
    And I click button with label: "EIM_NarrativeEIM_UpdateNarrative10"
    And I hove over Key Actions button
    And I select key action type: "Create NCA Disclosure"
    And I select a random value from the dropdown with id "DISC_CreateDisclosure__MAIN_CUSTOMER_ID"
    And I click button with label: "Confirm"
    And I click on element with XPath: "//div[@id='outerSectionDISC_RepDetailsAndReason']//span[contains(@class,'minMaxButton')]"
    And I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    Then I assert that I can see any element with the following ids
      | DISC_VM_ReportingDetails_EditReasontab                                             |
      | DISC_VM_step4_AddGlossarytab                                                       |
      | DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative                  |
      | DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion |
      | DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary        |
      | DISC_VM_ReportingDetails_EditReasonDISC_VM_EditReason_AppendNarrative3             |
    And I assert that I can see any element with the following texts
      | Case Narrative |
    #5
    And I assert that field with id "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative" is mandatory
    And I assert that field with id "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion" is mandatory
    When I enter value: "" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-10021 - Reasons for Suspicion is mandatory."
    And I should see message: "CFG-10021 - Summary Reason for Suspicion is mandatory."
    And I ensure that value in field with id "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative" is empty
    And I ensure that value in field with id "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion" is empty
    And I assert that the text color of element with XPath "//*[@id='sectionContent-section3780']/table/tbody/tr[2]/td[1]/span[2]/span" is "rgba(216, 31, 42, 1)"
    When I enter random text with size 8000 to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter random text with size 200 to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter random text with size 200 to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that the text color of element with XPath "//*[@id='sectionContent-section3780']/table/tbody/tr[2]/td[1]/span[2]/span" is "rgba(74, 77, 78, 1)"
    #7
    When I enter value: "test1" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "test1" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "test1" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "Validate and Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that value at "//*[@id='DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative']" equals "test1"
    And I assert that value at "//*[@id='DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion']" equals "test1"
    And I assert that value at "//*[@id='DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary']" equals "test1"
    And I assert that the text color of element with XPath "//*[@id='sectionContent-section3780']/table/tbody/tr[2]/td[1]/span[2]/span" is "rgba(74, 77, 78, 1)"
    #8
    When I enter value: "test2" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "test2" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "test2" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "DISC_VM_ReportingDetails_EditReasonDISC_VM_EditReason_AppendNarrative3"
    Then I should see message: "CFG-20009 - Workflow action completed."
    #9
    When I enter value: "test3" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReason_Narrative"
    And I enter value: "test3" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_SummaryReasonForSuspicion"
    And I enter value: "test3" to text field with Id: "DISC_VM_ReportingDetails_EditReason__DISC_VM_EditReasons_TransactionSummary"
    And I click button with label: "DISC_VM_ReportingDetails_EditReasonDISC_VM_Cancel1"
    Then I assert that I can see any element with the following ids
      | DISC_ValidatingAndSubmittingFormtab |
    And I assert that the text color of element with XPath "//*[@id='sectionContent-section3780']/table/tbody/tr[2]/td[1]/span[2]/span" is "rgba(74, 77, 78, 1)"
    #10
    When I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I click element by id: "DISC_VM_step4_AddGlossarytab"
    Then I assert that I can see any element with the following ids
      | allboxId_DISC_VM_step4_AddGlossary                         |
      | DISC_VM_step4_AddGlossaryDISC_VM_Cancel1                   |
      | DISC_VM_step4_AddGlossaryDISC_VM_AddSelectedGlossaryCodes2 |
    And I assert that I can see any element with the following texts
      | Glossary Code |
      | Description   |
    #11
    And I ensure checkbox id "allboxId_DISC_VM_step4_AddGlossary" is selected
    When I click button with label: "DISC_VM_step4_AddGlossaryDISC_VM_Cancel1"
    Then I assert that I can see any element with the following ids
      | DISC_ValidatingAndSubmittingFormtab |
    And I assert that the text color of element with XPath "//*[@id='sectionContent-section3780']/table/tbody/tr[2]/td[1]/span[2]/span" is "rgba(74, 77, 78, 1)"
    #12
    When I click on element with XPath: "//a[normalize-space(text())='Reasons']"
    And I click element by id: "DISC_VM_step4_AddGlossarytab"
    And I click on checkbox with id: "DISC_VM_step4_AddGlossaryrow2"
    And I click button with label: "DISC_VM_step4_AddGlossaryDISC_VM_AddSelectedGlossaryCodes2"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I click element by id: "DISC_VM_step4_AddGlossarytab"
    And I click on checkbox with id: "DISC_VM_step4_AddGlossaryrow2"
    And I click button with label: "DISC_VM_step4_AddGlossaryDISC_VM_AddSelectedGlossaryCodes2"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_supr   |
      | test_lpe_snrinv |

