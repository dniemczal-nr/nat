#mvn clean verify -Dtags="@Visa_Sanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Sanity
Feature: Verify Alert workflow

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Alert workflow from "<From Status>" to "<To Status>"
  Given I log into NetReveal as "<user>"
  And I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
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
    And I navigate and attach document on Alert Details Page if document attach is required "<document attached>"
    Then I assert that remembered document is present on Alert Details Page if "<document attached>" is true
    When I select key action "<To Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assigned user>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

  Examples:
    | user                  | From Status             | To Status                  | reason                                     | outcome                            | document attached | assigned user |
    | admin                 | Ready                   | RFI Raised                 | Information Required                       |                                    | false             | true          |
    | admin                 | RFI Raised              | 2nd Level Review           | Sanction List Name Match - Alert Escalated |                                    | true              | true          |
    | admin                 | 2nd Level Review        | Under Compliance Review    | Compliance Review needed                   |                                    | false             | true          |
    | test_admin_wfa_all_02 | Under Compliance Review | Entity Rejected            | Sanction Match                             | Name and country match             | true              | false         |
    | admin                 | Entity Rejected         | Reopen -> 2nd Level Review | Additional Investigation Required          |                                    | false             | true          |
    | admin                 | 2nd Level Review        | Enhanced Due Dilligence    | Match, Enhanced Due Dilligence needed      |                                    | false             | false         |
    | admin                 | Enhanced Due Dilligence | 2nd Level Review           | Sanction List Name Match - Alert Escalated |                                    | false             | true          |
    | test_admin_wfa_all_02 | 2nd Level Review        | Closed With Issue          | Sanction Match                             | Close name match and country match | false             | false         |
    | admin                 | Closed with Issue       | Reopen->2nd Level Review   | Other                                      |                                    | false             | true          |
    | test_admin_wfa_all_02 | 2nd Level Review        | Close                      | FP-Country & Full Name Mismatch            | Name and country mismatch          | false             | false         |
    | admin                 | Close                   | Reopen -> 2nd Level Review | Additional Investigation Required          |                                    | false             | true          |
    | admin                 | 2nd Level Review        | RFI Raised                 | Information Required                       |                                    | false             | true          |
    | admin                 | RFI Raised              | Enhanced Due Dilligence    | Match, Enhanced Due Dilligence needed      |                                    | false             | false         |
    | admin                 | Enhanced Due Dilligence | Under Compliance Review    | Compliance Review needed                   |                                    | false             | true          |
    | test_admin_wfa_all_02 | Under Compliance Review | Close                      | FP-Country & Full Name Mismatch            | Name match and country mismatch    | false             | false         |

  Scenario Outline: Verify Alert workflow from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "<user>"
    And I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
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
    And I navigate and attach document on Alert Details Page if document attach is required "<document attached>"
    Then I assert that remembered document is present on Alert Details Page if "<document attached>" is true
    When I select key action "<To Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assigned user>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | user  | From Status             | To Status                  | reason                            | outcome                         | document attached | assigned user |
      | admin | Ready                   | 2nd Level Review           | Information Required              |                                 | false             | true          |
      | admin | 2nd Level Review        | Entity Rejected            | Sanction Match                    | Name and country match          | false             | true          |
      | admin | Entity Rejected         | Reopen -> 2nd Level Review | Additional Investigation Required |                                 | false             | true          |
      | admin | 2nd Level Review        | Under Compliance Review    | Compliance Review needed          |                                 | false             | true          |
      | admin | Under Compliance Review | Closed With Issue          | Compliance Review needed          |                                 | false             | true          |
      | admin | Closed with Issue       | Reopen->2nd Level Review   | Other                             |                                 | false             | true          |
      | admin | Under Compliance Review | False positive             | False positive                    | Name mismatch and country match | false             | true          |

  Scenario Outline: Verify Alert workflow from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "<user>"
    And I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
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
    And I navigate and attach document on Alert Details Page if document attach is required "<document attached>"
    Then I assert that remembered document is present on Alert Details Page if "<document attached>" is true
    When I select key action "<To Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assigned user>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | user                  | From Status      | To Status                  | reason                            | outcome                                 | document attached | assigned user |
      | admin                 | Ready            | False Positive             | False Positive                    | Name mismatch and country match         | false             | false         |
      | admin                 | False Positive   | Close                      | False Positive                    | Partial name match and country mismatch | false             | fals          |
      | test_admin_wfa_all_02 | Close            | Reopen -> 2nd Level Review | Additional Investigation Required |                                         | false             | true          |
      | admin                 | 2nd Level Review | False Positive             | False Positive                    |                                         | false             | false         |

  Scenario Outline: Verify Alert workflow from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "<user>"
    And I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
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
    And I navigate and attach document on Alert Details Page if document attach is required "<document attached>"
    Then I assert that remembered document is present on Alert Details Page if "<document attached>" is true
    When I select key action "<To Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assigned user>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Logs" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | user                  | From Status      | To Status                  | reason                            | outcome                                 | document attached | assigned user |
      | admin                 | Ready            | RFI Raised                 | Information Required              |                                         | false             | true          |
      | admin                 | RFI Raised       | False Positive             | False Positive                    | Name mismatch and country match         | true              | false         |
      | test_admin_wfa_all_02 | False Positive   | Close                      | False Positive                    | Partial name match and country mismatch | false             | false         |
      | admin                 | Close            | Reopen -> 2nd Level Review | Additional Investigation Required |                                         | false             | true          |
      | admin                 | 2nd Level Review | RFI Raised                 | Additional Investigation Required |                                         | true              | true          |
      | test_admin_wfa_all_02 | RFI Raised       | Entity Rejected            | Sanction Match                    | Name and country match                  | true              | false         |


