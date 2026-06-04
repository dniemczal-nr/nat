
Feature: Verify cdd onboarding alert workflow

  Background:
    Given I open NetReveal Environment

  @Positive_Scenario @Visa_Regression @WFA_SINGLE @Visa_Workflows @CDD_ONBOARDING_WORKFLOW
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


  @122
  Scenario: Verify alert workflow for cdd onboarding alert
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    When I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                    | toStatus                      | commentReasonRequired |
      | Ready                         | VGSI AMLQ Review              | false                 |
    And I update the customer onboarding PDF file
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page for cdd
      | fromStatus                    | toStatus                      | reason                        |
      | VGSI AMLQ Pending with Client | VGSI AMLQ Review              | AMLQ Review In Progress       |
      | VGSI AMLQ Review              | VGSI AMLQ Pending with Client | Clarifications sent to client |
      | Ready                         | VGSI AMLQ Review              | AMLQ Review In Progress       |
