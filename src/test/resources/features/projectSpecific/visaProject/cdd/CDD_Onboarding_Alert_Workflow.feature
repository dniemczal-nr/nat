@Positive_Scenario @Visa_Regression @CDD_ONBOARDING_WORKFLOW @WFA_SINGLE @Visa_Workflows
Feature: Verify cdd onboarding alert workflow

  Background:
    Given I open NetReveal Environment

  @Outline_Cdd_A
  Scenario: Verify CDD onboarding alert workflow for Jira cases VSAML-4448, VSAML-4451, and VSAML-4452 using additional data table test cases
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                    | toStatus                      | commentReasonRequired | jiraId     |
      | Ready                         | VGSI AMLQ Review              | false                 | VSAML-4444 |
      | VGSI AMLQ Review              | VGSI AMLQ Pending with Client | false                 | VSAML-4445 |
      | VGSI AMLQ Pending with Client | VGSI AMLQ Review              | false                 | VSAML-4446 |
    And I update the customer onboarding PDF file
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I logout
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
    And I select the first available alert on My Alerts Page
    And I store the customer id from alert details page for later use
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                      | toStatus              | commentReasonRequired | jiraId     |
      | Screening and Scoring Completed | Alert Review          | false                 | VSAML-4926 |
      | Alert Review                    | 2nd Level Review      | false                 | VSAML-4456 |
      | 2nd Level Review                | Alert Review          | false                 | VSAML-4457 |
      | Alert Review                    | Pending Approval      | false                 | VSAML-4455 |
      | Pending Approval                | Alert Review          | false                 | VSAML-4459 |
      | Alert Review                    | 2nd Level Review      | false                 | VSAML-4456 |
      | 2nd Level Review                | Pending Approval      | false                 | VSAML-4458 |
      | Pending Approval                | Bank Not AML Approved | true                  | VSAML-4460 |
      | Bank Not AML Approved           | Reset To Ready        | false                 | VSAML-4461 |

    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
      | fromStatus                               | toStatus                                 | reason                                                         |
      | Bank not AML Approved                    | Ready                                    | Reset to Ready                                                 |
      | Pending Approval                         | Bank not AML Approved                    | Bank Not AML Approved                                          |
      | 2nd Level Review                         | Pending Approval                         | Sent to CCO/Delegate for Approval                              |
      | Alert Review in Progress                 | 2nd Level Review                         | For 2nd Level Review                                           |
      | Pending Approval                         | Alert Review in Progress                 | For Analyst Rework                                             |
      | Alert Review in Progress                 | Pending Approval                         | Sent to CCO/Delegate for Approval                              |
      | 2nd Level Review                         | Alert Review in Progress                 | Alert Review In Progress                                       |
      | Alert Review in Progress                 | 2nd Level Review                         | For 2nd Level Review                                           |
      | Screening and Scoring Completed          | Alert Review in Progress                 | Alert Review In Progress                                       |
      | Validation Successful - Customer Created | Screening and Scoring Completed          | Customer and related parties created, screened and risk scored |
      | AMLQ Validation in Progress              | Validation Successful - Customer Created | AMLQ Successfully validated in NetReveal.                      |
      | AMLQ Uploaded                            | AMLQ Validation in Progress              | AMLQ in Progress                                               |
      | VGSI AMLQ Review                         | AMLQ Uploaded                            | AMLQ Uploaded                                                  |
      | VGSI AMLQ Pending with Client            | VGSI AMLQ Review                         | AMLQ Review In Progress                                        |
      | VGSI AMLQ Review                         | VGSI AMLQ Pending with Client            | Clarifications sent to client                                  |
      | Ready                                    | VGSI AMLQ Review                         | AMLQ Review In Progress                                        |

  @Outline_Cdd_B
  Scenario: Verify CDD onboarding alert workflow for Jira cases VSAML-4806 and additional data table test cases
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus       | toStatus                      | commentReasonRequired | jiraId     |
      | Ready            | VGSI AMLQ Review              | false                 | VSAML-4444 |
      | VGSI AMLQ Review | VGSI AMLQ Pending with Client | false                 | VSAML-4445 |
    And I update the customer onboarding PDF file
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I logout
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
    And I select the first available alert on My Alerts Page
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                      | toStatus              | commentReasonRequired | jiraId     |
      | Screening and Scoring Completed | Bank Not AML Approved | true                  | VSAML-4453 |
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
      | fromStatus                               | toStatus                                 | reason                                                         |
      | Screening and Scoring Completed          | Bank not AML Approved                    | Bank Not AML Approved                                          |
      | Validation Successful - Customer Created | Screening and Scoring Completed          | Customer and related parties created, screened and risk scored |
      | AMLQ Validation in Progress              | Validation Successful - Customer Created | AMLQ Successfully validated in NetReveal.                      |
      | AMLQ Uploaded                            | AMLQ Validation in Progress              | AMLQ in Progress                                               |
      | VGSI AMLQ Pending with Client            | AMLQ Uploaded                            | AMLQ Uploaded                                                  |
      | VGSI AMLQ Review                         | VGSI AMLQ Pending with Client            | Clarifications sent to client                                  |
      | Ready                                    | VGSI AMLQ Review                         | AMLQ Review In Progress                                        |

  @Outline_Cdd_C
  Scenario: Verify CDD onboarding alert workflow for mentioned data table test cases
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                    | toStatus                      | commentReasonRequired | jiraId     |
      | Ready                         | VGSI AMLQ Review              | false                 | VSAML-4444 |
      | VGSI AMLQ Review              | VGSI AMLQ Pending with Client | false                 | VSAML-4445 |
      | VGSI AMLQ Pending with Client | VGSI AMLQ Review              | false                 | VSAML-4446 |
    And I update the customer onboarding PDF file
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I logout
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
    And I select the first available alert on My Alerts Page
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                      | toStatus              | commentReasonRequired | jiraId     |
      | Screening and Scoring Completed | Alert Review          | false                 | VSAML-4962 |
      | Alert Review                    | Pending Approval      | false                 | VSAML-4455 |
      | Pending Approval                | Closed                | true                  | VSAML-4462 |
      | Closed                          | Bank Not AML Approved | true                  |            |
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
      | fromStatus                               | toStatus                                 | reason                                                         |
      | Closed                                   | Bank not AML Approved                    | Bank Not AML Approved                                          |
      | Pending Approval                         | Closed                                   | Onboarding Approved                                            |
      | Alert Review in Progress                 | Pending Approval                         | Sent to CCO/Delegate for Approval                              |
      | Screening and Scoring Completed          | Alert Review in Progress                 | Alert Review In Progress                                       |
      | Validation Successful - Customer Created | Screening and Scoring Completed          | Customer and related parties created, screened and risk scored |
      | AMLQ Validation in Progress              | Validation Successful - Customer Created | AMLQ Successfully validated in NetReveal.                      |
      | AMLQ Uploaded                            | AMLQ Validation in Progress              | AMLQ in Progress                                               |
      | VGSI AMLQ Review                         | AMLQ Uploaded                            | AMLQ Uploaded                                                  |
      | VGSI AMLQ Pending with Client            | VGSI AMLQ Review                         | AMLQ Review In Progress                                        |
      | VGSI AMLQ Review                         | VGSI AMLQ Pending with Client            | Clarifications sent to client                                  |
      | Ready                                    | VGSI AMLQ Review                         | AMLQ Review In Progress                                        |

  @Outline_Cdd_D
  Scenario: Verify CDD onboarding alert workflow for mentioned data table test cases
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                    | toStatus                      | commentReasonRequired | jiraId     |
      | Ready                         | VGSI AMLQ Review              | false                 | VSAML-4444 |
      | VGSI AMLQ Review              | VGSI AMLQ Pending with Client | false                 | VSAML-4445 |
      | VGSI AMLQ Pending with Client | VGSI AMLQ Review              | false                 | VSAML-4446 |
    And I update the customer onboarding PDF file
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I logout
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
    And I select the first available alert on My Alerts Page
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                      | toStatus         | commentReasonRequired | jiraId     |
      | Screening and Scoring Completed | Alert Review     | false                 | VSAML-4962 |
      | Alert Review                    | Pending Approval | false                 | VSAML-4455 |
      | Pending Approval                | Closed-Issue     | true                  | VSAML-4463 |
      | Closed-Issue                    | Reset To Ready   | false                 |            |
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
      | fromStatus                               | toStatus                                 | reason                                                         |
      | Closed - Issue                           | Ready                                    | Reset to Ready                                                 |
      | Pending Approval                         | Closed - Issue                           | Onboarding Not Approved                                        |
      | Alert Review in Progress                 | Pending Approval                         | Sent to CCO/Delegate for Approval                              |
      | Screening and Scoring Completed          | Alert Review in Progress                 | Alert Review In Progress                                       |
      | Validation Successful - Customer Created | Screening and Scoring Completed          | Customer and related parties created, screened and risk scored |
      | AMLQ Validation in Progress              | Validation Successful - Customer Created | AMLQ Successfully validated in NetReveal.                      |
      | AMLQ Uploaded                            | AMLQ Validation in Progress              | AMLQ in Progress                                               |
      | VGSI AMLQ Review                         | AMLQ Uploaded                            | AMLQ Uploaded                                                  |
      | VGSI AMLQ Pending with Client            | VGSI AMLQ Review                         | AMLQ Review In Progress                                        |
      | VGSI AMLQ Review                         | VGSI AMLQ Pending with Client            | Clarifications sent to client                                  |
      | Ready                                    | VGSI AMLQ Review                         | AMLQ Review In Progress                                        |

  @Outline_Cdd_E
  Scenario: Verify CDD onboarding alert workflow for Jira cases VSAML-4814, VSAML-4813, and VSAML-4812 using additional data table test cases
    When I log into NetReveal as "test_b2bc_cdd_a_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired | jiraId     |
      | Ready      | VGSI AMLQ Review | false                 | VSAML-4444 |
    And I update the customer onboarding PDF file
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I logout
    When I log into NetReveal as "test_b2bc_cdd_a_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
    And I select the first available alert on My Alerts Page
    Then I verify that there is no key action is present for analyst mentioned in dataTable
      | keyAction             |
      | Bank Not AML Approved |
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                      | toStatus         | commentReasonRequired | jiraId     |
      | Screening and Scoring Completed | Alert Review     | false                 | VSAML-4926 |
      | Alert Review                    | Pending Approval | false                 | VSAML-4455 |
    Then I verify that there is no key action is present for analyst mentioned in dataTable
      | keyAction             |
      | Closed                |
      | Closed-Issue          |
      | Bank Not Aml Approved |
      | Alert Review          |
    And I logout
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus       | toStatus | commentReasonRequired | jiraId     |
      | Pending Approval | Closed   | true                  | VSAML-4462 |
    And I logout
    When I log into NetReveal as "test_b2bc_cdd_a_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field     | value      |
      | Date From | 01/02/2026 |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    Then I verify that there is no key action is present for analyst mentioned in dataTable
      | keyAction             |
      | Bank Not AML Approved |


  @Outline_Cdd_Risk_Level_Change_A
  Scenario: Verify CDD risk level change alert workflow for Jira cases VSAML-4985 using additional data table test cases
    Given I log into NetReveal as "test_b2bc_cdd_m_01"
    When I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired |
      | Ready      | VGSI AMLQ Review | false                 |
    And I update the customer onboarding PDF file
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I logout
    And I log into NetReveal as "test_b2bc_cdd_m_02"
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