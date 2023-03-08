#mvn clean verify -Dtags="@20" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

# You can use AlertStatusUpdater.feature to generate alerts in required status

@20

Feature: 20 Alert Details Screen

Background:
    Given I open NetReveal Environment

    @20-6
        @AML
        @Workflows
        @BasePlat
        @Permissions
        @KeyActions
        @ChangingStatus
        @Positive
        @Functional
    Scenario Outline: 20-6 Verify that logged user with <User Role> role can <Action> <Status Before> AML Alert that changes its status to <Status After>
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value             |
            | Created Between (From) | 01/01/2000        |
            | Type/Sub-Type          | AML               |
            | Active/Inactive        | <Active/Inactive> |
            | Status                 | <Status Before>   |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I go to EIM: screen by clicking on "<Action>" button on Alert Details screen
        And I add comment in Action Comment Section and click Save button
        Then I assert that I see alert in status "<Status After>" on Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-1036
        @Sanity
        @Sanity20-6
        Examples:
            | User Role             | Active/Inactive | Status Before | Action              | Status After      |
            | AML Investigator Role | Active          | New           | Close as Suspicious | Closed Suspicious |

        @EBE000320-1036
        Examples:
            | User Role             | Active/Inactive | Status Before         | Action                  | Status After          |
            | AML Investigator Role | Active          | Linked                | Unlink                  | Triage                |
            | AML Investigator Role | Active          | New                   | Close as Non Suspicious | Closed Non Suspicious |
            | AML Investigator Role | Active          | Triage                | Close as Suspicious     | Closed Suspicious     |
            | AML Investigator Role | Active          | Triage                | Close as Non Suspicious | Closed Non Suspicious |
            | AML Investigator Role | Inactive        | Closed Suspicious     | Reopen                  | Triage                |
            | AML Investigator Role | Inactive        | Closed Non Suspicious | Reopen                  | Triage                |

        @EBE000320-1036
        @EBE000320-1216
        Examples:
            | User Role             | Active/Inactive | Status Before | Action           | Status After |
            | AML Investigator Role | Active          | Escalated     | Revert to Triage | Triage       |
            | AML Investigator Role | Active          | Triage        | Escalate         | Escalated    |
            | AML Supervisor Role   | Active          | Triage        | Escalate         | Escalated    |
            | AML Supervisor Role   | Active          | Escalated     | Revert to Triage | Triage       |

    @20-10
        @AML
        @Workflows
        @BasePlat
        @Permissions
        @Negative
        @Functional
        @KeyActions
    Scenario Outline: 20-10 Verify that logged user with <User Role> role cannot perform any workflow action on <Status> AML Alert
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value             |
            | Created Between (From) | 01/01/2000        |
            | Type/Sub-Type          | <Type/Sub-Type>   |
            | Active/Inactive        | <Active/Inactive> |
            | Status                 | <Status>          |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that Key Actions section is empty on Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-1036
        Examples:
            | User Role          | Active/Inactive | Status                | Type/Sub-Type |
            | AML Read-Only Role | Active          | New                   | AML           |
            | AML Read-Only Role | Active          | Triage                | AML           |
            | AML Read-Only Role | Active          | Escalated             | AML           |
            | AML Read-Only Role | Active          | Linked                | AML           |
            | AML Read-Only Role | Inactive        | Closed Suspicious     | AML           |
            | AML Read-Only Role | Inactive        | Closed Non Suspicious | AML           |
            | AML Read-Only Role | Inactive        | Linked Closed         | AML           |

        @EBE000320-2288
        Examples:
            | User Role          | Active/Inactive | Status                  | Type/Sub-Type |
            | CPL Requestor Role | Active          | L1 New                  | WLM           |
            | CPL Requestor Role | Active          | L1 Review Requested     | WLM           |
            | CPL Requestor Role | Active          | L2 Pending              | WLM           |
            | CPL Requestor Role | Active          | L2 Awaiting Information | WLM           |
            | CPL Requestor Role | Active          | L2 Information Received | WLM           |
            | CPL Requestor Role | Active          | L2 Review Requested     | WLM           |
            | CPL Requestor Role | Active          | L3 Pending              | WLM           |
            | CPL Requestor Role | Active          | L3 Review Requested     | WLM           |
            | CPL Requestor Role | Active          | L3 Awaiting Information | WLM           |
            | CPL Requestor Role | Active          | L3 Information Received | WLM           |
            | CPL Requestor Role | Active          | L3 Awaiting Advice      | WLM           |
            | CPL Requestor Role | Active          | L3 Advice Received      | WLM           |
            | CPL Requestor Role | Inactive        | L1 Released             | WLM           |
            | CPL Requestor Role | Inactive        | L2 Released             | WLM           |
            | CPL Requestor Role | Inactive        | L3 Released             | WLM           |
            | CPL Requestor Role | Inactive        | L3 Cancelled            | WLM           |
            | CPL Requestor Role | Inactive        | L3 Frozen               | WLM           |
            | CPL Requestor Role | Inactive        | L3 Seized               | WLM           |

        @EBE000320-3737
        Examples:
            | User Role                       | Active/Inactive | Status                | Type/Sub-Type |
            | AML Read-Only Nordea Bank group | Active          | New                   | AML           |
            | AML Read-Only Nordea Bank group | Active          | Triage                | AML           |
            | AML Read-Only Nordea Bank group | Active          | Escalated             | AML           |
            | AML Read-Only Nordea Bank group | Active          | Linked                | AML           |
            | AML Read-Only Nordea Bank group | Inactive        | Closed Suspicious     | AML           |
            | AML Read-Only Nordea Bank group | Inactive        | Closed Non Suspicious | AML           |
            | AML Read-Only Nordea Bank group | Inactive        | Linked Closed         | AML           |

    @20-14
        @WLM
        @Permissions
        @Workflows
        @BasePlat
        @Negative
        @KeyActions
        @ChangingStatus
    Scenario Outline: 20-14 Verify that logged user with <User Role> role cannot <Button> an alert in status <Status>
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value             |
            | Type/Sub-Type          | <Type/Sub-Type>   |
            | Alert Source           | <Source>          |
            | Created Between (From) | 01/01/2018        |
            | Active/Inactive        | <Active/Inactive> |
            | Status                 | <Status>          |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that I cannot see "<Button>" button in Key Actions sections on Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-1036
        @EBE000320-1922
        Examples:
            | User Role           | Active/Inactive | Type/Sub-Type | Source | Status                | Button                  |
            | AML Supervisor Role | Active          | AML           |        | New                   | Close as Suspicious     |
            | AML Supervisor Role | Active          | AML           |        | New                   | Close as Non Suspicious |
            | AML Supervisor Role | Active          | AML           |        | New                   | Link to Existing Case   |
            | AML Supervisor Role | Active          | AML           |        | New                   | Link to Current Case    |
            | AML Supervisor Role | Active          | AML           |        | New                   | Link to New Case        |
            | AML Supervisor Role | Active          | AML           |        | Triage                | Close as Suspicious     |
            | AML Supervisor Role | Active          | AML           |        | Triage                | Close as Non Suspicious |
            | AML Supervisor Role | Active          | AML           |        | Triage                | Link to Existing Case   |
            | AML Supervisor Role | Active          | AML           |        | Triage                | Link to Current Case    |
            | AML Supervisor Role | Active          | AML           |        | Triage                | Link to New Case        |
            | AML Supervisor Role | Active          | AML           |        | Escalated             | Close as Suspicious     |
            | AML Supervisor Role | Active          | AML           |        | Escalated             | Close as Non Suspicious |
            | AML Supervisor Role | Active          | AML           |        | Escalated             | Link to Existing Case   |
            | AML Supervisor Role | Active          | AML           |        | Escalated             | Link to Current Case    |
            | AML Supervisor Role | Active          | AML           |        | Escalated             | Link to New Case        |
            | AML Supervisor Role | Active          | AML           |        | Linked                | Unlink                  |
            | AML Supervisor Role | Inactive        | AML           |        | Closed Suspicious     | Re-open                 |
            | AML Supervisor Role | Inactive        | AML           |        | Closed Non Suspicious | Re-open                 |

    @20-15
        @WLM
        @Permissions
        @Workflows
        @Positive
        @ActionAddNote
    Scenario Outline: 20-15 Verify that logged user with <User Role> role can Add Note to an alert
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                  |
            | Type/Sub-Type          | Filtering Transactions |
            | Alert Source           | <Alert Source>         |
            | Created Between (From) | 01/01/2018             |
            | Active/Inactive        | Active                 |
            | Status                 | <Status>               |
            | Data Source            | <Data Source>          |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I go to Notes tab on Alert Details screen
        Then I assert that I can see the Add Note icon on Alert Details screen
        When I click on Add a note to alert icon, populate text field with "Test" value on Add Note pop-up and save changes on Alert Details screen
        Then I assert that a record "Test" is added in the Notes tab on Alert Details screen
        And I am on Main Menu
        And I log out

        @Sanity
        @Sanity20-15
        @CPL
        @EBE000320-4680
        Examples:
            | User Role          | Alert Source | Status | Data Source |
            | Cpl Requestor Role | Real Time    |        | SWIFT       |

        @CPL
        @EBE000320-4680
        Examples:
            | User Role          | Alert Source  | Status | Data Source |
            | Cpl Requestor Role | Real Time     |        | SWIFT_MX    |
            | Cpl Requestor Role | Batch         |        | SWIFT       |
            | Cpl Requestor Role | Batch         |        | SWIFT_MX    |
            | Cpl Requestor Role | Single Lookup |        | SWIFT       |
            | Cpl Requestor Role | Single Lookup |        | SWIFT_MX    |
