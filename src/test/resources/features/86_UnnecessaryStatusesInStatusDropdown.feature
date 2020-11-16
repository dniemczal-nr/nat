#mvn clean verify -Dtags="@86" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0732 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@86" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@EBE000320-2727
@ignore
@NetReveal
@P2
@86
@EBE000320-2737

Feature: Verify that on All Alerts and My Alerts screens the statuses dropdowns from searching results table contain only WLM related options

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "qa_admin_at"
    And I am on Main Menu

  @86-1a
  @Positive
  Scenario: Check that on All Alerts screen in searching result table the status dropdown contains only WLM related options for Watch List Manager view
    When I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    Then I assert that screen ID of the page contains: "AlertSearch"
    When I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | WLM        |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value |
      | Type/Sub-Type |       |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value |
      | Type/Sub-Type | AML   |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                       |
      | Type/Sub-Type | AML - Correspondent Banking |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value |
      | Type/Sub-Type | CDD   |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value     |
      | Type/Sub-Type | CDD - ODD |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                     |
      | Type/Sub-Type | CDD - Customer Acceptance |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    And I am on Main Menu
    And I log out

  @86-1b
  @Positive
  Scenario: Check that on All Alerts screen in searching result table the status dropdown contains only WLM related options for Watch List Manager Sanctions view
    When I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager Sanctions"
    Then I assert that screen ID of the page contains: "NORDWLM__AlertsSearch_Sanctions"
    When I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | WLM        |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value |
      | Type/Sub-Type |       |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value |
      | Type/Sub-Type | AML   |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                       |
      | Type/Sub-Type | AML - Correspondent Banking |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value |
      | Type/Sub-Type | CDD   |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value     |
      | Type/Sub-Type | CDD - ODD |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                     |
      | Type/Sub-Type | CDD - Customer Acceptance |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    And I am on Main Menu
    And I log out

  @86-1c
  @Positive
  Scenario: Check that on All Alerts screen in searching result table the status dropdown contains only WLM related options for Watch List Manager Fraud view
    When I log into NetReveal as "qa_admin_at"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager Fraud"
    Then I assert that screen ID of the page contains: "NORDWLM__AlertsSearch_Fraud"
    When I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | WLM        |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value |
      | Type/Sub-Type |       |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value |
      | Type/Sub-Type | AML   |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                       |
      | Type/Sub-Type | AML - Correspondent Banking |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value |
      | Type/Sub-Type | CDD   |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value     |
      | Type/Sub-Type | CDD - ODD |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                     |
      | Type/Sub-Type | CDD - Customer Acceptance |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    And I am on Main Menu
    And I log out

  @86-1d
  @Positive
  Scenario: Check that on My Alerts screen in searching result table the status dropdown contains only WLM related options for Watch List Manager view
    When I log into NetReveal as "qa_admin_at"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "Watch List Manager"
    Then I assert that screen ID of the page contains: "WLM__MyAlertsSearch"
    When I provide and submit a search criteria on My Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | WLM        |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value |
      | Type/Sub-Type |       |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value |
      | Type/Sub-Type | AML   |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value                       |
      | Type/Sub-Type | AML - Correspondent Banking |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value |
      | Type/Sub-Type | CDD   |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value     |
      | Type/Sub-Type | CDD - ODD |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value                     |
      | Type/Sub-Type | CDD - Customer Acceptance |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    And I am on Main Menu
    And I log out

  @86-2a
  @Positive
  Scenario: Check that on All Alerts screen in searching result table the status dropdown contains only AML related options for Generic view
    When I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    Then I assert that screen ID of the page contains: "EIM__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | AML        |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | Escalated                   |
      | Linked                      |
      | New                         |
      | Triage                      |
      | Closed Non Suspicious       |
      | Closed Suspicious           |
      | Closed by Risk Event Triage |
      | Linked Closed               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                       |
      | Type/Sub-Type | AML - Correspondent Banking |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | Escalated                   |
      | Linked                      |
      | New                         |
      | Triage                      |
      | Closed Non Suspicious       |
      | Closed Suspicious           |
      | Closed by Risk Event Triage |
      | Linked Closed               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | Escalated                   |
      | Linked                      |
      | New                         |
      | Triage                      |
      | Closed Non Suspicious       |
      | Closed Suspicious           |
      | Closed by Risk Event Triage |
      | Linked Closed               |
    And I am on Main Menu
    And I log out

  @86-2b
  @Positive
  Scenario: Check that on My Alerts screen in searching result table the status dropdown contains only AML related options for Generic view
    When I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "Generic"
    Then I assert that screen ID of the page contains: "EIM__iMyAlertsSearch"
    When I provide and submit a search criteria on My Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | AML        |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | Escalated                   |
      | Linked                      |
      | New                         |
      | Triage                      |
      | Closed Non Suspicious       |
      | Closed Suspicious           |
      | Closed by Risk Event Triage |
      | Linked Closed               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value                       |
      | Type/Sub-Type | AML - Correspondent Banking |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | Escalated                   |
      | Linked                      |
      | New                         |
      | Triage                      |
      | Closed Non Suspicious       |
      | Closed Suspicious           |
      | Closed by Risk Event Triage |
      | Linked Closed               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | Escalated                   |
      | Linked                      |
      | New                         |
      | Triage                      |
      | Closed Non Suspicious       |
      | Closed Suspicious           |
      | Closed by Risk Event Triage |
      | Linked Closed               |
    And I am on Main Menu
    And I log out

  @86-3a
  @Positive
  Scenario: Check that on All Alerts screen in searching result table the status dropdown contains only CDD related options for Generic view
    When I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    Then I assert that screen ID of the page contains: "EIM__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | CDD        |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | Escalated                   |
      | Linked                      |
      | New                         |
      | Triage                      |
      | Closed Non Suspicious       |
      | Closed Suspicious           |
      | Closed by Risk Event Triage |
      | Linked Closed               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value     |
      | Type/Sub-Type | CDD - ODD |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | Linked              |
      | New                 |
      | Under Investigation |
      | Closed              |
      | Linked Closed       |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                     |
      | Type/Sub-Type | CDD - Customer Acceptance |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | Linked              |
      | New                 |
      | Recommend to Accept |
      | Recommend to Reject |
      | Under Investigation |
      | Closed - Accepted   |
      | Closed - Rejected   |
      | Linked Closed       |
    And I am on Main Menu
    And I log out

  @86-3b
  @Positive
  Scenario: Check that on My Alerts screen in searching result table the status dropdown contains only CDD related options for Generic view
    When I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "Generic"
    Then I assert that screen ID of the page contains: "EIM__iMyAlertsSearch"
    When I provide and submit a search criteria on My Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | CDD        |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | Escalated                   |
      | Linked                      |
      | New                         |
      | Triage                      |
      | Closed Non Suspicious       |
      | Closed Suspicious           |
      | Closed by Risk Event Triage |
      | Linked Closed               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value     |
      | Type/Sub-Type | CDD - ODD |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | Linked              |
      | New                 |
      | Under Investigation |
      | Closed              |
      | Linked Closed       |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value                     |
      | Type/Sub-Type | CDD - Customer Acceptance |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | Linked              |
      | New                 |
      | Recommend to Accept |
      | Recommend to Reject |
      | Under Investigation |
      | Closed - Accepted   |
      | Closed - Rejected   |
      | Linked Closed       |
    And I am on Main Menu
    And I log out

  @86-4a
  @Positive
  Scenario: Check that on All Alerts screen in searching result table the status dropdown contains only WLM related options for Generic view
    When I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    Then I assert that screen ID of the page contains: "EIM__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | WLM        |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on All Alerts screen:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    And I am on Main Menu
    And I log out

  @86-4b
  @Positive
  Scenario: Check that on My Alerts screen in searching result table the status dropdown contains only WLM related options for Generic view
    When I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "Generic"
    Then I assert that screen ID of the page contains: "EIM__iMyAlertsSearch"
    When I provide and submit a search criteria on My Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | WLM        |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    When I provide and submit a search criteria on My Alerts screen:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                  |
      | L1 Released             |
      | L1 Review Requested     |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Pending              |
      | L2 Released             |
      | L2 Review Requested     |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Cancelled            |
      | L3 Frozen               |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Released             |
      | L3 Review Requested     |
      | L3 Seized               |
    And I am on Main Menu
    And I log out

  @86-5a
  @Positive
  Scenario: Check that on All Alerts screen in searching result table the status dropdown contains all possible options for Generic view if no Type/Sub-Type is selected
    When I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    Then I assert that screen ID of the page contains: "EIM__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          |            |
    Then I assert that dropdown for Status column contains only following options on All Alerts screen:
      | L1 New                      |
      | L1 Released                 |
      | L1 Review Requested         |
      | L2 Awaiting Information     |
      | L2 Information Received     |
      | L2 Pending                  |
      | L2 Released                 |
      | L2 Review Requested         |
      | L3 Advice Received          |
      | L3 Awaiting Advice          |
      | L3 Awaiting Information     |
      | L3 Cancelled                |
      | L3 Frozen                   |
      | L3 Information Received     |
      | L3 Pending                  |
      | L3 Released                 |
      | L3 Review Requested         |
      | L3 Seized                   |
      | Escalated                   |
      | Linked                      |
      | New                         |
      | Triage                      |
      | Closed Non Suspicious       |
      | Closed Suspicious           |
      | Closed by Risk Event Triage |
      | Linked Closed               |
      | Recommend to Accept         |
      | Recommend to Reject         |
      | Under Investigation         |
      | Closed - Accepted           |
      | Closed - Rejected           |
      | Closed                      |
    And I am on Main Menu
    And I log out

  @86-5b
  @Positive
  Scenario: Check that on My Alerts screen in searching result table the status dropdown contains all possible options for Generic view if no Type/Sub-Type is selected
    When I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "Generic"
    Then I assert that screen ID of the page contains: "EIM__iMyAlertsSearch"
    When I provide and submit a search criteria on My Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          |            |
    Then I assert that dropdown for Status column contains only following options on My Alerts screen:
      | L1 New                      |
      | L1 Released                 |
      | L1 Review Requested         |
      | L2 Awaiting Information     |
      | L2 Information Received     |
      | L2 Pending                  |
      | L2 Released                 |
      | L2 Review Requested         |
      | L3 Advice Received          |
      | L3 Awaiting Advice          |
      | L3 Awaiting Information     |
      | L3 Cancelled                |
      | L3 Frozen                   |
      | L3 Information Received     |
      | L3 Pending                  |
      | L3 Released                 |
      | L3 Review Requested         |
      | L3 Seized                   |
      | Escalated                   |
      | Linked                      |
      | New                         |
      | Triage                      |
      | Closed Non Suspicious       |
      | Closed Suspicious           |
      | Closed by Risk Event Triage |
      | Linked Closed               |
      | Recommend to Accept         |
      | Recommend to Reject         |
      | Under Investigation         |
      | Closed - Accepted           |
      | Closed - Rejected           |
      | Closed                      |
    And I am on Main Menu
    And I log out