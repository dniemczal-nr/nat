#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-985" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-985
@aml_regression
@full_regression
@tz_testing


Feature: [VMNRUPGRX-985] - CR23: All “QA Review” should have Comment free text box as a Mandatory field.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Closed - Accepted Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value               |
      | Created Between/From | 01/01/2015          |
      | Type/Sub-Type        | CDD - ODD           |
      | Active/Inactive      | Active              |
      | Status               | Under Investigation |
    And I select the first available alert on All Alerts Page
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
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value             |
      | Created Between/From | 01/01/2015        |
      | Type/Sub-Type        | CDD - ODD         |
      | Active/Inactive      | Inactive          |
      | Status               | Closed - Accepted |
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "VMCDD__uQAReview"
    And I click button with label: "Save"
    Then I should see message: "CFG-10021 - Comment is mandatory."
    And I should see message: "CFG-10059 - There were validation errors, see below."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed - Accepted"

    Examples:
      | user  |
      | admin |
#Step3
  Scenario Outline: Check if "QA Review" has a mandatory Comment field - Closed - Rejected Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value               |
      | Created Between/From | 01/01/2015          |
      | Type/Sub-Type        | CDD - ODD           |
      | Active/Inactive      | Active              |
      | Status               | Under Investigation |
    And I select the first available alert on All Alerts Page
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
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value             |
      | Created Between/From | 01/01/2015        |
      | Type/Sub-Type        | CDD - ODD         |
      | Active/Inactive      | Inactive          |
      | Status               | Closed - Rejected |
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "VMCDD__uQAReview"
    And I click button with label: "Save"
    Then I should see message: "CFG-10021 - Comment is mandatory."
    And I should see message: "CFG-10059 - There were validation errors, see below."
    When I select a random value from the dropdown with id "VMEIM_QAReviewAlert__QA_OUTCOME"
    And I enter value: "test" to text field with Id: "VMEIM_QAReviewAlert__EIM_Comment"
    And I click button with label: "Save"
    Then I assert that Alert status is "Closed - Rejected"

    Examples:
      | user  |
      | admin |