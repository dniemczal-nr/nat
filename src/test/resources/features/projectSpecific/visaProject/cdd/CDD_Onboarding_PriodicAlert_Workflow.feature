@Positive_Scenario @Visa_Regression @CDD_PERIODIC_REVIEW_ALERT_WORKFLOW @WFA_SINGLE @Visa_Workflows
Feature: Verify cdd Periodic Review alert workflow

  Background:
    Given I open NetReveal Environment

   @Outline_Cdd_CreateCDD_Onboarding_Alert
  Scenario: Verify CDD onboarding alert workflow for mentioned data table test cases
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
#    And I open menu item: "Group Work->B2BC Initiate Onboarding"
#    And I create cdd onboarding alert
#    And I perform the different workflow action on cdd alert details page for the following status transition:
#      | fromStatus                    | toStatus                      | commentReasonRequired | jiraId     |
#      | Ready                         | VGSI AMLQ Review              | false                 | VSAML-4444 |
#      | VGSI AMLQ Review              | VGSI AMLQ Pending with Client | false                 | VSAML-4445 |
#      | VGSI AMLQ Pending with Client | VGSI AMLQ Review              | false                 | VSAML-4446 |
#    And I update the customer onboarding PDF file
#    And I perform the pdf upload action on cdd alert details page for the following status transition:
#    And I logout
#    When I log into NetReveal as "test_b2bc_cdd_m_02"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria on All Alerts:
#      | field     | value      |
#      | Date From | 01/02/2026 |
#    And I clear filters from Matching Alerts table on All Alerts Page
#    And I filter the results by "Alert Identifier" column with "" value
#    And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
#    And I select the first available alert on My Alerts Page
#    And I perform the different workflow action on cdd alert details page for the following status transition:
#      | fromStatus                      | toStatus              | commentReasonRequired |
#      | Screening and Scoring Completed | Alert Review          | false                 |
#      | Alert Review                    | Pending Approval      | false                 |
#      | Pending Approval                | Closed                | true                  |
#    And I click on Audit button on Alert Details Page
#    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
#    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
#      | fromStatus                               | toStatus                                 | reason             |
#      |Pending Approval                         | Closed                                   | Onboarding Approved |
#     And I logout
#     When I log into NetReveal as "test_b2bc_cdd_m_02"
#     And I am on Main Menu
     And I open menu item: "Back Office->Subjects->Customers"
     And I am searching with customer name "Northwind Commerce Bank, N.A_Automation" and customer with type "Corporate"
     And I get first Customer Name on Customers Page
     And I select the first available Customer on Customers Page
     When user clicks edit next review date





#  @Outline_Cdd_Create_PeriodicReview_Alert
#  Scenario: Verify CDD onboarding alert workflow for mentioned data table test cases
#    When I log into NetReveal as "test_b2bc_cdd_m_02"
#    And I am on Main Menu
#    And I open menu item: "Group Work->B2BC Initiate Onboarding"
#    And I create cdd onboarding alert
#    And I perform the different workflow action on cdd alert details page for the following status transition:
#      | fromStatus                    | toStatus                      | commentReasonRequired | jiraId     |
#      | Ready                         | VGSI AMLQ Review              | false                 | VSAML-4444 |
#      | VGSI AMLQ Review              | VGSI AMLQ Pending with Client | false                 | VSAML-4445 |
#      | VGSI AMLQ Pending with Client | VGSI AMLQ Review              | false                 | VSAML-4446 |
#    And I update the customer onboarding PDF file
#    And I perform the pdf upload action on cdd alert details page for the following status transition:
#    And I logout
#    When I log into NetReveal as "test_b2bc_cdd_m_02"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria on All Alerts:
#      | field     | value      |
#      | Date From | 01/02/2026 |
#    And I clear filters from Matching Alerts table on All Alerts Page
#    And I filter the results by "Alert Identifier" column with "" value
#    And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
#    And I select the first available alert on My Alerts Page
#    And I perform the different workflow action on cdd alert details page for the following status transition:
#      | fromStatus                      | toStatus              | commentReasonRequired |
#      | Screening and Scoring Completed | Alert Review          | false                 |
#      | Alert Review                    | Pending Approval      | false                 |
#      | Pending Approval                | Closed                | true                  |
#    And I click on Audit button on Alert Details Page
#    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
#    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
#      | fromStatus                               | toStatus                                 | reason                                                 |
#      |Pending Approval                         | Closed                                   | Onboarding Approved
#