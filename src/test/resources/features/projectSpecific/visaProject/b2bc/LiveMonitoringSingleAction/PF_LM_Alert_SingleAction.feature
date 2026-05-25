#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_PF_LM @Visa_WFA_SINGLE @Visa_B2BC @Visa_PF_LM_Alert_SingleAction @Visa_Workflows @Visa_Regression_Small
Feature: Verify single action workflow for B2BC Live Monitoring alert

  Background:
    Given I open NetReveal Environment

  @Outline_PfLmSingleA
  Scenario Outline: <Jira Id> Verify live monitoring alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for live monitor screening alert using caas api
      | fieldName               | expectedValue |
      | uniqueAction            | Original      |
      | uniqueTransactionType   | Original      |
      | uniquePaymentType       | P2A           |
      | uniqueAmount            | 4300          |
      | uniqueBaseAmt           | 4300          |
      | uniqueRescreeningFlag   | false         |
      | uniqueContraPaymentFlag | false         |
      | uniqueEntityType        | PayerBank     |
      | uniqueBic               | BIC_HF01      |
      | uniqueId                | PID_HF01      |
      | uniquePaymentDate       | 2025-12-01    |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Fraud - Payment" on All Alerts Page
    And I am searching for all alerts created today
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on All Alerts Page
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

    Examples:
      | Jira Id    | user            | fromStatus       | toStatus         | reason                | isDocumentAttachedRequired | assignedUser |
      | VSAML-1704 | test_b2bc_sm_01 | Ready            | In Process       | Other                 | false                      | false        |
      | VSAML-1708 | test_b2bc_sm_01 | In Process       | 2nd Level Review | Second opinion needed | false                      | true         |
      | VSAML-1709 | test_b2bc_sm_02 | 2nd Level Review | Payment Released | Non Suspicious        | true                       | false        |
  #    | VSAML-1714 | test_b2bc_sm_01 | Payment Released        | Reopen -> 2nd Level Review | Additional Investigation Required | false                      | true         |
  #  | VSAML-1994 | test_b2bc_sm_01 | Payment Rejected        | Reopen -> 2nd Level Review | Additional Investigation Required | false                      | true         |


  @Outline_PfLmSingleB
  Scenario Outline: <Jira Id> Verify live monitoring alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for live monitor screening alert using caas api
      | fieldName               | expectedValue |
      | uniqueAction            | Original      |
      | uniqueTransactionType   | Original      |
      | uniquePaymentType       | P2A           |
      | uniqueAmount            | 4300          |
      | uniqueBaseAmt           | 4300          |
      | uniqueRescreeningFlag   | false         |
      | uniqueContraPaymentFlag | false         |
      | uniqueEntityType        | PayerBank     |
      | uniqueBic               | BIC_HF01      |
      | uniqueId                | PID_HF01      |
      | uniquePaymentDate       | 2025-12-01    |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Fraud - Payment" on All Alerts Page
    And I am searching for all alerts created today
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on All Alerts Page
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

    Examples:
      | Jira Id    | user            | fromStatus              | toStatus                | reason                   | isDocumentAttachedRequired | assignedUser |
      | VSAML-1704 | test_b2bc_sm_01 | Ready                   | In Process              | Other                    | false                      | false        |
      | VSAML-1708 | test_b2bc_sm_01 | In Process              | 2nd Level Review        | Second opinion needed    | false                      | true         |
      | VSAML-1711 | test_b2bc_sm_01 | 2nd Level Review        | Under Compliance Review | Compliance Review needed | true                       | true         |
      | VSAML-1999 | test_b2bc_sm_02 | Under Compliance Review | Payment Rejected        | Suspicious               | true                       | false        |

  @Outline_PfLmSingleC
  Scenario Outline: <Jira Id> Verify live monitoring alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for live monitor screening alert using caas api
      | fieldName               | expectedValue |
      | uniqueAction            | Original      |
      | uniqueTransactionType   | Original      |
      | uniquePaymentType       | P2A           |
      | uniqueAmount            | 4300          |
      | uniqueBaseAmt           | 4300          |
      | uniqueRescreeningFlag   | false         |
      | uniqueContraPaymentFlag | false         |
      | uniqueEntityType        | PayerBank     |
      | uniqueBic               | BIC_HF01      |
      | uniqueId                | PID_HF01      |
      | uniquePaymentDate       | 2025-12-01    |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Fraud - Payment" on All Alerts Page
    And I am searching for all alerts created today
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on All Alerts Page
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

    Examples:
      | Jira Id      | user            | fromStatus       | toStatus         | reason               | isDocumentAttachedRequired | assignedUser |
      | R_VSAML-1704 | test_b2bc_sm_01 | Ready            | In Process       | Other                | false                      | false        |
      | VSAML-1996   | test_b2bc_sm_01 | In Process       | RFI Raised       | Information Required | false                      | true         |
      | VSAML-1710   | test_b2bc_sm_02 | RFI Raised       | Payment Released | Non Suspicious       | true                       | false        |
      | VSAML-1998   | test_b2bc_sm_02 | 2nd Level Review | Payment Rejected | Suspicious           | false                      | false        |

  @Outline_PfLmSingleD
  Scenario Outline: <Jira Id> Verify live monitoring alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for live monitor screening alert using caas api
      | fieldName               | expectedValue |
      | uniqueAction            | Original      |
      | uniqueTransactionType   | Original      |
      | uniquePaymentType       | P2A           |
      | uniqueAmount            | 4300          |
      | uniqueBaseAmt           | 4300          |
      | uniqueRescreeningFlag   | false         |
      | uniqueContraPaymentFlag | false         |
      | uniqueEntityType        | PayerBank     |
      | uniqueBic               | BIC_HF01      |
      | uniqueId                | PID_HF01      |
      | uniquePaymentDate       | 2025-12-01    |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Fraud - Payment" on All Alerts Page
    And I am searching for all alerts created today
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on All Alerts Page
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

    Examples:
      | Jira Id    | user            | fromStatus       | toStatus         | reason                | isDocumentAttachedRequired | assignedUser |
      | VSAML-1704 | test_b2bc_sm_01 | Ready            | In Process       | Other                 | false                      | false        |
      | VSAML-1708 | test_b2bc_sm_01 | In Process       | 2nd Level Review | Second opinion needed | false                      | true         |
      | VSAML-1998 | test_b2bc_sm_02 | 2nd Level Review | Payment Rejected | Suspicious            | false                      | false        |


  @Outline_PfLmSingleE
  Scenario Outline: <Jira Id> Verify live monitoring alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for live monitor screening alert using caas api
      | fieldName               | expectedValue |
      | uniqueAction            | Original      |
      | uniqueTransactionType   | Original      |
      | uniquePaymentType       | P2A           |
      | uniqueAmount            | 4300          |
      | uniqueBaseAmt           | 4300          |
      | uniqueRescreeningFlag   | false         |
      | uniqueContraPaymentFlag | false         |
      | uniqueEntityType        | PayerBank     |
      | uniqueBic               | BIC_HF01      |
      | uniqueId                | PID_HF01      |
      | uniquePaymentDate       | 2025-12-01    |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Fraud - Payment" on All Alerts Page
    And I am searching for all alerts created today
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on All Alerts Page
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

    Examples:
      | Jira Id      | user            | fromStatus              | toStatus                | reason                   | isDocumentAttachedRequired | assignedUser |
      | R_VSAML-1704 | test_b2bc_sm_01 | Ready                   | In Process              | Other                    | false                      | false        |
      | VSAML-1707   | test_b2bc_sm_01 | In Process              | Under Compliance Review | Compliance Review needed | false                      | false        |
      | VSAML-1713   | test_b2bc_sm_02 | Under Compliance Review | Payment Released        | Other                    | true                       | false        |

  @Outline_PfLmSingleF
  Scenario Outline: <Jira Id> Verify live monitoring alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for live monitor screening alert using caas api
      | fieldName               | expectedValue |
      | uniqueAction            | Original      |
      | uniqueTransactionType   | Original      |
      | uniquePaymentType       | P2A           |
      | uniqueAmount            | 4300          |
      | uniqueBaseAmt           | 4300          |
      | uniqueRescreeningFlag   | false         |
      | uniqueContraPaymentFlag | false         |
      | uniqueEntityType        | PayerBank     |
      | uniqueBic               | BIC_HF01      |
      | uniqueId                | PID_HF01      |
      | uniquePaymentDate       | 2025-12-01    |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Fraud - Payment" on All Alerts Page
    And I am searching for all alerts created today
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on All Alerts Page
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

    Examples:
      | Jira Id      | user            | fromStatus | toStatus         | reason         | isDocumentAttachedRequired | assignedUser |
      | R_VSAML-1704 | test_b2bc_sm_01 | Ready      | In Process       | Other          | false                      | false        |
      | VSAML-1997   | test_b2bc_sm_02 | In Process | Payment Released | Non Suspicious | false                      | false        |

  @Outline_PfLmSingleG
  Scenario Outline: <Jira Id> Verify live monitoring alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for live monitor screening alert using caas api
      | fieldName               | expectedValue |
      | uniqueAction            | Original      |
      | uniqueTransactionType   | Original      |
      | uniquePaymentType       | P2A           |
      | uniqueAmount            | 4300          |
      | uniqueBaseAmt           | 4300          |
      | uniqueRescreeningFlag   | false         |
      | uniqueContraPaymentFlag | false         |
      | uniqueEntityType        | PayerBank     |
      | uniqueBic               | BIC_HF01      |
      | uniqueId                | PID_HF01      |
      | uniquePaymentDate       | 2025-12-01    |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Fraud - Payment" on All Alerts Page
    And I am searching for all alerts created today
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on All Alerts Page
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

    Examples:
      | Jira Id      | user            | fromStatus       | toStatus         | reason                | isDocumentAttachedRequired | assignedUser |
      | R_VSAML-1704 | test_b2bc_sm_01 | Ready            | In Process       | Other                 | false                      | false        |
      | R_VSAML-1996 | test_b2bc_sm_02 | In Process       | RFI Raised       | Information Required  | false                      | true         |
      | VSAML-1712   | test_b2bc_sm_02 | RFI Raised       | 2nd Level Review | Second opinion needed | true                       | true         |
      | VSAML-2024   | test_b2bc_sm_02 | 2nd Level Review | RFI Raised       | Information Required  | false                      | true         |
      | VSAML-1706   | test_b2bc_sm_01 | RFI Raised       | Payment Rejected | Suspicious            | true                       | false        |

  @Outline_PfLmSingleH
  Scenario Outline: <Jira Id> Verify live monitoring alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for live monitor screening alert using caas api
      | fieldName               | expectedValue |
      | uniqueAction            | Original      |
      | uniqueTransactionType   | Original      |
      | uniquePaymentType       | P2A           |
      | uniqueAmount            | 4300          |
      | uniqueBaseAmt           | 4300          |
      | uniqueRescreeningFlag   | false         |
      | uniqueContraPaymentFlag | false         |
      | uniqueEntityType        | PayerBank     |
      | uniqueBic               | BIC_HF01      |
      | uniqueId                | PID_HF01      |
      | uniquePaymentDate       | 2025-12-01    |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Fraud - Payment" on All Alerts Page
    And I am searching for all alerts created today
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on All Alerts Page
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

    Examples:
      | Jira Id      | user            | fromStatus | toStatus                | reason                   | isDocumentAttachedRequired | assignedUser |
      | R_VSAML-1704 | test_b2bc_sm_01 | Ready      | In Process              | Other                    | false                      | false        |
      | R_VSAML-1996 | test_b2bc_sm_02 | In Process | RFI Raised              | Information Required     | false                      | true         |
      | VSAML-1705   | test_b2bc_sm_02 | RFI Raised | Under Compliance Review | Compliance Review needed | true                       | true         |

  @Outline_PfLmSingleI
  Scenario Outline: <Jira Id> Verify live monitoring alert workflow from "<fromStatus>" to "<toStatus>"
    Given I create alert for live monitor screening alert using caas api
      | fieldName               | expectedValue |
      | uniqueAction            | Original      |
      | uniqueTransactionType   | Original      |
      | uniquePaymentType       | P2A           |
      | uniqueAmount            | 4300          |
      | uniqueBaseAmt           | 4300          |
      | uniqueRescreeningFlag   | false         |
      | uniqueContraPaymentFlag | false         |
      | uniqueEntityType        | PayerBank     |
      | uniqueBic               | BIC_HF01      |
      | uniqueId                | PID_HF01      |
      | uniquePaymentDate       | 2025-12-01    |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Fraud - Payment" on All Alerts Page
    And I am searching for all alerts created today
    And I filter the results by "Payment ID" column with "" value
    And I select the first available alert on All Alerts Page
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

    Examples:
      | Jira Id      | user            | fromStatus               | toStatus                 | reason                            | isDocumentAttachedRequired | assignedUser |
      | R_VSAML-1704 | test_b2bc_sm_01 | Ready                    | In Process               | Other                             | false                      | false        |
      | VSAML-1715   | test_b2bc_sm_02 | In Process               | Source Rejected/Recalled | Other                             | false                      | false        |
      | VSAML-2007   | test_b2bc_sm_02 | Source Rejected/Recalled | Reopen -> Ready          | Additional Investigation Required | false                      | true         |
      | VSAML-1995   | test_b2bc_sm_02 | Ready                    | Source Rejected/Recalled | Other                             | false                      | false        |