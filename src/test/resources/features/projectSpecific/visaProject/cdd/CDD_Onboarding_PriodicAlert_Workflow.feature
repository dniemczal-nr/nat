@Positive_Scenario @Visa_Regression @CDD_PERIODIC_REVIEW_ALERT_WORKFLOW @WFA_SINGLE @Visa_Workflows
Feature: Verify CDD Periodic Review alert workflow

  Background:
    Given I open NetReveal Environment

  @Outline_Cdd_CreateCDDOnboarding_PeriodicReview_Alert
  Scenario: Verify CDD-Periodic review alert is create for jira id VSAML-4594,VSAML-4599,VSAML-4601,VSAML-4617
    Given I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    When I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired |
      | Ready      | VGSI AMLQ Review | false                 |
    And I update the customer onboarding PDF file
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I logout
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
    And I select the first available alert on My Alerts Page
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                      | toStatus         | commentReasonRequired |
      | Screening and Scoring Completed | Alert Review     | false                 |
      | Alert Review                    | Pending Approval | false                 |
      | Pending Approval                | Closed           | true                  |
    And I click on CustomerId link on Alert Details Page
    And I changed next review date to current date to create periodic review alert on Customer Details Page
    And I go to summary tab on Customer Details Page
    Then I verify that periodic review alert is present on Customer Details Page
    When I sort alerts by Alert Identifier column in descending order on All Alerts Page
    And I select the first available alert on My Alerts Page
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                    | toStatus                      | commentReasonRequired | jiraId     |
      | Ready                         | VGSI AMLQ Review              | false                 | VSAML-4596 |
      | VGSI AMLQ Review              | VGSI AMLQ Pending with Client | false                 | VSAML-4597 |
      | VGSI AMLQ Pending with Client | VGSI AMLQ Review              | false                 | VSAML-4598 |
    And  I navigate to Alert Management on Alert Details Page
    Then I assert alert id display on Alert Management tab
    When I update the customer onboarding PDF file
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I logout
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "AMLQ Validation Successful" on all alerts search page
    And I select the first available alert on My Alerts Page
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                 | toStatus                  | commentReasonRequired | jiraId     |
      | AMLQ Validation Successful | Screening Alerts Clearing | false                 | VSAML-4955 |
      | Screening Alerts Clearing  | Transaction Review        | false                 | VSAML-4612 |
      | Transaction Review         | 2nd Level Review Required | false                 | VSAML-4605 |
      | 2nd Level Review Required  | Transaction Review        | false                 | VSAML-4613 |
      | Transaction Review         | RFI Raised                | false                 | VSAML-4921 |
      | RFI Raised                 | Transaction Review        | false                 | VSAML-4922 |
      | Transaction Review         | Pending Approval          | false                 | VSAML-4606 |
      | Pending Approval           | Transaction Review        | false                 | VSAML-4614 |
      | Transaction Review         | RFI Raised                | false                 | VSAML-4921 |
      | RFI Raised                 | 2nd Level Review Required | false                 | VSAML-5002 |
      | 2nd Level Review Required  | Transaction Review        | false                 | VSAML-4613 |
      | Transaction Review         | Pending Approval          | false                 | VSAML-4606 |
      | Pending Approval           | Closed                    | true                  | VSAML-4608 |
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
      | fromStatus                    | toStatus                      | reason                                                                           |
      | Pending Approval              | Closed                        | Periodic Review Approved                                                         |
      | Transaction Review            | Pending Approval              | Sent to COO/delegate for approval                                                |
      | 2nd Level Review Required     | Transaction Review            | Transaction Review                                                               |
      | RFI Raised                    | 2nd Level Review Required     | For 2nd Level Review                                                             |
      | Transaction Review            | RFI Raised                    | RFI Raised                                                                       |
      | Pending Approval              | Transaction Review            | For Analyst Rework                                                               |
      | Transaction Review            | Pending Approval              | Sent to COO/delegate for approval                                                |
      | RFI Raised                    | Transaction Review            | Transaction Review                                                               |
      | Transaction Review            | RFI Raised                    | RFI Raised                                                                       |
      | 2nd Level Review Required     | Transaction Review            | Transaction Review                                                               |
      | Transaction Review            | 2nd Level Review Required     | For 2nd Level Review                                                             |
      | Screening Alerts Clearing     | Transaction Review            | Screening Alerts Closed                                                          |
      | AMLQ Validation Successful    | Screening Alerts Clearing     | Screening Alerts Clearing                                                        |
      | AMLQ Validation in Progress   | AMLQ Validation Successful    | AMLQ Successfully validated in NetReveal. Customer and connected parties updated |
      | AMLQ Uploaded                 | AMLQ Validation in Progress   | AMLQ Validation in Progress                                                      |
      | VGSI AMLQ Review              | AMLQ Uploaded                 | AMLQ Uploaded                                                                    |
      | VGSI AMLQ Pending with Client | VGSI AMLQ Review              | AMLQ Review In Progress                                                          |
      | VGSI AMLQ Review              | VGSI AMLQ Pending with Client | VGSI AMLQ Pending with Client                                                    |
      | Ready                         | VGSI AMLQ Review              | AMLQ Review In Progress                                                          |
      | Ready                         | Ready                         | Scheduled Periodic Review Trigger                                                |

