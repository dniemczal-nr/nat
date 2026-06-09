@Positive_Scenario @Visa_Regression @WFA_SINGLE @Visa_Workflows @CDD_ONBOARDING_WORKFLOW
Feature: Verify cdd onboarding alert workflow

  Background:
    Given I open NetReveal Environment

  Scenario: Verify alert workflow for cdd onboarding alert
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    When I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                    | toStatus                      | commentReasonRequired |
      | Ready                         | VGSI AMLQ Review              | false                 |
      | VGSI AMLQ Review              | VGSI AMLQ Pending with Client | false                 |
      | VGSI AMLQ Pending with Client | VGSI AMLQ Review              | false                 |
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
      | fromStatus                    | toStatus                      | reason                        |
      | VGSI AMLQ Pending with Client | VGSI AMLQ Review              | AMLQ Review In Progress       |
      | VGSI AMLQ Review              | VGSI AMLQ Pending with Client | Clarifications sent to client |
      | Ready                         | VGSI AMLQ Review              | AMLQ Review In Progress       |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Date From     | 01/02/2026      |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value


  @122
  Scenario: Verify alert workflow for cdd onboarding alert
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                    | toStatus                      | commentReasonRequired |
      | Ready                         | VGSI AMLQ Review              | false                 |
      | VGSI AMLQ Review              | VGSI AMLQ Pending with Client | false                 |
      | VGSI AMLQ Pending with Client | VGSI AMLQ Review              | false                 |
    And I update the customer onboarding PDF file
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                          |
      | Date From     | 01/02/2026                     |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
    And I select the first available alert on My Alerts Page
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                      | toStatus              | commentReasonRequired |
      | Screening and Scoring Completed | Alert Review          | false                 |
      | Alert Review                    | 2nd Level Review      | false                 |
      | 2nd Level Review                | Alert Review          | false                 |
      | Alert Review                    | Pending Approval      | false                 |
      | Pending Approval                | Alert Review          | false                 |
      | Alert Review                    | 2nd Level Review      | false                 |
      | 2nd Level Review                | Pending Approval      | false                 |
      | Pending Approval                | Bank Not AML Approved | true                  |
      | Bank Not AML Approved           | Reset To Ready        | false                 |

    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
      | fromStatus                               | toStatus                                 | reason                                                         |
      | Bank Not AML Approved                    | Ready                                    | Reset to Ready                                                 |
      | Pending Approval                         | Bank Not AML Approved                    | Bank Not AML Approved                                          |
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
