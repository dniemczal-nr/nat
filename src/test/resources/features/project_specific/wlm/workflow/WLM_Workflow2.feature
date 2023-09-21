@all
@wlm_batch
@wlm
@P1
@WLMWorkflowAction2
Feature: [WLM_BATCH][P1][DNBPLATMIG-2166][DNBPLATMIG-1202] WLM Batch Workflow

  Background:
    Given I open environment

  @DNBPLATMIG-2166
  @DNBPLATMIG-1202
  Scenario: Check status and key actions for WLM Batch Workflow
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "Jens Stoltenberg" to text field: "SUBJECT_NAME"
    And I enter value: "0101075079A" to text field: "SUBJECT_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I enter value: "WC_PEP" to filter field: "Detection Check"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I enter value: "New" to filter field: "Status"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I see alert status: "New"
    And I run test for following jira stories: "DNBPLATMIG-2614"
    Then I see value: "Unknown" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsPEPDesc"
    And I see value: "Unknown" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsSELFPEPDesc"
    And I see value: "Unknown" in field: "pairRight fieldspan_EIM_AlertSubjectDetailsSanctionedDesc"
    When I click WLM Key Action button with label: "Assign To Me"
    Then I see alert status: "Under Investigation"
    But I do not see value: "Connected Party" in field: "CUSTOMER_CATEGORY"
    When I run test for following jira stories: "DNBPLATMIG-2699"
    And I click on tab with part of label: "PEP Matches"
    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "National PEP" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I click on tab with part of label: "SELF PEP Matches"
    And I select value: "Confirmed Self Declared PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I click button with label: "Exclude"
    And I click element with label: "PEP Risk Relationship Evaluation"
    And I select value: "HIGH RISK" in row: "1" from dropdown list with name: "ROLE_PEP_TYPE"
    And I select value: "HIGH RISK" in row: "2" from dropdown list with name: "ROLE_PEP_TYPE"
    And I click button with label: "Update"
    And I clear step specific jiras
    And I click WLM Key Action button with label: "Match"
    #    And I click on checkbox with name: "SANCTIONED_FLAG"
    And I click button with label: "Save"
#    And I click button with label: "Accept"
    When I run test for following jira stories: "DNBPLATMIG-2653"
    Then I see alert status: "Confirmed"
    And I see value: "Yes" in field: "SUBJECT_PEP_DESC"
    And I see value: "Yes" in field: "SUBJECT_SELF_PEP_DESC"
    And I see value: "Unknown" in field: "SUBJECT_SANCTIONED_DESC"
    And I see value: "National PEP" in field: "SUBJECT_PEP_TYPE_DESC"
    And I see value: "International PEP" in field: "SUBJECT_SELFPEP_TYPE_DESC"
    When I clear step specific jiras
    And I logout from application

  @DNBPLATMIG-2166
  @DNBPLATMIG-1202
  Scenario: Check if assign to me/assign/reassign works correctly for WLM alerts
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
#    Then I click on tab with label: "WLM Batch Alerts"
#    When I enter value: "New" to filter field: "Status"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    Then I see alert status: "New"
    When I run test for following jira stories: "DNBPLATMIG-1759"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "%WLM Batch%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I clear step specific jiras
    Then I see alert status: "Under Investigation"
    When I click on tab with label: "Alert Management"
    Then I see value: "WLM Batch" in field: "pairRight fieldspan_WLM_assignedToName"
    When I run test for following jira stories: "DNBPLATMIG-1737"
    And I click WLM Key Action button with label: "Assign To Me"
    And I clear step specific jiras
    Then I see alert status: "Under Investigation"
    And I see value: "aml controller" in field: "ASSIGNED_TO_NAME"
    When I click WLM Key Action button with label: "Assign"
    And I enter value: "%WLM Batch%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    Then I see alert status: "Under Investigation"
    And I see value: "WLM Batch" in field: "pairRight fieldspan_WLM_assignedToName"
    When I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see alert status: "Awaiting Information"
    And I logout from application



