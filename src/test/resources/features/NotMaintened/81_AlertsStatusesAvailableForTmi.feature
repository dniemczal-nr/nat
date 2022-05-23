#mvn clean verify -Dtags="@81" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0732 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@XX-11" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@EBE000320-2086
@ignore
@NetReveal
@P2
@81
@EBE000320-2459

Feature: Check that alert statuses available on All Alerts screen are matching selected Type/Sub-Type domain

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"

  @81-1
  @Positive
  Scenario Outline: Verify if admin user sees correctly active and inactive alert statuses in regards to chosen domain on All Alerts screen
    When I switch All Alerts screen view to "Generic"
    Then I assert that screen ID of the page contains: "iAlertsSearch"
    When I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Type/Sub-Type          | <Type/Sub-Type>   |
      | Created Between (From) | 01/01/2018        |
      | Active/Inactive        | <Active/Inactive> |
    Then I assert that "Status" dropdown contains only options: "<options>" on All Alerts screen
    And I am on Main Menu
    And I log out
    Examples:
      | Type/Sub-Type               | Active/Inactive | options                                                                                                                                                                                                                                   |
      | AML                         | Active          | Escalated, Linked, New, Triage                                                                                                                                                                                                            |
      | AML                         | Inactive        | Closed Non Suspicious, Closed Suspicious, Closed by Risk Event Triage, Linked Closed                                                                                                                                                      |
      | AML - Correspondent Banking | Active          | Escalated, Linked, New, Triage                                                                                                                                                                                                            |
      | AML - Correspondent Banking | Inactive        | Closed Non Suspicious, Closed Suspicious, Closed by Risk Event Triage, Linked Closed                                                                                                                                                      |
      | AML - Suspicious Activity   | Active          | Escalated, Linked, New, Triage                                                                                                                                                                                                            |
      | AML - Suspicious Activity   | Inactive        | Closed Non Suspicious, Closed Suspicious, Closed by Risk Event Triage, Linked Closed                                                                                                                                                      |
      | CDD                         | Active          | New, Under Investigation, Linked, Recommend to Reject, Recommend to Accept                                                                                                                                                                                                            |
      | CDD                         | Inactive        | Closed - Accepted, Closed - Rejected, Linked Closed                                                                                                                                                      |
      | CDD - Customer Acceptance   | Active          | Linked, New, Recommend to Accept, Recommend to Reject, Under Investigation                                                                                                                                                                |
      | CDD - Customer Acceptance   | Inactive        | Closed - Accepted, Closed - Rejected, Linked Closed                                                                                                                                                                                       |
      | CDD - ODD                   | Active          | Linked, New, Under Investigation                                                                                                                                                                                                          |
      | CDD - ODD                   | Inactive        | Closed, Linked Closed                                                                                                                                                                                                                     |
      | Filtering Transactions      | Active          | L1 New, L1 Review Requested, L2 Awaiting Information, L2 Information Received, L2 Pending, L2 Review Requested, L3 Advice Received, L3 Awaiting Advice, L3 Awaiting Information, L3 Information Received, L3 Pending, L3 Review Requested |
      | Filtering Transactions      | Inactive        | L1 Close, L1 Released, L2 Released, L3 Cancelled, L3 Frozen, L3 Released, L3 Seized                                                                                                                                                       |
      | Sanctions & PEP             | Active          | L1 New, L1 Review Requested, L2 Awaiting Information, L2 Information Received, L2 Pending, L2 Review Requested, L3 Advice Received, L3 Awaiting Advice, L3 Awaiting Information, L3 Information Received, L3 Pending, L3 Review Requested |
      | Sanctions & PEP             | Inactive        | L1 Close, L1 Released, L2 Released, L3 Cancelled, L3 Frozen, L3 Released, L3 Seized                                                                                                                                                       |
      | WLM                         | Active          | L1 New, L1 Review Requested, L2 Awaiting Information, L2 Information Received, L2 Pending, L2 Review Requested, L3 Advice Received, L3 Awaiting Advice, L3 Awaiting Information, L3 Information Received, L3 Pending, L3 Review Requested |
      | WLM                         | Inactive        | L1 Close, L1 Released, L2 Released, L3 Cancelled, L3 Frozen, L3 Released, L3 Seized                                                                                                                                                       |

  @81-2
  @Positive
  Scenario: Check if it not possible to choose option from Active/Inactive dropdown while Type/Sub-Type dropdown option is not selected
    When I switch All Alerts screen view to "Generic"
    Then I assert that screen ID of the page contains: "iAlertsSearch"
    And I assert that "Active/Inactive" dropdown does not contain any options on All Alerts screen
    And I am on Main Menu
    And I log out

  @81-3
  @Positive
  Scenario Outline: Regression tests for Watch List Manager views
    When I switch All Alerts screen view to "<View>"
    Then I assert that screen ID of the page contains: "<screen ID>"
    When I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2018        |
      | Active/Inactive        | <Active/Inactive> |
    Then I assert that "Status" dropdown contains only options: "<options>" on All Alerts screen
    And I am on Main Menu
    And I log out
    Examples:
      | View                         | screen ID              | Active/Inactive | options                                                                                                                                                                                                                                   |
      | Watch List Manager           | AlertSearch            | Active          | L1 New, L1 Review Requested, L2 Awaiting Information, L2 Information Received, L2 Pending, L2 Review Requested, L3 Advice Received, L3 Awaiting Advice, L3 Awaiting Information, L3 Information Received, L3 Pending, L3 Review Requested |
      | Watch List Manager           | AlertSearch            | Inactive        | L1 Close, L1 Released, L2 Released, L3 Cancelled, L3 Frozen, L3 Released, L3 Seized                                                                                                                                                       |
      | Watch List Manager Fraud     | AlertsSearch_Fraud     | Active          | L1 New, L1 Review Requested, L2 Awaiting Information, L2 Information Received, L2 Pending, L2 Review Requested, L3 Advice Received, L3 Awaiting Advice, L3 Awaiting Information, L3 Information Received, L3 Pending, L3 Review Requested |
      | Watch List Manager Fraud     | AlertsSearch_Fraud     | Inactive        | L1 Close, L1 Released, L2 Released, L3 Cancelled, L3 Frozen, L3 Released, L3 Seized                                                                                                                                                       |
      | Watch List Manager Sanctions | AlertsSearch_Sanctions | Active          | L1 New, L1 Review Requested, L2 Awaiting Information, L2 Information Received, L2 Pending, L2 Review Requested, L3 Advice Received, L3 Awaiting Advice, L3 Awaiting Information, L3 Information Received, L3 Pending, L3 Review Requested |
      | Watch List Manager Sanctions | AlertsSearch_Sanctions | Inactive        | L1 Close, L1 Released, L2 Released, L3 Cancelled, L3 Frozen, L3 Released, L3 Seized                                                                                                                                                       |