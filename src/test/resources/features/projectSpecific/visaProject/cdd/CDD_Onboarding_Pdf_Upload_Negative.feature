@Positive_Scenario @Visa_Regression @CDD_ONBOARDING_WORKFLOW @WFA_SINGLE @Visa_Workflows @Pdf_Upload_Negative
Feature: Verify pdf upload functionality is working as expected for CDD onboarding

  Background:
    Given I open NetReveal Environment

  @Outline_Cdd_pdf_Upload_A
  Scenario: Verify CDD onboarding pdf upload functionality is working as expected for invalid pdf file upload for jira ticket VSAML-6086
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired | jiraId     |
      | Ready      | VGSI AMLQ Review | false                 | VSAML-4444 |
    And I update the customer onboarding PDF file with pdf "Multiple_Errors.pdf"
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "AMLQ Upload Failed" on all alerts search page
    Then I assert that latest upload failure reason is as expected on all alerts search page
    When I select the first available alert on My Alerts Page
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that comment is as expected in Audit tab for PDF upload failed workflow on Alert Details Page

  @Outline_Cdd_Pdf_Upload_B
  Scenario: Verify CDD onboarding pdf upload functionality for invalid date format is working as expected for invalid pdf file upload for invalid date for jira ticket VSAML-6085
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired | jiraId     |
      | Ready      | VGSI AMLQ Review | false                 | VSAML-4444 |
    And I update the customer onboarding PDF file with pdf "Invalid_Date_Format.pdf"
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "AMLQ Upload Failed" on all alerts search page
    Then I assert that latest upload failure reason is as expected on all alerts search page
    When I select the first available alert on My Alerts Page
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that comment is as expected in Audit tab for PDF upload failed workflow on Alert Details Page

  @Outline_Cdd_Pdf_Upload_D
  Scenario: Verify CDD onboarding pdf upload functionality is working as expected for invalid pdf file for invalid director upload for jira ticket VSAML-6083
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired | jiraId     |
      | Ready      | VGSI AMLQ Review | false                 | VSAML-4444 |
    And I update the customer onboarding PDF file with pdf "Invalid_Director_Title.pdf"
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "AMLQ Upload Failed" on all alerts search page
    Then I assert that latest upload failure reason is as expected on all alerts search page
    When I select the first available alert on My Alerts Page
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that comment is as expected in Audit tab for PDF upload failed workflow on Alert Details Page

  @Outline_Cdd_Pdf_Upload_E
  Scenario: Verify CDD onboarding pdf upload functionality is working as expected for invalid pdf file upload for missing parent entity for jira ticket VSAML-6082
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired | jiraId     |
      | Ready      | VGSI AMLQ Review | false                 | VSAML-4444 |
    And I update the customer onboarding PDF file with pdf "Missing_Parent_Entity.pdf"
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "AMLQ Upload Failed" on all alerts search page
    Then I assert that latest upload failure reason is as expected on all alerts search page
    When I select the first available alert on My Alerts Page
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that comment is as expected in Audit tab for PDF upload failed workflow on Alert Details Page

  @Outline_Cdd_Pdf_Upload_F
  Scenario: Verify CDD onboarding pdf upload functionality is working as expected for invalid pdf file upload for missing child name for jira ticket VSAML-6081
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired | jiraId     |
      | Ready      | VGSI AMLQ Review | false                 | VSAML-4444 |
    And I update the customer onboarding PDF file with pdf "Duplicate_Child_Name.pdf"
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "AMLQ Upload Failed" on all alerts search page
    Then I assert that latest upload failure reason is as expected on all alerts search page
    When I select the first available alert on My Alerts Page
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that comment is as expected in Audit tab for PDF upload failed workflow on Alert Details Page

  @Outline_Cdd_Pdf_Upload_G
  Scenario: Verify CDD onboarding pdf upload functionality is working as expected for invalid pdf file upload for missing address country for jira ticket VSAML-6080
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired | jiraId     |
      | Ready      | VGSI AMLQ Review | false                 | VSAML-4444 |
    And I update the customer onboarding PDF file with pdf "Missing_Address_Country.pdf"
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "AMLQ Upload Failed" on all alerts search page
    Then I assert that latest upload failure reason is as expected on all alerts search page
    When I select the first available alert on My Alerts Page
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that comment is as expected in Audit tab for PDF upload failed workflow on Alert Details Page




