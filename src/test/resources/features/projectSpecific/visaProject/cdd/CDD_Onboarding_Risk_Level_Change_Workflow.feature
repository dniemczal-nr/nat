@Positive_Scenario @Visa_Regression @CDD_PERIODIC_REVIEW_ALERT_WORKFLOW @WFA_SINGLE @Visa_Workflows @122
Feature: Verify CDD Risk Level Change alert workflow

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired |
      | Ready      | VGSI AMLQ Review | false                 |
    And I update the customer onboarding PDF file with pdf "testFiles/onboarding/VBC_AMLQ_GoodPDF_Editable.pdf"
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
    And I select the first available alert on My Alerts Page
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                      | toStatus                      | commentReasonRequired |
      | Screening and Scoring Completed | Screening Alerts Clearing     | false                 |
      | Screening Alerts Clearing       | Onboarding Review in Progress | false                 |
      | Onboarding Review in Progress   | Pending Approval              | false                 |
      | Pending Approval                | Closed                        | true                  |

  @Outline_Cdd_Risk_Level_Change_A
  Scenario: Verify CDD risk level change alert workflow for Jira cases VSAML-4985 using additional data table test cases
    And I click on CustomerId link on Alert Details Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I adjust the CDD Risk level for Customer with "Discretionary Risk Score Change ( 50 Points)" reason on Customer Details Page
    And I go to summary tab on Customer Details Page
    And I select the cdd risk level change alert created for the customer on Customer Details Page
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus               | toStatus                 | commentReasonRequired | jiraId     |
      | Ready                    | Alert Review In Progress | false                 | VSAML-4986 |
      | Alert Review In Progress | RFI Raised               | false                 | VSAML-4987 |
      | RFI Raised               | Pending Approval         | false                 | VSAML-4992 |
      | Pending Approval         | Alert Review             | false                 | VSAML-4996 |
      | Alert Review             | 2nd Review Required      | false                 | VSAML-4988 |
      | 2nd Review Required      | Alert Review             | false                 | VSAML-4993 |
      | Alert Review             | RFI Raised               | false                 | VSAML-4986 |
      | RFI Raised               | Alert Review             | false                 | VSAML-4990 |
      | Alert Review             | 2nd Review Required      | false                 | VSAML-4988 |
      | 2nd Review Required      | RFI Raised               | false                 | VSAML-4994 |
      | RFI Raised               | 2nd Review Required      | false                 | VSAML-4991 |
      | 2nd Review Required      | Pending Approval         | false                 | VSAML-4995 |
      | Pending Approval         | Alert Review             | false                 | VSAML-4996 |
      | Alert Review             | Pending Approval         | false                 | VSAML-4989 |
      | Pending Approval         | Closed                   | true                  | VSAML-4997 |
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
      | fromStatus                | toStatus                  | reason                            |
      | Pending Approval          | Closed                    | Change In Risk Score Approved     |
      | Alert Review In Progress  | Pending Approval          | Sent to CCO/Delegate for Approval |
      | Pending Approval          | Alert Review In Progress  | For Analyst rework                |
      | 2nd Level Review Required | Pending Approval          | Sent to CCO/Delegate for Approval |
      | RFI Raised                | 2nd Level Review Required | For 2nd Level Review              |
      | 2nd Level Review Required | RFI Raised                | RFI Required                      |
      | Alert Review In Progress  | 2nd Level Review Required | For 2nd Level Review              |
      | RFI Raised                | Alert Review In Progress  | Alert Review in Progress          |
      | Alert Review In Progress  | RFI Raised                | RFI Required                      |
      | 2nd Level Review Required | Alert Review In Progress  | Alert Review in Progress          |
      | Alert Review In Progress  | 2nd Level Review Required | For 2nd Level Review              |
      | Pending Approval          | Alert Review In Progress  | For Analyst rework                |
      | RFI Raised                | Pending Approval          | Sent to CCO/Delegate for Approval |
      | Alert Review In Progress  | RFI Raised                | RFI Required                      |
      | Ready                     | Alert Review In Progress  | Alert Review in Progress          |