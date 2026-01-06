#mvn clean verify -Dtags="@WFA_SINGLE" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@b2bc @Positive_Scenario @WFA_SINGLE @WFA_S&P&AM @JIRA-VSAML-39 @JIRA-VSAML-900 @Visa_Regression

Feature: Verify WLM Payment Screening Alert workflows

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Alert workflow from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "<user>"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field            | value                |
      | Processing Group | WLM Processing Group |
      | Data Source      | SWIFT                |
      | 39_text          | Syrien               |
      | organisation     | B2BC                 |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 23/12/2025 |
    And I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<To Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | user                  | From Status      | To Status                  | reason                                                                                                           | outcome                                                                                 | documentAttached | assignedUser |
      | test_admin_wfa_all_01 | Ready            | 2nd Level Review           | Potential match to hits on “XXXX” and “XXXX” in the message field. Escalated for further review and disposition. |                                                                                         | false            | true         |
      | test_admin_wfa_all_01 | 2nd Level Review | RFI Raised                 | Information Required                                                                                             |                                                                                         | false            | true         |
      | test_admin_wfa_all_01 | RFI Raised       | 2nd Level Review           | Potential match to hits on “XXXX” and “XXXX” in the message field. Escalated for further review and disposition. |                                                                                         | true             | true         |
      | test_admin_wfa_all_02 | 2nd Level Review | Payment Blocked            | Other                                                                                                            | TM - Potential match to hits in the message field                                       | false            | false        |
      | test_admin_wfa_all_02 | Payment Blocked  | Reopen -> 2nd Level Review | Additional Investigation Required                                                                                |                                                                                         | false            | true         |
      | test_admin_wfa_all_01 | 2nd Level Review | Payment Rejected           | Match, Payment Rejected – Insufficient Data                                                                      |                                                                                         | false            | false        |
      | test_admin_wfa_all_01 | Payment Rejected | Reopen -> 2nd Level Review | Additional Investigation Required                                                                                |                                                                                         | false            | true         |
      | test_admin_wfa_all_01 | 2nd Level Review | False Positive             | False Positive                                                                                                   | FM - Hits in the message field, no other parts of the message relate to the hit content | false            | false        |

  Scenario Outline: Verify Alert workflow from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "<user>"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field            | value                |
      | Processing Group | WLM Processing Group |
      | Data Source      | SWIFT                |
      | 39_text          | Syrien               |
      | organisation     | B2BC                 |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 23/12/2025 |
    And I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<To Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | user                  | From Status             | To Status                  | reason                                                                                                           | outcome                                                                                 | documentAttached | assignedUser |
      | test_admin_wfa_all_01 | Ready                   | 2nd Level Review           | Potential match to hits on “XXXX” and “XXXX” in the message field. Escalated for further review and disposition. |                                                                                         | false            | true         |
      | test_admin_wfa_all_01 | 2nd Level Review        | Under Compliance Review    | Compliance Review needed                                                                                         |                                                                                         | false            | true         |
      | test_admin_wfa_all_02 | Under Compliance Review | Payment Blocked            | Other                                                                                                            | TM - Potential match to hits in the message field                                       | true             | false        |
      | test_admin_wfa_all_01 | Payment Blocked         | Reopen -> 2nd Level Review | Additional Investigation Required                                                                                |                                                                                         | false            | true         |
      | test_admin_wfa_all_02 | 2nd Level Review        | Payment Rejected           | Match, Payment Rejected – Insufficient Data                                                                      |                                                                                         | false            | false        |
      | test_admin_wfa_all_01 | Payment Rejected        | Reopen -> 2nd Level Review | Additional Investigation Required                                                                                |                                                                                         | false            | true         |
      | test_admin_wfa_all_02 | 2nd Level Review        | Under Compliance Review    | Compliance Review needed                                                                                         |                                                                                         | false            | true         |
      | test_admin_wfa_all_02 | Under Compliance Review | False Positive             | False Positive                                                                                                   | FM - Hits in the message field, no other parts of the message relate to the hit content | false            | true         |

  Scenario Outline: Verify Alert workflow from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "<user>"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field            | value                |
      | Processing Group | WLM Processing Group |
      | Data Source      | SWIFT                |
      | 39_text          | Syrien               |
      | organisation     | B2BC                 |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 23/12/2025 |
    And I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<To Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | user                  | From Status      | To Status                  | reason                                      | outcome                                                                                 | documentAttached | assignedUser |
      | test_admin_wfa_all_01 | Ready            | RFI Raised                 | Information Required                        |                                                                                         | false            | true         |
      | test_admin_wfa_all_02 | RFI Raised       | Payment Blocked            | Other                                       | TM - Potential match to hits in the message field                                       | true             | false        |
      | test_admin_wfa_all_01 | Payment Blocked  | Reopen -> 2nd Level Review | Additional Investigation Required           |                                                                                         | false            | true         |
      | test_admin_wfa_all_02 | 2nd Level Review | RFI Raised                 | Information Required                        |                                                                                         | false            | true         |
      | test_admin_wfa_all_01 | RFI Raised       | Payment Rejected           | Match, Payment Rejected – Insufficient Data |                                                                                         | false            | false        |
      | test_admin_wfa_all_01 | Payment Rejected | Reopen -> 2nd Level Review | Additional Investigation Required           |                                                                                         | false            | true         |
      | test_admin_wfa_all_02 | 2nd Level Review | RFI Raised                 | Information Required                        |                                                                                         | false            | true         |
      | test_admin_wfa_all_01 | RFI Raised       | Payment Released           | False Positive                              | FM - Hits in the message field, no other parts of the message relate to the hit content | false            | false        |
      | test_admin_wfa_all_01 | Payment Released | Reopen -> 2nd Level Review | Additional Investigation Required           |                                                                                         | false            | true         |
      | test_admin_wfa_all_02 | 2nd Level Review | RFI Raised                 | Information Required                        |                                                                                         | false            | true         |
      | test_admin_wfa_all_01 | RFI Raised       | Under Compliance Review    | Compliance Review needed                    | FM - Hits in the message field, no other parts of the message relate to the hit content | false            | true         |

  Scenario Outline: Verify Alert workflow from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "<user>"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field            | value                |
      | Processing Group | WLM Processing Group |
      | Data Source      | SWIFT                |
      | 39_text          | Syrien               |
      | organisation     | B2BC                 |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 23/12/2025 |
    And I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<To Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | user                  | From Status    | To Status        | reason           | outcome                                                                                 | documentAttached | assignedUser |
      | test_admin_wfa_all_01 | Ready          | False Positive   | False Positive . | FM - Hits in the message field, no other parts of the message relate to the hit content | true             | true         |
      | test_admin_wfa_all_02 | False Positive | Payment Released | False Positive   |                                                                                         | false            | false        |

  Scenario Outline: Verify Alert workflow from "<From Status>" to "<To Status>"
    Given I log into NetReveal as "<user>"
    When I perform the complete NetReveal alert creation process using adhoc lookup with the following fields:
      | field            | value                |
      | Processing Group | WLM Processing Group |
      | Data Source      | SWIFT                |
      | 39_text          | Syrien               |
      | organisation     | B2BC                 |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 23/12/2025 |
    And I filter results by "Alert Identifier" column with "" value
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<To Status>" on Alert Details Page
    And I search and select for "" user in "WLM Investigation Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page

    Examples:
      | user                  | From Status | To Status        | reason                                                                                                           | outcome                                                                                 | documentAttached | assignedUser |
      | test_admin_wfa_all_01 | Ready       | RFI Raised       | Information Required                                                                                             | FM - Hits in the message field, no other parts of the message relate to the hit content | true             | true         |
      | test_admin_wfa_all_02 | RFI Raised  | 2nd Level Review | Potential match to hits on “XXXX” and “XXXX” in the message field. Escalated for further review and disposition. |                                                                                         | true             | true         |









