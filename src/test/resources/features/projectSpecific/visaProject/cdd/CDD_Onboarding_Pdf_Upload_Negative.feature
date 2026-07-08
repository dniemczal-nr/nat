@Positive_Scenario @Visa_Regression @CDD_ONBOARDING_WORKFLOW @WFA_SINGLE @Visa_Workflows @122
Feature: Verify pdf upload functionality is working as expected for CDD onboarding

  Background:
    Given I open NetReveal Environment

  @Outline_Cdd_pdf_Upload_A
  Scenario: Verify CDD onboarding pdf upload functionality is working as expected for invalid pdf file upload
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired | jiraId     |
      | Ready      | VGSI AMLQ Review | false                 | VSAML-4444 |
    And I update the customer onboarding PDF file with pdf "Exceed_Max_Length.pdf"
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "AMLQ Upload Failed" on all alerts search page
    And I assert that latest upload failure reason is as expected on all alerts search page
    And I select first available alert on Customer Details Page
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus         | toStatus         | commentReasonRequired | jiraId     |
      | AMLq Upload Failed | VGSI AMLQ Review | false                 | VSAML-4444 |
    And I update the customer onboarding PDF file with pdf "Additional_Validation_Errors.pdf"
    And I perform the pdf upload action on cdd alert details page for the following status transition:

  @Outline_Cdd_Pdf_Upload_B
  Scenario: Verify CDD onboarding pdf upload functionality is working as expected for invalid pdf file upload for jira ticket VSAML-6087
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired | jiraId     |
      | Ready      | VGSI AMLQ Review | false                 | VSAML-4444 |
    And I update the customer onboarding PDF file with pdf "Additional_Validation_Errors.pdf"
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "AMLQ Upload Failed" on all alerts search page
    And I assert that latest upload failure reason is as expected on all alerts search page