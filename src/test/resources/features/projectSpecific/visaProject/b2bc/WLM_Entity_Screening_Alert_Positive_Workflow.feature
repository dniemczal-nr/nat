#mvn clean verify -Dtags="@WFA_SINGLE" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=visa_qa4 -Dheadless=true
# reopen testcase will be no longer part of entity screening workflow
@Positive_Scenario @Visa_Regression @WFA_SINGLE @Visa_Entity_Screening_Alert_Positive_Workflow @Visa_Workflows
Feature: Verify alert workflow for Entity Screening for B2BC workflow

  Background:
    Given I open NetReveal Environment

  @Outline_WlmEs1_A
  Scenario Outline: Verify alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId                | user            | fromStatus              | toStatus                | reason                                                                                            | outcome                            | documentAttached | assignedUser |
      | VSAML-1501,VSAML-1605 | test_b2bc_sm_01 | Ready                   | 2nd Level Review        | Name and country match. Potential match to a sanctions list. Escalating alert for further review. |                                    | false            | true         |
      | VSAML-1585            | test_b2bc_sm_01 | 2nd Level Review        | RFI Raised              | Information Required                                                                              | Close name match and country match | true             | true         |
      | VSAML-1575            | test_b2bc_sm_01 | RFI Raised              | Enhanced Due Diligence  | Match, Enhanced Due Diligence needed                                                              |                                    | false            | false        |
      | VSAML-1588            | test_b2bc_sm_01 | Enhanced Due Diligence  | Under Compliance Review | Compliance Review needed                                                                          |                                    | false            | true         |
      | VSAML-1584            | test_b2bc_sm_01 | Under Compliance Review | Closed                  | Closed as false positive due to country and full name mismatch between Party and all Hit Name/s and Alias/es.                                                                   | Name match and country mismatch    | false            | false        |

  @Outline_WlmEs1_B
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus       | toStatus         | reason                                                                                            | outcome                | documentAttached | assignedUser |
      | VSAML-1571 | test_b2bc_sm_01 | Ready            | 2nd Level Review | Name and country match. Potential match to a sanctions list. Escalating alert for further review. |                        | false            | true         |
      | VSAML-1583 | test_b2bc_sm_01 | 2nd Level Review | Entity Rejected  | Sanction Match                                                                                    | Name and country match | true             | false        |
     # | VSAML-1595 | test_b2bc_sm_01 | Entity Rejected         | Reopen -> 2nd Level Review | Additional Investigation Required                                                              |                                    | false            | false        |
     # | VSAML-1594 | test_b2bc_sm_01 | Closed with Issue       | Reopen -> 2nd Level Review | Other                                                                                          |                                    | false            | true         |

  @Outline_WlmEs1_C
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus              | toStatus                | reason                                                                                            | outcome                            | documentAttached | assignedUser |
      | VSAML-1571 | test_b2bc_sm_01 | Ready                   | 2nd Level Review        | Name and country match. Potential match to a sanctions list. Escalating alert for further review. |                                    | false            | true         |
      | VSAML-1582 | test_b2bc_sm_01 | 2nd Level Review        | Under Compliance Review | Compliance Review needed                                                                          |                                    | true             | true         |
      | VSAML-1586 | test_b2bc_sm_01 | Under Compliance Review | Closed with Issue       | Sanction Match                                                                                    | Close name match and country match | true             | false        |

  @Outline_WlmEs1_D
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus              | toStatus                | reason                                                                                            | outcome                         | documentAttached | assignedUser |
      | VSAML-1571 | test_b2bc_sm_01 | Ready                   | 2nd Level Review        | Name and country match. Potential match to a sanctions list. Escalating alert for further review. |                                 | false            | true         |
      | VSAML-1582 | test_b2bc_sm_01 | 2nd Level Review        | Under Compliance Review | Compliance Review needed                                                                          |                                 | true             | true         |
      | VSAML-1587 | test_b2bc_sm_01 | Under Compliance Review | False Positive          | False Positive                                                                                    | Name mismatch and country match | true             | false        |


  @Outline_WlmEs1_E
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus     | toStatus       | reason         | outcome                                 | documentAttached | assignedUser |
      | VSAML-1569 | test_b2bc_sm_01 | Ready          | False Positive | False Positive | Name mismatch and country match         | false            | false        |
      | VSAML-1574 | test_b2bc_sm_01 | False Positive | Closed         | False Positive | Partial name match and country mismatch | false            | false        |
    #  | VSAML-1593 | test_b2bc_sm_01 | Closed           | Reopen -> 2nd Level Review | Additional Investigation Required |                                         | false            | true         |

  @Outline_WlmEs1_F
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus       | toStatus         | reason                                                                                            | outcome                         | documentAttached | assignedUser |
      | VSAML-1571 | test_b2bc_sm_01 | Ready            | 2nd Level Review | Name and country match. Potential match to a sanctions list. Escalating alert for further review. |                                 | false            | true         |
      | VSAML-1579 | test_b2bc_sm_01 | 2nd Level Review | False Positive   | False Positive                                                                                    | Name mismatch and country match | true             | false        |

  @Outline_WlmEs1_G
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus     | toStatus       | reason               | outcome                                 | documentAttached | assignedUser |
      | VSAML-1570 | test_b2bc_sm_01 | Ready          | RFI Raised     | Information Required |                                         | false            | true         |
      | VSAML-1572 | test_b2bc_sm_01 | RFI Raised     | False Positive | False Positive       | Name mismatch and country match         | true             | false        |
      | VSAML-1574 | test_b2bc_sm_01 | False Positive | Closed         | False Positive       | Partial name match and country mismatch | false            | false        |
     # | VSAML-1593 | test_b2bc_sm_01 | Close            | Reopen -> 2nd Level Review | Additional Investigation Required |                                         | false            | true         |

  @Outline_WlmEs1_H
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus       | toStatus         | reason                                                                                            | outcome                | documentAttached | assignedUser |
      | VSAML-1571 | test_b2bc_sm_01 | Ready            | 2nd Level Review | Name and country match. Potential match to a sanctions list. Escalating alert for further review. |                        | false            | true         |
      | VSAML-1580 | test_b2bc_sm_01 | 2nd Level Review | RFI Raised       | Information Required                                                                              |                        | true             | true         |
      | VSAML-1577 | test_b2bc_sm_01 | RFI Raised       | Entity Rejected  | Sanction Match                                                                                    | Name and country match | true             | false        |

  @Outline_WlmEs1_I
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus             | toStatus               | reason                                                                                            | outcome                            | documentAttached | assignedUser |
      | VSAML-1502 | test_b2bc_sm_01 | Ready                  | 2nd Level Review       | Name and country match. Potential match to a sanctions list. Escalating alert for further review. |                                    | false            | true         |
      | VSAML-1578 | test_b2bc_sm_01 | 2nd Level Review       | Enhanced Due Diligence | Match, Enhanced Due Diligence needed                                                              |                                    | true             | false        |
      | VSAML-1590 | test_b2bc_sm_01 | Enhanced Due Diligence | Closed with Issue      | Sanction Match                                                                                    | Close name match and country match | true             | false        |

  @Outline_WlmEs1_J
  Scenario Outline: Verify Alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus             | toStatus               | reason                                                                                            | outcome                   | documentAttached | assignedUser |
      | VSAML-1502 | test_b2bc_sm_01 | Ready                  | 2nd Level Review       | Name and country match. Potential match to a sanctions list. Escalating alert for further review. |                           | false            | true         |
      | VSAML-1578 | test_b2bc_sm_01 | 2nd Level Review       | Enhanced Due Diligence | Match, Enhanced Due Diligence needed                                                              |                           | true             | false        |
      | VSAML-1591 | test_b2bc_sm_01 | Enhanced Due Diligence | Closed                 | Client request                                                                                    | Name and country mismatch | false            | false        |

  @Outline_WlmEs1_K
  Scenario Outline: Verify alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus | toStatus        | reason               | outcome                            | documentAttached | assignedUser |
      | VSAML-1501 | test_b2bc_sm_01 | Ready      | RFI Raised      | Information Required |                                    | false            | true         |
      | VSAML-1595 | test_b2bc_sm_01 | RFI Raised | Entity Rejected | Sanction Match       | Close name match and country match | true             | false        |

  @Outline_WlmEs1_L
  Scenario Outline: Verify alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus | toStatus         | reason                                                                                             | outcome                            | documentAttached | assignedUser |
      | VSAML-1501 | test_b2bc_sm_01 | Ready      | RFI Raised       | Information Required                                                                               |                                    | false            | true         |
      | VSAML-1573 | test_b2bc_sm_01 | RFI Raised | 2nd Level Review | Name and country match. Potential match to a sanctions list. Escalating alert for further review. | Close name match and country match | true             | true         |

  @Outline_WlmEs1_M
  Scenario Outline: Verify alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus | toStatus   | reason                          | outcome                   | documentAttached | assignedUser |
      | VSAML-1501 | test_b2bc_sm_01 | Ready      | RFI Raised | Information Required            |                           | false            | true         |
      | VSAML-1576 | test_b2bc_sm_01 | RFI Raised | Closed     | FP-Country & Full Name Mismatch | Name and country mismatch | true             | true         |

  @Outline_WlmEs1_N
  Scenario Outline: Verify alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus       | toStatus         | reason                                                                                            | outcome                                 | documentAttached | assignedUser |
      | VSAML-1501 | test_b2bc_sm_01 | Ready            | 2nd Level Review | Name and country match. Potential match to a sanctions list. Escalating alert for further review. |                                         | false            | true         |
      | VSAML-1581 | test_b2bc_sm_01 | 2nd Level Review | Closed           | Information Required                                                                              | Partial name match and country mismatch | true             | true         |

  @Outline_WlmEs1_O
  Scenario Outline: Verify alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
      | jiraId     | user            | fromStatus             | toStatus               | reason                                                                                            | outcome | documentAttached | assignedUser |
      | VSAML-1501 | test_b2bc_sm_01 | Ready                  | 2nd Level Review       | Name and country match. Potential match to a sanctions list. Escalating alert for further review. |         | false            | true         |
      | VSAML-1578 | test_b2bc_sm_01 | 2nd Level Review       | Enhanced Due Diligence | Match, Enhanced Due Diligence needed                                                              |         | true             | false        |
      | VSAML-1589 | test_b2bc_sm_01 | Enhanced Due Diligence | 2nd Level Review       | Sanction List Name Match - Alert Escalated                                                        |         | true             | true         |

  @Outline_WlmEs1_P
  Scenario Outline: Verify alert workflow from "<fromStatus>" to "<toStatus>" for jira id "<jiraId>"
    Given  I created a entity alert using caas api with following details:
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field         | value           |
      | Source        | Real Time       |
      | Type/Sub-Type | Sanctions & PEP |
    And I clear filters from Matching Alerts table on All Alerts Page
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
    And I assert that following from status "<fromStatus>" is present on Alert Audit Log page for entity workflow when moved to Status "<toStatus>"
    And I assert that following to status: "<toStatus>" is present on Alert Audit Log page

    Examples:
      | jiraId     | user            | fromStatus              | toStatus                | reason                                                                                            | outcome                            | documentAttached | assignedUser |
      | VSAML-1501 | test_b2bc_sm_02 | Ready                   | 2nd Level Review        | Name and country match. Potential match to a sanctions list. Escalating alert for further review. |                                    | false            | true         |
      | VSAML-1582 | test_b2bc_sm_02 | 2nd Level Review        | Under Compliance Review | Compliance Review needed                                                                          |                                    | true             | true         |
      | VSAML-1592 | test_b2bc_sm_02 | Under Compliance Review | Entity Rejected         | Sanction Match                                                                                    | Close name match and country match | true             | false        |
