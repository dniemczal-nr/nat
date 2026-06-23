#mvn clean verify -Dtags="@WFA_SINGLE" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@b2bc @Positive_Scenario @WFA_SINGLE @WFA_S&P&AM @JIRA-VSAML-39 @JIRA-VSAML-900 @Visa_Regression @WLM_Payment_Screening_Alert_workflows @Visa_Workflows

Feature: Verify WLM Payment Screening Alert workflows

  Background:
    Given I open NetReveal Environment

  @Outline_WlmPs1_A
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for payment screening detection using caas api with field "additionalMessageInfo" and value "NATIONAL INVESTMENT COMPANY OF IRAN"
    And I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Source        | Real Time             |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | user            | fromStatus       | toStatus         | reason                                                                                         | outcome                                           | documentAttached | assignedUser |
      | test_b2bc_sm_01 | Ready            | 2nd Level Review | Potential match to hits on in the message field. Escalated for further review and disposition. |                                                   | false            | true         |
      | test_b2bc_sm_01 | 2nd Level Review | RFI Raised       | Information Required                                                                           |                                                   | false            | true         |
      | test_b2bc_sm_01 | RFI Raised       | 2nd Level Review | Potential match to hits on in the message field. Escalated for further review and disposition. |                                                   | true             | true         |
      | test_b2bc_sm_01 | 2nd Level Review | Payment Blocked  | Other                                                                                          | TM - Potential match to hits in the message field | false            | false        |
   #   | test_b2bc_sm_01 | Payment Blocked  | Reopen -> 2nd Level Review | Additional Investigation Required                                                              |                                                                                         | false            | true         |
  #    | test_b2bc_sm_01 | Payment Rejected | Reopen -> 2nd Level Review | Additional Investigation Required                                                              |                                                                                         | false            | true         |

  @Outline_WlmPs1_B
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for payment screening detection using caas api with field "additionalMessageInfo" and value "NATIONAL INVESTMENT COMPANY OF IRAN"
    And I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Source        | Real Time             |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | user            | fromStatus       | toStatus         | reason                                                                                         | outcome                                           | documentAttached | assignedUser |
      | test_b2bc_sm_01 | Ready            | 2nd Level Review | Potential match to hits on in the message field. Escalated for further review and disposition. |                                                   | false            | true         |
      | test_b2bc_sm_01 | 2nd Level Review | Payment Rejected | Match, Payment Rejected – Insufficient Data                                                    | TM - Potential match to hits in the message field | true             | false        |

  @Outline_WlmPs1_C
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for payment screening detection using caas api with field "additionalMessageInfo" and value "NATIONAL INVESTMENT COMPANY OF IRAN"
    And I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Source        | Real Time             |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | user            | fromStatus       | toStatus         | reason                                                                                         | outcome                                                                                 | documentAttached | assignedUser |
      | test_b2bc_sm_01 | Ready            | 2nd Level Review | Potential match to hits on in the message field. Escalated for further review and disposition. |                                                                                         | false            | true         |
      | test_b2bc_sm_01 | 2nd Level Review | False Positive   | False Positive                                                                                 | FM - Hits in the message field, no other parts of the message relate to the hit content | true             | false        |

  @Outline_WlmPs1_D
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for payment screening detection using caas api with field "additionalMessageInfo" and value "NATIONAL INVESTMENT COMPANY OF IRAN"
    And I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Source        | Real Time             |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | user            | fromStatus              | toStatus                | reason                                                                                         | outcome                                           | documentAttached | assignedUser |
      | test_b2bc_sm_01 | Ready                   | 2nd Level Review        | Potential match to hits on in the message field. Escalated for further review and disposition. |                                                   | false            | true         |
      | test_b2bc_sm_01 | 2nd Level Review        | Under Compliance Review | Compliance Review needed                                                                       |                                                   | false            | true         |
      | test_b2bc_sm_01 | Under Compliance Review | Payment Blocked         | Other                                                                                          | TM - Potential match to hits in the message field | true             | false        |
#       | test_b2bc_sm_01 | Payment Blocked         | Reopen -> 2nd Level Review | Additional Investigation Required                                                              |                                                                                         | false            | true         |
   #      | test_b2bc_sm_01 | Payment Rejected        | Reopen -> 2nd Level Review | Additional Investigation Required                                                              |                                                                                         | false            | true         |

  @Outline_WlmPs1_E
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for payment screening detection using caas api with field "additionalMessageInfo" and value "NATIONAL INVESTMENT COMPANY OF IRAN"
    And I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Source        | Real Time             |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | user            | fromStatus              | toStatus                | reason                                                                                         | outcome                                                                                 | documentAttached | assignedUser |
      | test_b2bc_sm_01 | Ready                   | 2nd Level Review        | Potential match to hits on in the message field. Escalated for further review and disposition. |                                                                                         | false            | true         |
      | test_b2bc_sm_01 | 2nd Level Review        | Under Compliance Review | Compliance Review needed                                                                       |                                                                                         | false            | true         |
      | test_b2bc_sm_01 | Under Compliance Review | False Positive          | False Positive                                                                                 | FM - Hits in the message field, no other parts of the message relate to the hit content | true             | false        |

  @Outline_WlmPs1_F
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for payment screening detection using caas api with field "additionalMessageInfo" and value "NATIONAL INVESTMENT COMPANY OF IRAN"
    And I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Source        | Real Time             |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | user            | fromStatus | toStatus        | reason               | outcome                                           | documentAttached | assignedUser |
      | test_b2bc_sm_01 | Ready      | RFI Raised      | Information Required |                                                   | false            | true         |
      | test_b2bc_sm_01 | RFI Raised | Payment Blocked | Other                | TM - Potential match to hits in the message field | true             | false        |
      # | test_b2bc_sm_01 | Payment Blocked  | Reopen -> 2nd Level Review | Additional Investigation Required           |                                                                                         | false            | true         |
      # | test_b2bc_sm_01 | Payment Rejected | Reopen -> 2nd Level Review | Additional Investigation Required           |                                                                                         | false            | true         |
      # | test_b2bc_sm_01 | Payment Released | Reopen -> 2nd Level Review | Additional Investigation Required           |                                                                                         | false            | true         |

  @Outline_WlmPs1_G
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for payment screening detection using caas api with field "additionalMessageInfo" and value "NATIONAL INVESTMENT COMPANY OF IRAN"
    And I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Source        | Real Time             |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | user            | fromStatus       | toStatus                | reason                                                                                         | outcome                                                                                 | documentAttached | assignedUser |
      | test_b2bc_sm_01 | Ready            | 2nd Level Review        | Potential match to hits on in the message field. Escalated for further review and disposition. |                                                                                         | false            | true         |
      | test_b2bc_sm_01 | 2nd Level Review | RFI Raised              | Information Required                                                                           |                                                                                         | false            | true         |
      | test_b2bc_sm_01 | RFI Raised       | Under Compliance Review | Compliance Review needed                                                                       | FM - Hits in the message field, no other parts of the message relate to the hit content | true             | true         |

  @Outline_WlmPs1_H
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for payment screening detection using caas api with field "additionalMessageInfo" and value "NATIONAL INVESTMENT COMPANY OF IRAN"
    And I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Source        | Real Time             |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | user            | fromStatus       | toStatus         | reason                                                                                         | outcome                                                                                 | documentAttached | assignedUser |
      | test_b2bc_sm_01 | Ready            | 2nd Level Review | Potential match to hits on in the message field. Escalated for further review and disposition. |                                                                                         | false            | true         |
      | test_b2bc_sm_01 | 2nd Level Review | RFI Raised       | Information Required                                                                           |                                                                                         | false            | true         |
      | test_b2bc_sm_01 | RFI Raised       | Payment Released | False Positive                                                                                 | FM - Hits in the message field, no other parts of the message relate to the hit content | true             | false        |

  @Outline_WlmPs1_I
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for payment screening detection using caas api with field "additionalMessageInfo" and value "NATIONAL INVESTMENT COMPANY OF IRAN"
    And I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Source        | Real Time             |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | user            | fromStatus       | toStatus         | reason                                                                                         | outcome                                           | documentAttached | assignedUser |
      | test_b2bc_sm_01 | Ready            | 2nd Level Review | Potential match to hits on in the message field. Escalated for further review and disposition. |                                                   | false            | true         |
      | test_b2bc_sm_01 | 2nd Level Review | RFI Raised       | Information Required                                                                           |                                                   | false            | true         |
      | test_b2bc_sm_01 | RFI Raised       | Payment Rejected | Match, Payment Rejected – Insufficient Data                                                    | TM - Potential match to hits in the message field | true             | false        |

  @Outline_WlmPs1_J
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for payment screening detection using caas api with field "additionalMessageInfo" and value "NATIONAL INVESTMENT COMPANY OF IRAN"
    And I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Source        | Real Time             |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | user            | fromStatus     | toStatus         | reason         | outcome                                                                                 | documentAttached | assignedUser |
      | test_b2bc_sm_01 | Ready          | False Positive   | False Positive | FM - Hits in the message field, no other parts of the message relate to the hit content | false            | false        |
      | test_b2bc_sm_01 | False Positive | Payment Released | False Positive |                                                                                         | false            | false        |

  @Outline_WlmPs1_K
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for payment screening detection using caas api with field "additionalMessageInfo" and value "NATIONAL INVESTMENT COMPANY OF IRAN"
    And I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Source        | Real Time             |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | user            | fromStatus | toStatus         | reason                                                                                         | outcome                                                                                 | documentAttached | assignedUser |
      | test_b2bc_sm_01 | Ready      | RFI Raised       | Information Required                                                                           | FM - Hits in the message field, no other parts of the message relate to the hit content | true             | true         |
      | test_b2bc_sm_01 | RFI Raised | 2nd Level Review | Potential match to hits on in the message field. Escalated for further review and disposition. |                                                                                         | true             | true         |

  @Outline_WlmPs1_L
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for payment screening detection using caas api with field "additionalMessageInfo" and value "NATIONAL INVESTMENT COMPANY OF IRAN"
    And I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Source        | Real Time             |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | user            | fromStatus | toStatus       | reason               | outcome                                                                                 | documentAttached | assignedUser |
      | test_b2bc_sm_01 | Ready      | RFI Raised     | Information Required |                                                                                         | false            | true         |
      | test_b2bc_sm_01 | RFI Raised | False Positive | False Positive       | FM - Hits in the message field, no other parts of the message relate to the hit content | true             | false        |


  @Outline_WlmPs1_M
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for payment screening detection using caas api with field "additionalMessageInfo" and value "NATIONAL INVESTMENT COMPANY OF IRAN"
    And I log into NetReveal as "<user>"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value                 |
      | Source        | Real Time             |
      | Type/Sub-Type | Transaction Filtering |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Payment ID" column with "" value
    And I filter results by "Transaction Filtering" in typeSubType dropdown
    And I select the first available alert on My Alerts Page
    And I perform an outcome action with outcome value "<outcome>" if required for the payment screening alerts
    And I navigate and attach document on Alert Details Page for payment screening if document attach is required "<documentAttached>"
    Then I assert that remembered document is present on Alert Details Page if "<documentAttached>" is true
    When I select key action "<toStatus>" on Alert Details Page
    And I search and select for "" user in "B2BC Sanctions Manager Group" group on the Search EIM User Page if user assigned is required "<assignedUser>"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    And I assert that following from status: "<fromStatus>" is present on Alert Audit Log page
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | user            | fromStatus              | toStatus                | reason                                                                                         | outcome                                           | documentAttached | assignedUser |
      | test_b2bc_sm_01 | Ready                   | 2nd Level Review        | Potential match to hits on in the message field. Escalated for further review and disposition. |                                                   | false            | true         |
      | test_b2bc_sm_01 | 2nd Level Review        | Under Compliance Review | Compliance Review needed                                                                       |                                                   | false            | true         |
      | test_b2bc_sm_01 | Under Compliance Review | Payment Rejected        | Match, Payment Rejected – Insufficient Data                                                    | TM - Potential match to hits in the message field | true             | false        |
