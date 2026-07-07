@Positive_Scenario @Visa_Regression @CDD_ONBOARDING_WORKFLOW @WFA_SINGLE @Visa_Workflows @122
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
    And I update the customer onboarding PDF file with pdf "testFiles/onboarding/VBC_AMLQ_GoodPDF_Editable.pdf"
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
      | fromStatus                      | toStatus                      | commentReasonRequired | jiraId     |
      | Screening and Scoring Completed | Screening Alerts Clearing     | false                 |            |
      | Screening Alerts Clearing       | Onboarding Review in Progress | false                 | VSAML-4457 |
      | Onboarding Review in Progress   | Pending Approval              | false                 | VSAML-4455 |
      | Pending Approval                | Onboarding Review in Progress | false                 | VSAML-4459 |
      | Onboarding Review in Progress   | Pending Approval              | false                 | VSAML-4456 |
      | Pending Approval                | Bank Not AML Approved         | true                  | VSAML-4460 |
      | Bank Not AML Approved           | Reset To Ready                | true                  | VSAML-4461 |
      | Ready                           | Bank Not AML Approved         | true                  | VSAML-4444 |

    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
      | fromStatus                               | toStatus                                 | reason                                                         |
      | Ready                                    | Bank not AML Approved                    | Bank Not AML Approved                                          |
      | Bank not AML Approved                    | Ready                                    | Reset to Ready                                                 |
      | Pending Approval                         | Bank not AML Approved                    | Bank Not AML Approved                                          |
      | Onboarding Review in Progress            | Pending Approval                         | Sent to CCO/Delegate for Approval                              |
      | Pending Approval                         | Onboarding Review in Progress            | For Analyst Rework                                             |
      | Onboarding Review in Progress            | Pending Approval                         | Sent to CCO/Delegate for Approval                              |
      | Screening Alerts Clearing                | Onboarding Review in Progress            | Screening Alerts Closed                                        |
      | Screening and Scoring Completed          | Screening Alerts Clearing                | Screening Alerts Clearing                                      |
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
    And I update the customer onboarding PDF file with pdf "testFiles/onboarding/VBC_AMLQ_GoodPDF_Editable.pdf"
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
      | fromStatus                      | toStatus                      | commentReasonRequired | jiraId     |
      | Screening and Scoring Completed | Screening Alerts Clearing     | false                 |            |
      | Screening Alerts Clearing       | Onboarding Review in Progress | false                 | VSAML-4457 |
      | Onboarding Review in Progress   | Pending Approval              | false                 | VSAML-4455 |
      | Pending Approval                | Closed                        | true                  | VSAML-4459 |
      | Closed                          | Reset To Ready                | true                  | VSAML-4459 |

    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
      | fromStatus                               | toStatus                                 | reason                                                         |
      | Closed                                   | Ready                                    | Reset to Ready                                                 |
      | Pending Approval                         | Closed                                   | Onboarding Approved                                            |
      | Onboarding Review in Progress            | Pending Approval                         | Sent to CCO/Delegate for Approval                              |
      | Screening Alerts Clearing                | Onboarding Review in Progress            | Screening Alerts Closed                                        |
      | Screening and Scoring Completed          | Screening Alerts Clearing                | Screening Alerts Clearing                                      |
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
      | fromStatus | toStatus         | commentReasonRequired | jiraId     |
      | Ready      | VGSI AMLQ Review | false                 | VSAML-4444 |
    And I update the customer onboarding PDF file with pdf "testFiles/onboarding/VBC_AMLQ_GoodPDF_Editable.pdf"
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
      | fromStatus                      | toStatus                      | commentReasonRequired | jiraId     |
      | Screening and Scoring Completed | Screening Alerts Clearing     | false                 |            |
      | Screening Alerts Clearing       | Onboarding Review in Progress | false                 | VSAML-4457 |
      | Onboarding Review in Progress   | Pending Approval              | false                 | VSAML-4455 |
      | Pending Approval                | Closed-Issue                  | true                  | VSAML-4463 |
      | Closed-Issue                    | Reset To Ready                | false                 |            |

    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
      | fromStatus                               | toStatus                                 | reason                                                         |
      | Closed - Issue                           | Ready                                    | Reset to Ready                                                 |
      | Pending Approval                         | Closed - Issue                           | Onboarding Not Approved                                        |
      | Onboarding Review in Progress            | Pending Approval                         | Sent to CCO/Delegate for Approval                              |
      | Screening Alerts Clearing                | Onboarding Review in Progress            | Screening Alerts Closed                                        |
      | Screening and Scoring Completed          | Screening Alerts Clearing                | Screening Alerts Clearing                                      |
      | Validation Successful - Customer Created | Screening and Scoring Completed          | Customer and related parties created, screened and risk scored |
      | AMLQ Validation in Progress              | Validation Successful - Customer Created | AMLQ Successfully validated in NetReveal.                      |
      | AMLQ Uploaded                            | AMLQ Validation in Progress              | AMLQ in Progress                                               |
      | VGSI AMLQ Review                         | AMLQ Uploaded                            | AMLQ Uploaded                                                  |
      | Ready                                    | VGSI AMLQ Review                         | AMLQ Review In Progress                                        |

  @Outline_Cdd_E
  Scenario: Verify analyst is not allowed to perform CDD onboarding alert workflow for Jira cases VSAML-4814, VSAML-4813, and VSAML-4812 using additional data table test cases
    When I log into NetReveal as "test_b2bc_cdd_a_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired | jiraId     |
      | Ready      | VGSI AMLQ Review | false                 | VSAML-4444 |
    And I update the customer onboarding PDF file with pdf "testFiles/onboarding/VBC_AMLQ_GoodPDF_Editable.pdf"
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
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                      | toStatus                      | commentReasonRequired |
      | Screening and Scoring Completed | Screening Alerts Clearing     | false                 |
      | Screening Alerts Clearing       | Onboarding Review in Progress | false                 |
      | Onboarding Review in Progress   | Pending Approval              | false                 |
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
      | fromStatus       | toStatus     | commentReasonRequired | jiraId     |
      | Pending Approval | Closed-Issue | true                  | VSAML-4463 |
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
      | keyAction |
      | Ready     |