#mvn clean verify -Dtags="@WFA_SINGLE" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Positive_Scenario @Visa_Regression @WFA_SINGLE @Visa_Entity_Screening_Alert_Positive_Workflow
Feature: Verify alert workflow for entity Screening for b2bc workflow.

  Background:
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue   |
      | inputName        | JAVEDAN MEHR TO |
      | inputCountry     | ZZ              |
      | inputNationality | ZZ              |
      | inputIdNumber    | 10000000000     |
    And I open NetReveal Environment

  Scenario Outline: Verify alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required
    And I navigate and attach document on Alert Details Page if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | jira Id | user            | fromStatus              | toStatus                   | reason                                     | outcome                            | documentAttached | assignedUser |
      |         | test_b2bc_sm_01 | Ready                   | RFI Raised                 | Information Required                       |                                    | false            | true         |
      |         | test_b2bc_sm_01 | RFI Raised              | 2nd Level Review           | Escalating alert for further review        |                                    | true             | true         |
      |         | test_b2bc_sm_01 | 2nd Level Review        | Under Compliance Review    | Compliance Review needed                   |                                    | false            | true         |
      |         | test_b2bc_sm_02 | Under Compliance Review | Entity Rejected            | Sanction Match                             | Name and country match             | true             | false        |
      |         | test_b2bc_sm_01 | Entity Rejected         | Reopen -> 2nd Level Review | Additional Investigation Required          |                                    | false            | true         |
      |         | test_b2bc_sm_01 | 2nd Level Review        | Enhanced Due Diligence     | Match, Enhanced Due Diligence needed       |                                    | false            | false        |
      |         | test_b2bc_sm_01 | Enhanced Due Diligence  | 2nd Level Review           | Sanction List Name Match - Alert Escalated |                                    | false            | true         |
      |         | test_b2bc_sm_02 | 2nd Level Review        | Closed With Issue          | Sanction Match                             | Close name match and country match | false            | false        |
      |         | test_b2bc_sm_01 | Closed with Issue       | Reopen->2nd Level Review   | Other                                      |                                    | false            | true         |
      |         | test_b2bc_sm_02 | 2nd Level Review        | Close                      | FP-Country & Full Name Mismatch            | Name and country mismatch          | false            | false        |
      |         | test_b2bc_sm_01 | Close                   | Reopen -> 2nd Level Review | Additional Investigation Required          |                                    | false            | true         |
      |         | test_b2bc_sm_01 | 2nd Level Review        | RFI Raised                 | Information Required                       |                                    | false            | true         |
      |         | test_b2bc_sm_01 | RFI Raised              | Enhanced Due Diligence     | Match, Enhanced Due Diligence needed       |                                    | false            | false        |
      |         | test_b2bc_sm_01 | Enhanced Due Diligence  | Under Compliance Review    | Compliance Review needed                   |                                    | false            | true         |
      |         | test_b2bc_sm_02 | Under Compliance Review | Close                      | FP-Country & Full Name Mismatch            | Name match and country mismatch    | false            | false        |

  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required
    And I navigate and attach document on Alert Details Page if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | jiraId | user            | fromStatus              | toStatus                   | reason                                                                                         | outcome                            | documentAttached | assignedUser |
      |        | test_b2bc_sm_01 | Ready                   | 2nd Level Review           | Party name is a suspected potential match to a sanctions list (specify the list name if known) |                                    | false            | true         |
      |        | test_b2bc_sm_02 | 2nd Level Review        | Entity Rejected            | Sanction Match                                                                                 | Name and country match             | true             | false        |
      |        | test_b2bc_sm_01 | Entity Rejected         | Reopen -> 2nd Level Review | Additional Investigation Required                                                              |                                    | false            | true         |
      |        | test_b2bc_sm_01 | 2nd Level Review        | Under Compliance Review    | Compliance Review needed                                                                       |                                    | true             | true         |
      |        | test_b2bc_sm_02 | Under Compliance Review | Closed with Issue          | Sanction Match                                                                                 | Close name match and country match | true             | false        |
      |        | test_b2bc_sm_01 | Closed with Issue       | Reopen->2nd Level Review   | Other                                                                                          |                                    | false            | true         |
      |        | test_b2bc_sm_01 | Under Compliance Review | False positive             | False Positive                                                                                 | Name mismatch and country match    | true             | false        |

  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required
    And I navigate and attach document on Alert Details Page if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | jiraId | user            | fromStatus       | toStatus                   | reason                            | outcome                                 | documentAttached | assignedUser |
      |        | test_b2bc_sm_01 | Ready            | False Positive             | False Positive                    | Name mismatch and country match         | false            | false        |
      |        | test_b2bc_sm_02 | False Positive   | Close                      | False Positive                    | Partial name match and country mismatch | false            | false        |
      |        | test_b2bc_sm_01 | Close            | Reopen -> 2nd Level Review | Additional Investigation Required |                                         | false            | true         |
      |        | test_b2bc_sm_01 | 2nd Level Review | False Positive             | False Positive                    |                                         | true             | false        |

  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required
    And I navigate and attach document on Alert Details Page if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | jiraId | user            | fromStatus       | toStatus                   | reason                            | outcome                                 | documentAttached | assignedUser |
      |        | test_b2bc_sm_01 | Ready            | RFI Raised                 | Information Required              |                                         | false            | true         |
      |        | test_b2bc_sm_01 | RFI Raised       | False Positive             | False Positive                    | Name mismatch and country match         | true             | false        |
      |        | test_b2bc_sm_02 | False Positive   | Close                      | False Positive                    | Partial name match and country mismatch | false            | false        |
      |        | test_b2bc_sm_01 | Close            | Reopen -> 2nd Level Review | Additional Investigation Required |                                         | false            | true         |
      |        | test_b2bc_sm_01 | 2nd Level Review | RFI Raised                 | Information Required              |                                         | true             | true         |
      |        | test_b2bc_sm_02 | RFI Raised       | Entity Rejected            | Sanction Match                    | Name and country match                  | true             | false        |

  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required
    And I navigate and attach document on Alert Details Page if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | jiraId | user            | fromStatus             | toStatus                 | reason                                | outcome                            | documentAttached | assignedUser |
      |        | test_b2bc_sm_01 | Ready                  | 2nd Level Review         | Match on Name or alias/es and Country |                                    | false            | true         |
      |        | test_b2bc_sm_01 | 2nd Level Review       | Enhanced Due Diligence   | Match, Enhanced Due Diligence needed  |                                    | true             | false        |
      |        | test_b2bc_sm_02 | Enhanced Due Diligence | Closed with Issue        | Sanction Match                        | Close name match and country match | true             | false        |
      |        | test_b2bc_sm_01 | Closed with Issue      | Reopen->2nd Level Review | Other                                 |                                    | false            | true         |
      |        | test_b2bc_sm_01 | 2nd Level Review       | Enhanced Due Diligence   | Match, Enhanced Due Diligence needed  |                                    | false            | false        |
      |        | test_b2bc_sm_02 | Enhanced Due Diligence | Close                    | Client request                        | Name and country mismatch          | false            | false        |