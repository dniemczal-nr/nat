#mvn clean verify -Dtags="@WFA_SINGLE" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Positive_Scenario @Visa_Regression @WFA_SINGLE
Feature: Verify alert workflow for entity Screening for b2bc workflow.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify alert workflow from "<from Status>" to "<to Status>" for jira id "<jira Id>"
    Given I log into NetReveal as "<user>"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field             | value                |
      | Processing Group  | WLM Processing Group |
      | Data Source       | Subject              |
      | delta_record_flag | Y                    |
      | subject_name      | Yahya Abu            |
      | organization      | B2BC                 |
      | subject_type      | P                    |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    And I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required
    And I navigate and attach document on Alert Details Page if document attach is required "<document Attached>"
    Then I assert that remembered document is present on Alert Details Page if "<document Attached>" is true
    When I select key action "<to Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assigned User>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | jira Id | user                  | from Status             | to Status                  | reason                                     | outcome                            | document Attached | assigned user |
      |         | test_admin_wfa_all    | Ready                   | RFI Raised                 | Information Required                       |                                    | false             | true          |
      |         | test_admin_wfa_all    | RFI Raised              | 2nd Level Review           | Sanction List Name Match - Alert Escalated |                                    | true              | true          |
      |         | test_admin_wfa_all    | 2nd Level Review        | Under Compliance Review    | Compliance Review needed                   |                                    | false             | true          |
      |         | test_admin_wfa_all_02 | Under Compliance Review | Entity Rejected            | Sanction Match                             | Name and country match             | true              | false         |
      |         | test_admin_wfa_all    | Entity Rejected         | Reopen -> 2nd Level Review | Additional Investigation Required          |                                    | false             | true          |
      |         | test_admin_wfa_all    | 2nd Level Review        | Enhanced Due Dilligence    | Match, Enhanced Due Dilligence needed      |                                    | false             | false         |
      |         | test_admin_wfa_all    | Enhanced Due Dilligence | 2nd Level Review           | Sanction List Name Match - Alert Escalated |                                    | false             | true          |
      |         | test_admin_wfa_all_02 | 2nd Level Review        | Closed With Issue          | Sanction Match                             | Close name match and country match | false             | false         |
      |         | test_admin_wfa_all    | Closed with Issue       | Reopen->2nd Level Review   | Other                                      |                                    | false             | true          |
      |         | test_admin_wfa_all_02 | 2nd Level Review        | Close                      | FP-Country & Full Name Mismatch            | Name and country mismatch          | false             | false         |
      |         | test_admin_wfa_all    | Close                   | Reopen -> 2nd Level Review | Additional Investigation Required          |                                    | false             | true          |
      |         | test_admin_wfa_all    | 2nd Level Review        | RFI Raised                 | Information Required                       |                                    | false             | true          |
      |         | test_admin_wfa_all    | RFI Raised              | Enhanced Due Dilligence    | Match, Enhanced Due Dilligence needed      |                                    | false             | false         |
      |         | test_admin_wfa_all    | Enhanced Due Dilligence | Under Compliance Review    | Compliance Review needed                   |                                    | false             | true          |
      |         | test_admin_wfa_all_02 | Under Compliance Review | Close                      | FP-Country & Full Name Mismatch            | Name match and country mismatch    | false             | false         |

  Scenario Outline: Verify Alert workflow from "<from Status>" to "<to Status>" for jira id "<jira Id>"
    Given I log into NetReveal as "<user>"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field             | value                |
      | Processing Group  | WLM Processing Group |
      | Data Source       | Subject              |
      | delta_record_flag | Y                    |
      | subject_name      | Yahya Abu            |
      | organization      | B2BC                 |
      | subject_type      | P                    |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    And I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required
    And I navigate and attach document on Alert Details Page if document attach is required "<document Attached>"
    Then I assert that remembered document is present on Alert Details Page if "<document Attached>" is true
    When I select key action "<to Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assigned User>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | jira Id | user                  | from Status             | to Status                  | reason                                     | outcome                            | document Attached | assigned User |
      |         | test_admin_wfa_all    | Ready                   | 2nd Level Review           | Sanction List Name Match - Alert Escalated |                                    | false             | true          |
      |         | test_admin_wfa_all_02 | 2nd Level Review        | Entity Rejected            | Sanction Match                             | Name and country match             | true              | false         |
      |         | test_admin_wfa_all    | Entity Rejected         | Reopen -> 2nd Level Review | Additional Investigation Required          |                                    | false             | true          |
      |         | test_admin_wfa_all    | 2nd Level Review        | Under Compliance Review    | Compliance Review needed                   |                                    | true              | true          |
      |         | test_admin_wfa_all_02 | Under Compliance Review | Closed With Issue          | Sanction Match                             | Close name match and country match | true              | false         |
      |         | test_admin_wfa_all    | Closed with Issue       | Reopen->2nd Level Review   | Other                                      |                                    | false             | true          |
      |         | test_admin_wfa_all    | Under Compliance Review | False positive             | False Positive                             | Name mismatch and country match    | true              | false         |

  Scenario Outline: Verify Alert workflow from "<from Status>" to "<to Status>" for jira id "<jira Id>"
    Given I log into NetReveal as "<user>"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field             | value                |
      | Processing Group  | WLM Processing Group |
      | Data Source       | Subject              |
      | delta_record_flag | Y                    |
      | subject_name      | Yahya Abu            |
      | organization      | B2BC                 |
      | subject_type      | P                    |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    When I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required
    And I navigate and attach document on Alert Details Page if document attach is required "<document Attached>"
    Then I assert that remembered document is present on Alert Details Page if "<document Attached>" is true
    When I select key action "<to Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assigned User>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | jira Id | user                  | from Status      | to Status                  | reason                            | outcome                                 | document Attached | assigned User |
      |         | test_admin_wfa_all    | Ready            | False Positive             | False Positive                    | Name mismatch and country match         | false             | false         |
      |         | test_admin_wfa_all_02 | False Positive   | Close                      | False Positive                    | Partial name match and country mismatch | false             | false         |
      |         | test_admin_wfa_all    | Close            | Reopen -> 2nd Level Review | Additional Investigation Required |                                         | false             | true          |
      |         | test_admin_wfa_all    | 2nd Level Review | False Positive             | False Positive                    |                                         | true              | false         |

  Scenario Outline: Verify Alert workflow from "<from Status>" to "<to Status>" for jira id "<jira Id>"
    Given I log into NetReveal as "<user>"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field             | value                |
      | Processing Group  | WLM Processing Group |
      | Data Source       | Subject              |
      | delta_record_flag | Y                    |
      | subject_name      | Yahya Abu            |
      | organization      | B2BC                 |
      | subject_type      | P                    |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    When I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required
    And I navigate and attach document on Alert Details Page if document attach is required "<document Attached>"
    Then I assert that remembered document is present on Alert Details Page if "<document Attached>" is true
    When I select key action "<to Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assigned User>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | jira Id | user                  | from Status      | to Status                  | reason                            | outcome                                 | document Attached | assigned User |
      |         | test_admin_wfa_all    | Ready            | RFI Raised                 | Information Required              |                                         | false             | true          |
      |         | test_admin_wfa_all    | RFI Raised       | False Positive             | False Positive                    | Name mismatch and country match         | true              | false         |
      |         | test_admin_wfa_all_02 | False Positive   | Close                      | False Positive                    | Partial name match and country mismatch | false             | false         |
      |         | test_admin_wfa_all    | Close            | Reopen -> 2nd Level Review | Additional Investigation Required |                                         | false             | true          |
      |         | test_admin_wfa_all    | 2nd Level Review | RFI Raised                 | Information Required              |                                         | true              | true          |
      |         | test_admin_wfa_all_02 | RFI Raised       | Entity Rejected            | Sanction Match                    | Name and country match                  | true              | false         |


  Scenario Outline: Verify Alert workflow from "<from Status>" to "<to Status>" for jira id "<jira Id>"
    Given I log into NetReveal as "<user>"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field             | value                |
      | Processing Group  | WLM Processing Group |
      | Data Source       | Subject              |
      | delta_record_flag | Y                    |
      | subject_name      | Yahya Abu            |
      | organization      | B2BC                 |
      | subject_type      | P                    |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 01/01/2000 |
    And I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required
    And I navigate and attach document on Alert Details Page if document attach is required "<document Attached>"
    Then I assert that remembered document is present on Alert Details Page if "<document Attached>" is true
    When I select key action "<to Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assigned User>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | jira Id | user                  | from Status             | to Status                | reason                                     | outcome                            | document Attached | assigned User |
      |         | test_admin_wfa_all    | Ready                   | 2nd Level Review         | Sanction List Name Match - Alert Escalated |                                    | false             | true          |
      |         | test_admin_wfa_all    | 2nd Level Review        | Enhanced Due Dilligence  | Match, Enhanced Due Dilligence needed      |                                    | true              | false         |
      |         | test_admin_wfa_all_02 | Under Compliance Review | Closed With Issue        | Sanction Match                             | Close name match and country match | true              | false         |
      |         | test_admin_wfa_all    | Closed with Issue       | Reopen->2nd Level Review | Other                                      |                                    | false             | true          |
      |         | test_admin_wfa_all    | 2nd Level Review        | Enhanced Due Dilligence  | Match, Enhanced Due Dilligence needed      |                                    | false             | false         |
      |         | test_admin_wfa_all_02 | Enhanced Due Dilligence | Close                    | Client request                             | Name and country mismatch          | false             | false         |




