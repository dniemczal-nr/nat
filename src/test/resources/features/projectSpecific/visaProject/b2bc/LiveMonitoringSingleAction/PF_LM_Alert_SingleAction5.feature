#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_PF_LM @Visa_WFA_SINGLE @Visa_B2BC @Visa_PF_LM_Alert_SingleAction @Amit_123
Feature: Verify single action workflow for b2bc live monitoring alert 5

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given I create alert for live monitor screening alert using caas api
      | fieldName               | expectedValue |
      | uniqueAction            | Original      |
      | uniqueTransactionType   | Original      |
      | uniquePaymentType       | P2A           |
      | uniqueAmount            | 4300          |
      | uniqueBaseAmt           | 4300          |
      | uniqueRescreeningFlag   | FALSE         |
      | uniqueContraPaymentFlag | FALSE         |
      | uniqueEntityType        | PayerBank     |
      | uniqueBic               | BIC_HF01      |
      | uniqueId                | PID_HF01      |
      | uniquePaymentDate       | 2025-12-01    |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in on All Alerts with view type "Fraud - Payment"
      | field     | value      |
      | Date From | 01/01/2000 |
    And I filter results by "Payment ID" column with "" value
    And I select the first available alert on My Alerts Page
    And I navigate and attach document on Alert Details Page if document attach is required "<isDocumentAttachedRequired>" for live monitoring
    Then I assert that remembered document is present on Alert Details Page if "<isDocumentAttachedRequired>" is true
    When I select key action "<toStatus>" on Fraud Payment Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I click on Audit button on Alert Details Page
    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
    Then I assert that below fields value are present on Alert Audit Log page
      | fieldName   | expectedValue |
      | Reason      | <reason>      |
      | From Status | <fromStatus>  |
      | To Status   | <toStatus>    |
    And I verify all soft asserts

    Examples:
      | jira Id    | user            | fromStatus | toStatus         | reason                | isDocumentAttachedRequired | assignedUser |
      | VSAML-1704 | test_b2bc_sm_01 | Ready      | In Process       | Other                 | false                      | false        |
      | VSAML-1996 | test_b2bc_sm_02 | In Process | RFI Raised       | Information Required  | false                      | true         |
      |            | test_b2bc_sm_02 | RFI Raised | 2nd Level Review | Second opinion needed | true                       | true         |

#
#  Scenario Outline: Verify alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
#    Given I create alert for live monitor screening alert using caas api
#      | fieldName               | expectedValue |
#      | uniqueAction            | Original      |
#      | uniqueTransactionType   | Original      |
#      | uniquePaymentType       | P2A           |
#      | uniqueAmount            | 4300          |
#      | uniqueBaseAmt           | 4300          |
#      | uniqueRescreeningFlag   | FALSE         |
#      | uniqueContraPaymentFlag | FALSE         |
#      | uniqueEntityType        | PayerBank     |
#      | uniqueBic               | BIC_HF01      |
#      | uniqueId                | PID_HF01      |
#      | uniquePaymentDate       | 2025-12-01    |
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in on All Alerts with view type "Fraud - Payment"
#      | field     | value      |
#      | Date From | 01/01/2000 |
#    And I filter results by "Payment ID" column with "" value
#    And I select the first available alert on My Alerts Page
#    And I navigate and attach document on Alert Details Page if document attach is required "<isDocumentAttachedRequired>" for live monitoring
#    Then I assert that remembered document is present on Alert Details Page if "<isDocumentAttachedRequired>" is true
#    When I select key action "<toStatus>" on Fraud Payment Alert Details Page
#    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
#    And I fill the comment, reason and hit save on "<reason>" and Comment screen
#    And I click on Audit button on Alert Details Page
#    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
#    Then I assert that below fields value are present on Alert Audit Log page
#      | fieldName   | expectedValue |
#      | Reason      | <reason>      |
#      | From Status | <fromStatus>  |
#      | To Status   | <toStatus>    |
#    And I verify all soft asserts
#
#    Examples:
#      | jira Id    | user            | fromStatus | toStatus                | reason                   | isDocumentAttachedRequired | assignedUser |
#      | VSAML-1704 | test_b2bc_sm_01 | Ready      | In Process              | Other                    | false                      | false        |
#      | VSAML-1996 | test_b2bc_sm_02 | In Process | RFI Raised              | Information Required     | false                      | true         |
#      | VSAML-1705 | test_b2bc_sm_02 | RFI Raised | Under Compliance Review | Compliance Review needed | true                       | true         |
#
#
#  Scenario Outline: Verify alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
#    Given I create alert for live monitor screening alert using caas api
#      | fieldName               | expectedValue |
#      | uniqueAction            | Original      |
#      | uniqueTransactionType   | Original      |
#      | uniquePaymentType       | P2A           |
#      | uniqueAmount            | 4300          |
#      | uniqueBaseAmt           | 4300          |
#      | uniqueRescreeningFlag   | FALSE         |
#      | uniqueContraPaymentFlag | FALSE         |
#      | uniqueEntityType        | PayerBank     |
#      | uniqueBic               | BIC_HF01      |
#      | uniqueId                | PID_HF01      |
#      | uniquePaymentDate       | 2025-12-01    |
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in on All Alerts with view type "Fraud - Payment"
#      | field     | value      |
#      | Date From | 01/01/2000 |
#    And I filter results by "Payment ID" column with "" value
#    And I select the first available alert on My Alerts Page
#    And I navigate and attach document on Alert Details Page if document attach is required "<isDocumentAttachedRequired>" for live monitoring
#    Then I assert that remembered document is present on Alert Details Page if "<isDocumentAttachedRequired>" is true
#    When I select key action "<toStatus>" on Fraud Payment Alert Details Page
#    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
#    And I fill the comment, reason and hit save on "<reason>" and Comment screen
#    And I click on Audit button on Alert Details Page
#    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
#    Then I assert that below fields value are present on Alert Audit Log page
#      | fieldName   | expectedValue |
#      | Reason      | <reason>      |
#      | From Status | <fromStatus>  |
#      | To Status   | <toStatus>    |
#    And I verify all soft asserts
#
#    Examples:
#      | jira Id    | user            | fromStatus | toStatus                  | reason | isDocumentAttachedRequired | assignedUser |
#      | VSAML-1704 | test_b2bc_sm_01 | Ready      | In Process                | Other  | false                      | false        |
#      | VSAML-1715 | test_b2bc_sm_02 | In Process | Source Rejected/Recalledd | Other  | false                      | false        |
#
#
#  Scenario Outline: Verify alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
#    Given I create alert for live monitor screening alert using caas api
#      | fieldName               | expectedValue |
#      | uniqueAction            | Original      |
#      | uniqueTransactionType   | Original      |
#      | uniquePaymentType       | P2A           |
#      | uniqueAmount            | 4300          |
#      | uniqueBaseAmt           | 4300          |
#      | uniqueRescreeningFlag   | FALSE         |
#      | uniqueContraPaymentFlag | FALSE         |
#      | uniqueEntityType        | PayerBank     |
#      | uniqueBic               | BIC_HF01      |
#      | uniqueId                | PID_HF01      |
#      | uniquePaymentDate       | 2025-12-01    |
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in on All Alerts with view type "Fraud - Payment"
#      | field     | value      |
#      | Date From | 01/01/2026 |
#    And I filter results by "Payment ID" column with "" value
#    And I select the first available alert on My Alerts Page
#    And I navigate and attach document on Alert Details Page if document attach is required "<isDocumentAttachedRequired>" for live monitoring
#    Then I assert that remembered document is present on Alert Details Page if "<isDocumentAttachedRequired>" is true
#    When I select key action "<toStatus>" on Fraud Payment Alert Details Page
#    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
#    And I fill the comment, reason and hit save on "<reason>" and Comment screen
#    And I click on Audit button on Alert Details Page
#    And I click on sorted filter button for date on Alert Audit Log page to sort by latest log
#    Then I assert that below fields value are present on Alert Audit Log page
#      | fieldName   | expectedValue |
#      | Reason      | <reason>      |
#      | From Status | <fromStatus>  |
#      | To Status   | <toStatus>    |
#    And I verify all soft asserts
#
#    Examples:
#      | jira Id    | user            | fromStatus | toStatus                 | reason | isDocumentAttachedRequired | assignedUser |
#      | VSAML-1995 | test_b2bc_sm_01 | Ready      | Source Rejected/Recalled | Other  | false                      | false        |
