#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-985" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-985
@aml_regression
@aml_regression_set_01
@jc_testing
@full_regression

Feature: [VMNRUPGRX-985] - CR23: All “QA Review” should have Comment free text box as a Mandatory field.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Closed - Accepted Alert
    When I log into NetReveal as "<user>"
    And I hove over element with title: "Create New Alert"
    And I click button with label: "EIM_buttonSection_14CDD_CreateAlert_CDDEIM_Toolbar_Item_1686_button30"
    And I click element by id: "VMCDD_ManualAlertManagementtab"
    And I remember value at "//*[@id='sectionContent-section3888']/form/table[1]/tbody/tr[1]/td[1]/span[2]/span" and store it as "alertID"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I put value from "alertID" into field at "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value               |
      | Created Between/From | 01/01/2015          |
      | Type/Sub-Type        | CDD - ODD           |
      | Active/Inactive      | Active              |
      | Status               | Under Investigation |
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VMCDD__uSendForInternalApproval"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "EIM_ReasonAndCommentEdit__EIM_Comment" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Awaiting Internal Approval"
    When I hove over Key Actions button
    And I click button with label: "VMCDD__uSendForExternalApproval"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "EIM_ReasonAndCommentEdit__EIM_Comment" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Awaiting External Approval"
    When I hove over Key Actions button
    And I click button with label: "VMCDD__uAwaitingExApprovalApprovedAlert"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "EIM_ReasonAndCommentEdit__EIM_Comment" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Accepted in Progress"
    When I hove over Key Actions button
    And I click button with label: "VMCDD__uCloseAccept"
    And I select a random value from the dropdown with id "CDD_ReasonAndCommentEdit_GNA__REASON_CODE"
    And I enter value: "CDD_ReasonAndCommentEdit_GNA__EIM_Comment" to text field with Id: "CDD_ReasonAndCommentEdit_GNA__EIM_Comment"
    And I click button with label: "Save"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I put value from "alertID" into field at "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value             |
      | Created Between/From | 01/01/2015        |
      | Type/Sub-Type        | CDD - ODD         |
      | Active/Inactive      | Inactive          |
      | Status               | Closed - Accepted |
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VMCDD__uQAReview"
    And I click button with label: "Save"
    Then I should see message: "CFG-10021 - Comment is mandatory."
    And I should see message: "CFG-10059 - There were validation errors, see below."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed - Accepted"
    And I logout

    Examples:
      | user  |
      | admin |

#Step3
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Closed - Rejected Alert
    When I log into NetReveal as "<user>"
    And I hove over element with title: "Create New Alert"
    And I click button with label: "EIM_buttonSection_14CDD_CreateAlert_CDDEIM_Toolbar_Item_1686_button30"
    And I click element by id: "VMCDD_ManualAlertManagementtab"
    And I remember value at "//*[@id='sectionContent-section3888']/form/table[1]/tbody/tr[1]/td[1]/span[2]/span" and store it as "alertID"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I put value from "alertID" into field at "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    #And I am providing and submitting a search criteria on All Alerts:
    #  | field                | value               |
    #  | Created Between/From | 01/01/2015          |
    #  | Type/Sub-Type        | CDD - ODD           |
    #  | Active/Inactive      | Active              |
    #  | Status               | Under Investigation |
    And I click button with label: "Search"
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    #And I select the first not locked alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VMCDD__uSendForInternalApproval"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "EIM_ReasonAndCommentEdit__EIM_Comment" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Awaiting Internal Approval"
    When I hove over Key Actions button
    And I click button with label: "VMCDD__uAwaitingInternalApprovalRejectedAlert"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "EIM_ReasonAndCommentEdit__EIM_Comment" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Rejected in Progress"
    When I hove over Key Actions button
    And I click button with label: "VMCDD__uCloseRejected"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit_GetNextAlert__REASON_CODE"
    And I enter value: "EIM_ReasonAndCommentEdit_GetNextAlert__EIM_Comment" to text field with Id: "EIM_ReasonAndCommentEdit_GetNextAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I put value from "alertID" into field at "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value             |
      | Created Between/From | 01/01/2015        |
      | Type/Sub-Type        | CDD - ODD         |
      | Active/Inactive      | Inactive          |
      | Status               | Closed - Rejected |
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VMCDD__uQAReview"
    And I click button with label: "Save"
    Then I should see message: "CFG-10021 - Comment is mandatory."
    And I should see message: "CFG-10059 - There were validation errors, see below."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed - Rejected"
    And I logout

    Examples:
      | user  |
      | admin |

   # Step4
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Closed - Standard Alert
    When I log into NetReveal as "<user>"
    And I hove over element with title: "Create New Alert"
    And I click button with label: "EIM_buttonSection_14CDD_CreateAlert_CDDEIM_Toolbar_Item_1686_button30"
    And I click element by id: "VMCDD_ManualAlertManagementtab"
    And I remember value at "//*[@id='sectionContent-section3888']/form/table[1]/tbody/tr[1]/td[1]/span[2]/span" and store it as "alertID"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I put value from "alertID" into field at "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    #And I am providing and submitting a search criteria on All Alerts:
    #  | field                | value               |
    #  | Created Between/From | 01/01/2015          |
    #  | Type/Sub-Type        | CDD - ODD           |
    #  | Active/Inactive      | Active              |
    #  | Status               | Under Investigation |
    And I click button with label: "Search"
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VMCDD__uRecommendStd"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "EIM_ReasonAndCommentEdit__EIM_Comment" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Recommend to Standard"
    When I hove over Key Actions button
    And I click button with label: "VMCDD__uRecommendToClosedStd"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "EIM_ReasonAndCommentEdit__EIM_Comment" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed - Standard"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I put value from "alertID" into field at "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value             |
      | Created Between/From | 01/01/2015        |
      | Type/Sub-Type        | CDD - ODD         |
      | Active/Inactive      | Inactive          |
      | Status               | Closed - Standard |
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VMCDD__uQAReview"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed - Standard"
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step5
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Reopened Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2025 |
      | Active/Inactive      | Active     |
      | Status               | New        |
      |	Source				 | Batch	  |
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_filterRow"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//a[contains(@href,'screen/view.do')])[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VMWLM_uAssign_NewAssigned"
    Then I assert that Alert status is "Assigned"
    When I hove over Key Actions button
    And I wait here for: "5" seconds
    And I click button with label: "Disprove"
    And I select a random value from the dropdown with id "VMWLM_ExcludeReasonCommentKey__EXCLUSION_LIST_ID"
    And I select a random value from the dropdown with id "VMWLM_ExcludeReasonCommentKey__REASON_CODE"
    And I enter value: "test" to text field with Id: "VMWLM_ExcludeReasonCommentKey__WLM_CommentKey"
    And I click button with label: "Save"
    Then I assert that Alert status is "Disproved"
    When I hove over Key Actions button
    And I click button with label: "WLM__uSPReOpen(Disproved)"
    And I select a random value from the dropdown with id "WLM__ReasonAndComment_for_ReOpen__REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM__ReasonAndComment_for_ReOpen__WLM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Reopened"
    When I hove over Key Actions button
    And I click button with label: "VMWLM__uQAReview"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    And I should see message: "CFG-10021 - Comment is mandatory."
    When I select a random value from the dropdown with id "VMWLM_QAReviewSelection__OUTCOME"
    And I enter value: "test" to text field with Id: "VMWLM_QAReviewSelection__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Reopened"
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

  #Step6
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Disproved Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2025 |
      | Active/Inactive      | Inactive   |
      | Status               | Disproved  |
      |	Source				 | Batch	  |
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_filterRow"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//a[contains(@href,'screen/view.do')])[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VMWLM__uQAReview"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    And I should see message: "CFG-10021 - QA Outcome is mandatory."
    When I select a random value from the dropdown with id "VMWLM_QAReviewSelection__OUTCOME"
    And I enter value: "test" to text field with Id: "VMWLM_QAReviewSelection__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Disproved"
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step7
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Closed Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2025 |
      | Active/Inactive      | Active     |
      | Status               | New        |
      |	Source				 | Batch	  |
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_filterRow"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//a[contains(@href,'screen/view.do')])[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VMWLM_uAssign_NewAssigned"
    Then I assert that Alert status is "Assigned"
    When I hove over Key Actions button
    And I click button with label: "VMWLM__uCloseAlert(Assigned)"
    And I select a random value from the dropdown with id "WLM__ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    Then I assert that Alert status is "Closed"
    When I hove over Key Actions button
    And I click button with label: "VMWLM__uQAReview"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    And I should see message: "CFG-10021 - QA Outcome is mandatory."
    When I select a random value from the dropdown with id "VMWLM_QAReviewSelection__OUTCOME"
    And I enter value: "test" to text field with Id: "VMWLM_QAReviewSelection__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed"
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step8
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Suspected Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2025 |
      | Active/Inactive      | Active     |
      | Status               | New        |
      | Source               | Batch      |
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_filterRow"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//a[contains(@href,'screen/view.do')])[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VMWLM_uAssign_NewAssigned"
    Then I assert that Alert status is "Assigned"
    When I hove over Key Actions button
    And I click button with label: "VMWLM__uMatchSingleAlert(Assigned)_EimInt"
    Then I assert that Alert status is "Suspected"
    When I hove over Key Actions button
    And I wait here for: "5" seconds
    And I click button with label: "VMWLM__uQAReview"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    And I should see message: "CFG-10021 - QA Outcome is mandatory."
    When I select a random value from the dropdown with id "VMWLM_QAReviewSelection__OUTCOME"
    And I enter value: "test" to text field with Id: "VMWLM_QAReviewSelection__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Suspected"
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step9
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - True - Inside PEP Policy Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                    |
      | Created Between/From | 01/01/2025               |
      | Active/Inactive      | Inactive                 |
      | Status               | True - Inside PEP Policy |
      | Source               | Batch      				|
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_filterRow"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//a[contains(@href,'screen/view.do')])[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VMWLM__uQAReview"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    And I should see message: "CFG-10021 - QA Outcome is mandatory."
    When I select a random value from the dropdown with id "VMWLM_QAReviewSelection__OUTCOME"
    And I enter value: "test" to text field with Id: "VMWLM_QAReviewSelection__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "True - Inside PEP Policy"
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step10
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - True - Outside PEP Policy Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2025                |
      | Active/Inactive      | Inactive                  |
      | Status               | True - Outside PEP Policy |
      | Source               | Batch      				 |
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_filterRow"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//a[contains(@href,'screen/view.do')])[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VMWLM__uQAReview"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    And I should see message: "CFG-10021 - QA Outcome is mandatory."
    When I select a random value from the dropdown with id "VMWLM_QAReviewSelection__OUTCOME"
    And I enter value: "test" to text field with Id: "VMWLM_QAReviewSelection__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "True - Outside PEP Policy"
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step11
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - True - Sanction Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value           |
      | Created Between/From | 01/01/2025      |
      | Active/Inactive      | Inactive        |
      | Status               | True - Sanction |
      | Source               | Batch      	   |
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_filterRow"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//a[contains(@href,'screen/view.do')])[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I wait here for: "5" seconds
    #And I click button with label: "QA Review"
    And I click button with label: "VMWLM__uQAReview"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    And I should see message: "CFG-10021 - QA Outcome is mandatory."
    When I select a random value from the dropdown with id "VMWLM_QAReviewSelection__OUTCOME"
    And I enter value: "test" to text field with Id: "VMWLM_QAReviewSelection__EIM_Comment"
    And I click button with label: "Save"
    And I click on element with XPath: "//a[@title='[Alt+R] Refresh']"
    Then I assert that Alert status is "True - Sanction"
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step12
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - True - OWL Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2025 |
      | Active/Inactive      | Inactive   |
      | Status               | True - OWL |
      | Source               | Batch      |
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_filterRow"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//a[contains(@href,'screen/view.do')])[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VMWLM__uQAReview"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    And I should see message: "CFG-10021 - QA Outcome is mandatory."
    When I select a random value from the dropdown with id "VMWLM_QAReviewSelection__OUTCOME"
    And I enter value: "test" to text field with Id: "VMWLM_QAReviewSelection__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "True - OWL"
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step13
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Closed Suspicious Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2015                |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Active/Inactive      | Inactive                  |
      | Status               | Closed Suspicious         |
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    #And I select the first available alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VM_AML__uQAReviewCloseSuspicious"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed Suspicious"
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step14
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Closed Non Suspicious Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2015                |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Active/Inactive      | Inactive                  |
      | Status               | Closed Non Suspicious     |
    And I wait for end of the processing
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    #And I select the first not locked alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
	And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I click button with label: "VM_AML__uQAReviewCloseNonSuspicious"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed Non Suspicious"
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

  #  Step15
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Closed Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value      |
      | Type/Sub-Type | AML        |
      | Date From     | 01/01/2015 |
      | Status        | Closed     |
    And I wait for end of the processing
    And I see section with name: "Matching Cases"
    And I scroll to element with id: "VM_EIM_ListCaseSearchResults_2_interactiveListTable_saveDialog"
    And I select the first not locked Case on All Cases Page
    And I hove over Key Actions button
    And I click button with label: "VM_AML__uQAReviewCaseClosed"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Case status is "Closed" on Case Details Page
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step16
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Disclosure in progress Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                  |
      | Type/Sub-Type | AML                    |
      | Date From     | 01/01/2015             |
      | Status        | Disclosure in progress |
    And I wait for end of the processing
    And I see section with name: "Matching Cases"
    And I scroll to element with id: "VM_EIM_ListCaseSearchResults_2_interactiveListTable_saveDialog"
    And I select the first not locked Case on All Cases Page
    And I hove over Key Actions button
    And I click button with label: "VM_AML__uQAReviewDiscInProgClosed"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Case status is "Disclosure in progress" on Case Details Page
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step17
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Closed DAML Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | AML - DAML          |
      | Date From     | 01/01/2015          |
      | Status        | Under Investigation |
    And I wait for end of the processing
    And I see section with name: "Matching Cases"
    And I scroll to element with id: "VM_EIM_ListCaseSearchResults_2_interactiveListTable_saveDialog"
    And I select the first not locked Case on All Cases Page
    And I hove over Key Actions button
    And I click button with label: "EIM__uCloseCase"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Case status is "Closed" on Case Details Page
    And I should see message: "CFG-20009 - Workflow action completed."
    When I hove over Key Actions button
    And I click button with label: "VM_AML__uQAReviewCaseClosed"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Case status is "Closed" on Case Details Page
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step18
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Disclosure in progress DAML Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                  |
      | Type/Sub-Type | AML - DAML             |
      | Date From     | 01/01/2015             |
      | Status        | Disclosure in progress |
    And I wait for end of the processing
    And I see section with name: "Matching Cases"
    And I scroll to element with id: "VM_EIM_ListCaseSearchResults_2_interactiveListTable_saveDialog"
    And I select the first not locked Case on All Cases Page
    And I hove over Key Actions button
    And I click button with label: "VM_AML__uQAReviewDiscInProgClosed"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Case status is "Disclosure in progress" on Case Details Page
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step19
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Closed Legal Order Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value             |
      | Type/Sub-Type | AML - Legal Order |
      | Date From     | 01/01/2015        |
      | Status        | Closed            |
    And I wait for end of the processing
    And I see section with name: "Matching Cases"
    And I scroll to element with id: "VM_EIM_ListCaseSearchResults_2_interactiveListTable_saveDialog"
    And I select the first not locked Case on All Cases Page
    And I hove over Key Actions button
    And I click button with label: "VM_AML__uQAReviewCaseClosed"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Case status is "Closed" on Case Details Page
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step20
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Closed Legal Order Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                   |
      | Type/Sub-Type | AML - Legal Order       |
      | Date From     | 01/01/2015              |
      | Status        | Restriction in Progress |
    And I wait for end of the processing
    And I see section with name: "Matching Cases"
    And I scroll to element with id: "VM_EIM_ListCaseSearchResults_2_interactiveListTable_saveDialog"
    And I select the first not locked Case on All Cases Page
    And I hove over Key Actions button
    And I click button with label: "VM_AML__uQAReviewLegalCaseRestrictionInProgress"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Case status is "Restriction in Progress" on Case Details Page
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step21
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Rejected - Retained Exit Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Type/Sub-Type | CDD - ODD           |
      | Date From     | 01/01/2015          |
      | Status        | Under Investigation |
    And I wait for end of the processing
    And I see section with name: "Matching Cases"
    And I scroll to element with id: "VM_EIM_ListCaseSearchResults_2_interactiveListTable_saveDialog"
    And I select the first not locked Case on All Cases Page
    And I hove over Key Actions button
    And I click button with label: "VM_CDD__uUnderInvestigationToExitPending"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Case status is "Exit Pending" on Case Details Page
    When I hove over Key Actions button
    And I click button with label: "VMCDD_uCloseExitRejectedFromExitPending"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Case status is "Rejected - Retained" on Case Details Page
    When I hove over Key Actions button
    And I click button with label: "VMCDD_uExitCaseQAReviewRejectedRetained"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Case status is "Rejected - Retained" on Case Details Page
    And I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user  |
      | admin |

    #Step22
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Approved - Exited Exit Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value             |
      | Type/Sub-Type | CDD - ODD         |
      | Date From     | 01/01/2015        |
      | Status        | Approved - Exited |
    And I wait for end of the processing
    And I see section with name: "Matching Cases"
    And I scroll to element with id: "VM_EIM_ListCaseSearchResults_2_interactiveListTable_saveDialog"
    And I select the first not locked Case on All Cases Page
    And I hove over Key Actions button
    And I click button with label: "VM_CDD_uExitCaseQAReviewApprovedExited"
    And I click button with label: "Save"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    And I should see message: "CFG-10021 - Comment is mandatory."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Case status is "Approved - Exited" on Case Details Page

    Examples:
      | user  |
      | admin |
