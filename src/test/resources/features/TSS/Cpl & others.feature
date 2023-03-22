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

        @CPL
        @EBE000320-4680
        Examples:
            | User Role          | Alert Source  | Status | Data Source |
            | Cpl Requestor Role | Single Lookup |        | SWIFT       |
            | Cpl Requestor Role | Single Lookup |        | SWIFT_MX    |

    @20-50
        @WLM
        @Permissions
        @Functional
        @Positive
    Scenario Outline: 20-50 Verify that there is 'Reviewed' column visible in All Matches section in Alert Details screen for <User Role> for alerts in status <Status>
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value      |
            | Created Between (From) | 01/01/2000 |
            | Data Source            | SWIFT_MX   |
            | Active/Inactive        | Active     |
            | Status                 | <Status>   |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that "All Matches" section is maximized is by default on Alert Details screen
        And I assert that "Reviewed?" column is visible in All Matches sections on WLM SEPA Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-1629
        Examples:
            | User Role                          | Status              |
            | L1 TSS Investigator group          | L1 Review Requested |
            | L2 TSS Investigator group          | L2 Review Requested |
            | L3 TSS Fraud Investigator group    | L3 Review Requested |
            | L3 TSS Sanction Investigator group | L3 Review Requested |

    @20-51
        @WLM
        @Permissions
        @Functional
        @Negative
    Scenario Outline: 20-51 Verify that there is 'Reviewed' column is not visible in All Matches section in Alert Details screen for <User Role> for alerts in status <Status>
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value             |
            | Created Between (From) | 01/01/2000        |
            | Data Source            | SWIFT_MX          |
            | Active/Inactive        | <Active/Inactive> |
            | Status                 | <Status>          |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that "All Matches" section is minimized by default on Alert Details screen
        When I click on tab with label: "All Matches"
        Then I assert that "Reviewed?" column is not visible in All Matches sections on WLM SEPA Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-1631
        Examples:
            | User Role                          | Active/Inactive | Status                  |
            | L1 TSS Investigator group          | Active          | L1 New                  |
            | L1 TSS Investigator group          | Inactive        | L1 Released             |

            | L1 TSS Supervisor group            | Active          | L1 New                  |
            | L1 TSS Supervisor group            | Inactive        | L1 Released             |

            | L1 TSS Trainee group               | Active          | L1 New                  |
            | L1 TSS Trainee group               | Inactive        | L1 Released             |

            | L2 TSS Investigator group          | Active          | L2 Pending              |
            | L2 TSS Investigator group          | Active          | L2 Awaiting Information |
            | L2 TSS Investigator group          | Active          | L2 Information Received |

            | L2 TSS Supervisor group            | Active          | L2 Pending              |
            | L2 TSS Supervisor group            | Active          | L2 Awaiting Information |
            | L2 TSS Supervisor group            | Active          | L2 Information Received |

            | L2 TSS Trainee group               | Active          | L2 Pending              |
            | L2 TSS Trainee group               | Active          | L2 Awaiting Information |
            | L2 TSS Trainee group               | Active          | L2 Information Received |

            | L3 TSS Sanction Investigator group | Active          | L3 Pending              |
            | L3 TSS Sanction Investigator group | Active          | L3 Awaiting Information |
            | L3 TSS Sanction Investigator group | Active          | L3 Information Received |
            | L3 TSS Sanction Investigator group | Active          | L3 Awaiting Advice      |
            | L3 TSS Sanction Investigator group | Active          | L3 Advice Received      |
            | L3 TSS Sanction Investigator group | Inactive        | L3 Released             |
            | L3 TSS Sanction Investigator group | Inactive        | L3 Cancelled            |
            | L3 TSS Sanction Investigator group | Inactive        | L3 Frozen               |
            | L3 TSS Sanction Investigator group | Inactive        | L3 Seized               |

            | L3 TSS Fraud Investigator group    | Active          | L3 Pending              |
            | L3 TSS Fraud Investigator group    | Active          | L3 Awaiting Information |
            | L3 TSS Fraud Investigator group    | Active          | L3 Information Received |
            | L3 TSS Fraud Investigator group    | Active          | L3 Awaiting Advice      |
            | L3 TSS Fraud Investigator group    | Active          | L3 Advice Received      |
            | L3 TSS Fraud Investigator group    | Inactive        | L3 Released             |
            | L3 TSS Fraud Investigator group    | Inactive        | L3 Cancelled            |
            | L3 TSS Fraud Investigator group    | Inactive        | L3 Frozen               |
            | L3 TSS Fraud Investigator group    | Inactive        | L3 Seized               |

            | L3 TSS Sanction Trainee group      | Active          | L3 Pending              |
            | L3 TSS Sanction Trainee group      | Active          | L3 Awaiting Information |
            | L3 TSS Sanction Trainee group      | Active          | L3 Information Received |
            | L3 TSS Sanction Trainee group      | Active          | L3 Awaiting Advice      |
            | L3 TSS Sanction Trainee group      | Active          | L3 Advice Received      |
            | L3 TSS Sanction Trainee group      | Inactive        | L3 Released             |
            | L3 TSS Sanction Trainee group      | Inactive        | L3 Cancelled            |
            | L3 TSS Sanction Trainee group      | Inactive        | L3 Frozen               |
            | L3 TSS Sanction Trainee group      | Inactive        | L3 Seized               |

            | L3 TSS Fraud Trainee group         | Active          | L3 Pending              |
            | L3 TSS Fraud Trainee group         | Active          | L3 Awaiting Information |
            | L3 TSS Fraud Trainee group         | Active          | L3 Information Received |
            | L3 TSS Fraud Trainee group         | Active          | L3 Awaiting Advice      |
            | L3 TSS Fraud Trainee group         | Active          | L3 Advice Received      |
            | L3 TSS Fraud Trainee group         | Inactive        | L3 Released             |
            | L3 TSS Fraud Trainee group         | Inactive        | L3 Cancelled            |
            | L3 TSS Fraud Trainee group         | Inactive        | L3 Frozen               |
            | L3 TSS Fraud Trainee group         | Inactive        | L3 Seized               |

            | L3 TSS Supervisor group            | Active          | L3 Pending              |
            | L3 TSS Supervisor group            | Active          | L3 Awaiting Information |
            | L3 TSS Supervisor group            | Active          | L3 Information Received |
            | L3 TSS Supervisor group            | Active          | L3 Awaiting Advice      |
            | L3 TSS Supervisor group            | Active          | L3 Advice Received      |
            | L3 TSS Supervisor group            | Inactive        | L3 Released             |
            | L3 TSS Supervisor group            | Inactive        | L3 Cancelled            |
            | L3 TSS Supervisor group            | Inactive        | L3 Frozen               |
            | L3 TSS Supervisor group            | Inactive        | L3 Seized               |


    @20-64
        @WLM
        @Sepa
        @Outcomes
        @Positive
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-64 Verify that every possible outcome can be set in an alert with <Match Type> matches on the <Level> investigation level
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | <Status>     |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide following outcomes: "<Outcomes>" with comment "AutoTest"
        Then I assert that I can see Outcomes: "<Outcomes>" in all matches section on alert details screen
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Status     | Message ID               | Outcomes                                                                                                                                                                                                                               | Level | Match Type |
            | L1 TSS Investigator NO group          | L1 New     | VALID_L1-N_SANC-6_NO_01  | NSI - Vessel not Individual, NSI - Individual mismatch, NSI - Location not individual, NSI - Date of Birth Mismatch, NSL - Individual not Location, NSL - Location mismatch                                                            | L1    | Sanctions  |
            | L1 TSS Investigator NO group          | L1 New     | VALID_L1-N_SANC-6_NO_02  | NSO - Full name mismatch, NSO - Vessel not entity, NSO - Individual not entity, NSO - Location not entity, NSO - Coincidental Match, Escalate to L2                                                                                    | L1    | Sanctions  |
            | L1 TSS Investigator NO group          | L1 New     | VALID_L1-N_SANC-5_NO_01  | NSV - Individual not Vessel, NSV - Entity not Vessel, NSV - Location not Vessel, NSV - Vessel Mismatch, NSV - Coincidental Match                                                                                                       | L1    | Sanctions  |

            | L2 TSS Investigator NO group          | L2 Pending | VALID_L2-P_SANC-4_NO_01  | Pass - Permissible Sectoral, Pass - False Positive, Escalate to L3, Request Information                                                                                                                                                | L2    | Sanctions  |

            | L3 TSS Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-6_NO_01  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus, Sanctions: Pass - Sectoral Sanction, Sanctions: Pass - GFCC Exemption in Place, Sanctions: Permissible - General Licence, Sanctions: Permissible - Specific Licence   | L3    | Sanctions  |
            | L3 TSS Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-6_NO_02  | Sanctions: Cancel - Company Policy, Sanctions: Cancel - Sanctions Concern, Sanctions: Cancel - Lack of Information, Sanctions: Cancel - Payment Cancelation Request, Sanctions: Cancel - AML Concern, Sanctions: Cancel - Other Reason | L3    | Sanctions  |
            | L3 TSS Sanction Investigator NO group | L3 Pending | VALID_L3-P_SANC-3_NO_01  | Sanctions: Freeze, Request Advice, Request Information                                                                                                                                                                                 | L3    | Sanctions  |

            | L3 TSS Fraud Investigator NO group    | L3 Pending | VALID_L3-P_FRAUD-4_NO_01 | Fraud: Pass - False Positive, Fraud: Cancel - Fraud Concern, Fraud: Cancel - AML Concern, Fraud: Cancel - Misuse of Account                                                                                                            | L3    | Fraud      |
            | L3 TSS Fraud Investigator NO group    | L3 Pending | VALID_L3-P_FRAUD-3_NO_01 | Fraud: Seize, Request Advice, Request Information                                                                                                                                                                                      | L3    | Fraud      |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Status     | Message ID      | Outcomes                                                                                                                                                                                                                               | Level | Match Type |
            | L1 TSS Investigator NO group          | L1 New     | %SWIFT_MX_L1-N% | NSI - Vessel not Individual, NSI - Individual mismatch, NSI - Location not individual, NSI - Date of Birth Mismatch, NSL - Individual not Location, NSL - Location mismatch                                                            | L1    | Sanctions  |
            | L1 TSS Investigator NO group          | L1 New     | %SWIFT_MX_L1-N% | NSO - Full name mismatch, NSO - Vessel not entity, NSO - Individual not entity, NSO - Location not entity, NSO - Coincidental Match, Escalate to L2                                                                                    | L1    | Sanctions  |
            | L1 TSS Investigator NO group          | L1 New     | %SWIFT_MX_L1-N% | NSV - Individual not Vessel, NSV - Entity not Vessel, NSV - Location not Vessel, NSV - Vessel Mismatch, NSV - Coincidental Match                                                                                                       | L1    | Sanctions  |

            | L2 TSS Investigator NO group          | L2 Pending | %SWIFT_MX_L2-P% | Pass - Permissible Sectoral, Pass - False Positive, Escalate to L3, Request Information                                                                                                                                                | L2    | Sanctions  |

            | L3 TSS Sanction Investigator NO group | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus, Sanctions: Pass - Sectoral Sanction, Sanctions: Pass - GFCC Exemption in Place, Sanctions: Permissible - General Licence, Sanctions: Permissible - Specific Licence   | L3    | Sanctions  |
            | L3 TSS Sanction Investigator NO group | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Cancel - Company Policy, Sanctions: Cancel - Sanctions Concern, Sanctions: Cancel - Lack of Information, Sanctions: Cancel - Payment Cancelation Request, Sanctions: Cancel - AML Concern, Sanctions: Cancel - Other Reason | L3    | Sanctions  |
            | L3 TSS Sanction Investigator NO group | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Freeze, Request Advice, Request Information                                                                                                                                                                                 | L3    | Sanctions  |

            | L3 TSS Fraud Investigator NO group    | L3 Pending | %SWIFT_MX_L3-P% | Fraud: Pass - False Positive, Fraud: Cancel - Fraud Concern, Fraud: Cancel - AML Concern, Fraud: Cancel - Misuse of Account                                                                                                            | L3    | Fraud      |
            | L3 TSS Fraud Investigator NO group    | L3 Pending | %SWIFT_MX_L3-P% | Fraud: Seize, Request Advice, Request Information                                                                                                                                                                                      | L3    | Fraud      |


    @20-65
        @WLM
        @Sepa
        @Outcomes
        @Positive
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-65 Verify that all required match outcomes are available in the Outcome dropdown on the L1 investigation level (status: <Status>)
        When I log into NetReveal as "L1 TSS Investigator NO group"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | <Status>     |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that outcome content contains only following entries:
            |                               |
            | NSI - Vessel not Individual   |
            | NSI - Individual mismatch     |
            | NSI - Location not individual |
            | NSI - Date of Birth Mismatch  |
            | NSO - Full name mismatch      |
            | NSO - Vessel not entity       |
            | NSO - Individual not entity   |
            | NSO - Location not entity     |
            | NSO - Coincidental Match      |
            | NSV - Individual not Vessel   |
            | NSV - Entity not Vessel       |
            | NSV - Location not Vessel     |
            | NSV - Vessel Mismatch         |
            | NSV - Coincidental Match      |
            | NSL - Individual not Location |
            | NSL - Location mismatch       |
            | Escalate to L2                |
        And I am on Main Menu
        And I log out

        Examples:
            | Status              | Message ID               |
            | L1 New              | VALID_L1-N_SANC-1_NO_01  |
            | L1 Review Requested | VALID_L1-RR_SANC-1_NO_01 |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | Status              | Message ID       |
            | L1 New              | %SWIFT_MX_L1-N%  |
            | L1 Review Requested | %SWIFT_MX_L1-RR% |

    @20-66
        @WLM
        @Sepa
        @Outcomes
        @Positive
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-66 Verify that all required match outcomes are available in the Outcome dropdown on the L2 investigation level (status: <Status>)
        When I log into NetReveal as "L2 TSS Investigator NO group"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | <Status>     |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that outcome content contains only following entries:
            |                             |
            | Pass - Permissible Sectoral |
            | Pass - False Positive       |
            | Escalate to L3              |
            | Request Information         |
        And I am on Main Menu
        And I log out

        Examples:
            | Status                  | Message ID               |
            | L2 Awaiting Information | VALID_L2-AI_SANC-1_NO_01 |
            | L2 Information Received | VALID_L2-IR_SANC-1_NO_01 |
            | L2 Pending              | VALID_L2-P_SANC-1_NO_01  |
            | L2 Review Requested     | VALID_L2-RR_SANC-1_NO_01 |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | Status                  | Message ID       |
            | L2 Awaiting Information | %SWIFT_MX_L2-AI% |
            | L2 Information Received | %SWIFT_MX_L2-IR% |
            | L2 Pending              | %SWIFT_MX_L2-P%  |
            | L2 Review Requested     | %SWIFT_MX_L2-RR% |

    @20-66
        @WLM
        @Sepa
        @Outcomes
        @Positive
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-66 Verify that all required match outcomes are available in the Outcome dropdown on the L2 investigation level (status: <Status>)
        When I log into NetReveal as "L2 TSS Investigator NO group"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | <Status>     |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that outcome content contains only following entries:
            |                             |
            | Pass - Permissible Sectoral |
            | Pass - False Positive       |
            | Escalate to L3              |
            | Request Information         |
        And I am on Main Menu
        And I log out

        Examples:
            | Status                  | Message ID               |
            | L2 Awaiting Information | VALID_L2-AI_SANC-1_NO_01 |
            | L2 Information Received | VALID_L2-IR_SANC-1_NO_01 |
            | L2 Pending              | VALID_L2-P_SANC-1_NO_01  |
            | L2 Review Requested     | VALID_L2-RR_SANC-1_NO_01 |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | Status                  | Message ID       |
            | L2 Awaiting Information | %SWIFT_MX_L2-AI% |
            | L2 Information Received | %SWIFT_MX_L2-IR% |
            | L2 Pending              | %SWIFT_MX_L2-P%  |
            | L2 Review Requested     | %SWIFT_MX_L2-RR% |

    @20-68
        @WLM
        @Sepa
        @Outcomes
        @Positive
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-68 Verify that all required Fraud match outcomes are available in the Outcome dropdown on the L3 investigation level (status: <Status>)
        When I log into NetReveal as "L3 TSS Fraud Investigator NO group"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | <Status>     |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that outcome content contains only following entries:
            |                                   |
            | Fraud: Pass - False Positive      |
            | Fraud: Cancel - Fraud Concern     |
            | Fraud: Cancel - AML Concern       |
            | Fraud: Cancel - Misuse of Account |
            | Fraud: Seize                      |
            | Request Advice                    |
            | Request Information               |
        And I am on Main Menu
        And I log out

        Examples:
            | Status                  | Message ID                |
            | L3 Advice Received      | VALID_L3-AR_FRAUD-1_NO_01 |
            | L3 Awaiting Advice      | VALID_L3-AA_FRAUD-1_NO_01 |
            | L3 Awaiting Information | VALID_L3-AI_FRAUD-1_NO_01 |
            | L3 Information Received | VALID_L3-IR_FRAUD-1_NO_01 |
            | L3 Pending              | VALID_L3-P_FRAUD-1_NO_01  |
            | L3 Review Requested     | VALID_L3-RR_FRAUD-1_NO_01 |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | Status                  | Message ID       |
            | L3 Advice Received      | %SWIFT_MX_L3-AR% |
            | L3 Awaiting Advice      | %SWIFT_MX_L3-AA% |
            | L3 Awaiting Information | %SWIFT_MX_L3-AI% |
            | L3 Information Received | %SWIFT_MX_L3-IR% |
            | L3 Pending              | %SWIFT_MX_L3-P% |
            | L3 Review Requested     | %SWIFT_MX_L3-RR% |

    @20-70
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Positive
        @ChangingStatus
        @EBE000320-1620
    Scenario Outline: 20-70 Verify that a user with the <User Role> role can perform the Confirm Review action on level 3 alert
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                  |
            | Created Between (From) | 01/01/2018             |
            | Type/Sub-Type          | Filtering Transactions |
            | Data Source            | SWIFT_MX               |
            | Active/Inactive        | Active                 |
            | Status                 | L3 Review Requested    |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
        Then I assert that the alert workflow status is "L3 Review Requested" on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                                        |
            | L3 TSS International Units Investigator CN group |

    @20-71
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Positive
        @ChangingStatus
        @InternationalOrgUnits
        @EBE000320-1620
    Scenario Outline: 20-71 Verify that new alerts from International Units are always set to status L3 Pending
        When I open NetReveal Environment
        And I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Watchlist Manager->Single Lookup"
        And I change Data Source to "SWIFT_MX" on Single Lookup screen
        And I provide following values to Datasource fields section on Single Lookup screen
            | organisation | <Organization Unit> |
            | <DS Field>   | <DS Value>          |
        And I process values with storing alerts on Single Lookup screen
        Then I assert that I do not see any error or warning message
        And I assert that at least one alert was created on Single Lookup screen
        When I store ID of the "1" st/nd/rd/th created alert on Single Lookup screen
        Then I assert that alert with already stored ID is in status "L3 Pending" in the database
        When I am on Main Menu
        And I log out
        And I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value               |
            | Created Between (From) | 01/01/2018          |
            | Data Source            | SWIFT_MX            |
            | Active/Inactive        | Active              |
            | Organization Unit      | <Organization Unit> |
        And I filter the search results by stored alert ID on All Alerts screen
        And I open alert in the "1" row on by clicking on its ID on All Alerts screen
        Then I assert that match outcomes are empty on WLM SEPA Alert Details screen
        And I assert that audit log contains entry with following data on WLM SEPA Alert Details Screen
            | Comment                              | Performed By   | From Status | To Status  | Reason   |
            | 'Automatic escalation to L3 Pending' | admin lastname | L1 New      | L3 Pending | Escalate |
        And I assert that alerts from following Units are available only in 'L3' statuses in the database
            | <Organization Unit> |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                                        | Organization Unit    | DS Field    | DS Value      |
            | L3 TSS International Units Investigator CN group | Nordea Bank Shanghai | debtor_name | Robert Mugabe |

    @20-72
        @WLM
        @Sepa
        @Permissions
        @Workflows
        @Outcomes
        @Validations
        @Negative
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-72 Verify that the <Action> action cannot be performed if none of the matches have the <Required Outcome> outcome (status: <Status>, matches: <Matches>, 4-eyes: Off)
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | <Status>     |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide following outcomes: "<Selected Outcomes>" with comment "AutoTest"
        And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
        Then I assert that the "<Warning>" warning is displayed on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Action                          | Status     | Message ID               | Selected Outcomes                                               | Required Outcome    | Warning                                                                                                       | Matches     |
            | L1 TSS Investigator NO group          | Escalate                        | L1 New     | VALID_L1-N_SANC-2_NO_01  | NSI - Vessel not Individual, NSI - Individual mismatch          | Escalate to L2      | NORDWLM004 - Action cannot be performed because none of Matches have 'Escalate to L2' Outcome added.          | 2 Sanctions |
            | L2 TSS Investigator NO group          | Escalate                        | L2 Pending | VALID_L2-P_SANC-2_NO_01  | Pass - Permissible Sectoral, Pass - False Positive              | Escalate to L3      | NORDWLM003 - Action cannot be performed because none of Matches have the 'Escalate to L3' Outcome added.      | 2 Sanctions |
            | L2 TSS Investigator NO group          | Request Transaction Information | L2 Pending | VALID_L2-P_SANC-2_NO_02  | Pass - Permissible Sectoral, Pass - False Positive              | Request Information | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. | 2 Sanctions |
            | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Pending | VALID_L3-P_SANC-2_NO_01  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Request Information | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. | 2 Sanctions |
            | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Pending | VALID_L3-P_SANC-2_NO_02  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Request Advice      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added.      | 2 Sanctions |
            | L3 TSS Sanction Investigator NO group | Cancel                          | L3 Pending | VALID_L3-P_SANC-2_NO_03  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Sanctions: Cancel   | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added.              | 2 Sanctions |
            | L3 TSS Sanction Investigator NO group | Freeze                          | L3 Pending | VALID_L3-P_SANC-2_NO_04  | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Sanctions: Freeze   | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added.              | 2 Sanctions |
            | L3 TSS Fraud Investigator NO group    | Seize                           | L3 Pending | VALID_L3-P_FRAUD-2_NO_01 | Fraud: Pass - False Positive, Fraud: Cancel - Fraud Concern     | Fraud: Seize        | NORDWLM013 - Action cannot be performed because none of Matches have the 'Seize' Outcome added.               | 2 Fraud     |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Action                          | Status     | Message ID      | Selected Outcomes                                               | Required Outcome    | Warning                                                                                                       | Matches     |
            | L1 TSS Investigator NO group          | Escalate                        | L1 New     | %SWIFT_MX_L1-N% | NSI - Vessel not Individual, NSI - Individual mismatch          | Escalate to L2      | NORDWLM004 - Action cannot be performed because none of Matches have 'Escalate to L2' Outcome added.          | 2 Sanctions |
            | L2 TSS Investigator NO group          | Escalate                        | L2 Pending | %SWIFT_MX_L2-P% | Pass - Permissible Sectoral, Pass - False Positive              | Escalate to L3      | NORDWLM003 - Action cannot be performed because none of Matches have the 'Escalate to L3' Outcome added.      | 2 Sanctions |
            | L2 TSS Investigator NO group          | Request Transaction Information | L2 Pending | %SWIFT_MX_L2-P% | Pass - Permissible Sectoral, Pass - False Positive              | Request Information | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. | 2 Sanctions |
            | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Request Information | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. | 2 Sanctions |
            | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Request Advice      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added.      | 2 Sanctions |
            | L3 TSS Sanction Investigator NO group | Cancel                          | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Sanctions: Cancel   | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added.              | 2 Sanctions |
            | L3 TSS Sanction Investigator NO group | Freeze                          | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive, Sanctions: Pass - No US Nexus | Sanctions: Freeze   | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added.              | 2 Sanctions |
            | L3 TSS Fraud Investigator NO group    | Seize                           | L3 Pending | %SWIFT_MX_L3-P% | Fraud: Pass - False Positive, Fraud: Cancel - Fraud Concern     | Fraud: Seize        | NORDWLM013 - Action cannot be performed because none of Matches have the 'Seize' Outcome added.               | 2 Fraud     |

    @20-73
        @WLM
        @Sepa
        @Permissions
        @Workflows
        @Outcomes
        @Validations
        @Negative
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-73 Verify that the <Action> action cannot be performed if one of the matches has no outcome (status: <Status>, matches: 2 Sanctions, 4-eyes: Off)
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | <Status>     |
            | Message ID      | <Message ID> |
        And I filter results by "Number of Matches From" column with "2" value
        And I filter results by "Number of Matches To" column with "2" value
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "<Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "624689" on the WLM SEPA RT Alert Details screen
        And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
        Then I assert that the "NORDWLM001 - Action cannot be performed because not all Matches have Outcomes added." warning is displayed on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                                        | Action         | Status     | Message ID              | Outcome                          |
            | L1 TSS Investigator NO group                     | Escalate       | L1 New     | VALID_L1-N_SANC-2_NO_11 | Escalate to L2                   |
            | L1 TSS Investigator NO group                     | Request Review | L1 New     | VALID_L1-N_SANC-2_NO_12 | NSI - Vessel not Individual      |
            | L1 TSS Investigator NO group                     | Release        | L1 New     | VALID_L1-N_SANC-2_NO_13 | NSI - Vessel not Individual      |
            | L3 TSS International Units Investigator CN group | Release        | L3 Pending | VALID_L3-P_SANC-2_CN_03 | Sanctions: Pass - False Positive |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                                        | Action         | Status     | Message ID      | Outcome                          |
            | L1 TSS Investigator NO group                     | Escalate       | L1 New     | %SWIFT_MX_L1-N% | Escalate to L2                   |
            | L1 TSS Investigator NO group                     | Request Review | L1 New     | %SWIFT_MX_L1-N% | NSI - Vessel not Individual      |
            | L1 TSS Investigator NO group                     | Release        | L1 New     | %SWIFT_MX_L1-N% | NSI - Vessel not Individual      |
            | L3 TSS International Units Investigator CN group | Release        | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive |

    @20-74
        @WLM
        @Sepa
        @Permissions
        @Workflows
        @Outcomes
        @Validations
        @Negative
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-74 Verify that the <Action> action cannot be performed if one of the matches has a blocking outcome (status: <Status>, matches: <Matches>, 4-eyes: Off)
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | <Status>     |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "<Correct Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 1>" on the WLM SEPA RT Alert Details screen
        And I provide an outcome: "<Blocking Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 2>" on the WLM SEPA RT Alert Details screen
        And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
        Then I assert that the "<Warning>" warning is displayed on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Action         | Status     | Message ID               | Correct Outcome                    | Blocking Outcome            | ID 1      | ID 2      | Warning                                                                                               | Matches                 |
            | L1 TSS Investigator NO group          | Release        | L1 New     | VALID_L1-N_SF-2_NO_01    | NSI - Vessel not Individual        | NSI - Vessel not Individual | 624689    | 200000001 | NORDWLM005 - Action cannot be performed because at least one of Matches have Escalate Outcome added.  | 1 Sanctions and 1 Fraud |
            | L1 TSS Investigator NO group          | Release        | L1 New     | VALID_L1-N_SANC-2_NO_05  | NSI - Vessel not Individual        | Escalate to L2              | 624689    | 1016689   | NORDWLM005 - Action cannot be performed because at least one of Matches have Escalate Outcome added.  | 2 Sanctions             |
            | L2 TSS Investigator NO group          | Release        | L2 Pending | VALID_L2-P_SF-2_NO_01    | Pass - Permissible Sectoral        | Pass - Permissible Sectoral | 624689    | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 1 Sanctions and 1 Fraud |
            | L2 TSS Investigator NO group          | Release        | L2 Pending | VALID_L2-P_SANC-2_NO_03  | Pass - Permissible Sectoral        | Escalate to L3              | 624689    | 1016689   | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Sanctions             |
            | L2 TSS Investigator NO group          | Release        | L2 Pending | VALID_L2-P_SANC-2_NO_04  | Pass - Permissible Sectoral        | Request Information         | 624689    | 1016689   | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Release        | L3 Pending | VALID_L3-P_SANC-2_NO_05  | Sanctions: Pass - False Positive   | Request Information         | 624689    | 1016689   | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Release        | L3 Pending | VALID_L3-P_SANC-2_NO_06  | Sanctions: Pass - False Positive   | Request Advice              | 624689    | 1016689   | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Sanctions             |
            | L2 TSS Investigator NO group          | Escalate       | L2 Pending | VALID_L2-P_SF-2_NO_02    | Escalate to L3                     | Pass - Permissible Sectoral | 624689    | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 1 Sanctions and 1 Fraud |
            | L2 TSS Investigator NO group          | Escalate       | L2 Pending | VALID_L2-P_SANC-2_NO_05  | Escalate to L3                     | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L2 TSS Investigator NO group          | Request Review | L2 Pending | VALID_L2-P_SF-2_NO_03    | Pass - Permissible Sectoral        | Pass - Permissible Sectoral | 624689    | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 1 Sanctions and 1 Fraud |
            | L2 TSS Investigator NO group          | Request Review | L2 Pending | VALID_L2-P_SANC-2_NO_06  | Pass - Permissible Sectoral        | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Request Review | L3 Pending | VALID_L3-P_SANC-2_NO_07  | Sanctions: Pass - False Positive   | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Request Review | L3 Pending | VALID_L3-P_SANC-2_NO_08  | Sanctions: Pass - False Positive   | Request Advice              | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Cancel         | L3 Pending | VALID_L3-P_SANC-2_NO_09  | Sanctions: Cancel - Company Policy | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Cancel         | L3 Pending | VALID_L3-P_SANC-2_NO_10  | Sanctions: Cancel - Company Policy | Request Advice              | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Freeze         | L3 Pending | VALID_L3-P_SANC-2_NO_11  | Sanctions: Freeze                  | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Freeze         | L3 Pending | VALID_L3-P_SANC-2_NO_12  | Sanctions: Freeze                  | Request Advice              | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Fraud Investigator NO group    | Seize          | L3 Pending | VALID_L3-P_FRAUD-2_NO_02 | Fraud: Seize                       | Request Information         | 200000001 | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Fraud                 |
            | L3 TSS Fraud Investigator NO group    | Seize          | L3 Pending | VALID_L3-P_FRAUD-2_NO_03 | Fraud: Seize                       | Request Advice              | 200000001 | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Fraud                 |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Action         | Status     | Message ID      | Correct Outcome                    | Blocking Outcome            | ID 1      | ID 2      | Warning                                                                                               | Matches                 |
            | L1 TSS Investigator NO group          | Release        | L1 New     | %SWIFT_MX_L1-N% | NSI - Vessel not Individual        | NSI - Vessel not Individual | 624689    | 200000001 | NORDWLM005 - Action cannot be performed because at least one of Matches have Escalate Outcome added.  | 1 Sanctions and 1 Fraud |
            | L1 TSS Investigator NO group          | Release        | L1 New     | %SWIFT_MX_L1-N% | NSI - Vessel not Individual        | Escalate to L2              | 624689    | 1016689   | NORDWLM005 - Action cannot be performed because at least one of Matches have Escalate Outcome added.  | 2 Sanctions             |
            | L2 TSS Investigator NO group          | Release        | L2 Pending | %SWIFT_MX_L2-P% | Pass - Permissible Sectoral        | Pass - Permissible Sectoral | 624689    | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 1 Sanctions and 1 Fraud |
            | L2 TSS Investigator NO group          | Release        | L2 Pending | %SWIFT_MX_L2-P% | Pass - Permissible Sectoral        | Escalate to L3              | 624689    | 1016689   | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Sanctions             |
            | L2 TSS Investigator NO group          | Release        | L2 Pending | %SWIFT_MX_L2-P% | Pass - Permissible Sectoral        | Escalate to L3              | 624689    | 1016689   | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Sanctions             |
            | L2 TSS Investigator NO group          | Release        | L2 Pending | %SWIFT_MX_L2-P% | Pass - Permissible Sectoral        | Request Information         | 624689    | 1016689   | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Release        | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive   | Request Information         | 624689    | 1016689   | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Release        | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive   | Request Advice              | 624689    | 1016689   | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Sanctions             |
            | L2 TSS Investigator NO group          | Escalate       | L2 Pending | %SWIFT_MX_L2-P% | Escalate to L3                     | Pass - Permissible Sectoral | 624689    | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 1 Sanctions and 1 Fraud |
            | L2 TSS Investigator NO group          | Escalate       | L2 Pending | %SWIFT_MX_L2-P% | Escalate to L3                     | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L2 TSS Investigator NO group          | Request Review | L2 Pending | %SWIFT_MX_L2-P% | Pass - Permissible Sectoral        | Pass - Permissible Sectoral | 624689    | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 1 Sanctions and 1 Fraud |
            | L2 TSS Investigator NO group          | Request Review | L2 Pending | %SWIFT_MX_L2-P% | Pass - Permissible Sectoral        | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Request Review | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive   | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Request Review | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive   | Request Advice              | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Cancel         | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Cancel - Company Policy | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Cancel         | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Cancel - Company Policy | Request Advice              | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Freeze         | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Freeze                  | Request Information         | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Sanction Investigator NO group | Freeze         | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Freeze                  | Request Advice              | 624689    | 1016689   | NORDWLM015 - Action cannot be performed because at least one of Matches have Temporary Outcome added. | 2 Sanctions             |
            | L3 TSS Fraud Investigator NO group    | Seize          | L3 Pending | %SWIFT_MX_L3-P% | Fraud: Seize                       | Request Information         | 200000001 | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Fraud                 |
            | L3 TSS Fraud Investigator NO group    | Seize          | L3 Pending | %SWIFT_MX_L3-P% | Fraud: Seize                       | Request Advice              | 200000001 | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.  | 2 Fraud                 |


    @20-75
        @WLM
        @Sepa
        @Permissions
        @Workflows
        @Outcomes
        @Validations
        @Negative
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-75 Verify that the <Action> action cannot be performed if one of the matches does not have a confirmed review (status: <Status>, matches: <Matches>, 4-eyes: <4-eyes>)
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | <Status>     |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "<Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID>" on the WLM SEPA RT Alert Details screen
        And I confirm the review for the first match in the All Matches table on the WLM SEPA RT Alert Details screen
        And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
        Then I assert that the "NORDWLM016 - Action cannot be performed because at least one of Matches is not Confirmed." warning is displayed on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Action  | Status              | Message ID                | Outcome                            | ID        | Matches     | 4-eyes |
            | L1 TSS Investigator NO group          | Release | L1 Review Requested | VALID_L1-RR_SANC-2_NO_01  | NSI - Vessel not Individual        | 624689    | 2 Sanctions | Off    |
            | L2 TSS Investigator NO group          | Release | L2 Review Requested | VALID_L2-RR_SANC-2_NO_01  | Pass - Permissible Sectoral        | 624689    | 2 Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Release | L3 Review Requested | VALID_L3-RR_SANC-2_NO_01  | Sanctions: Pass - False Positive   | 624689    | 2 Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Cancel  | L3 Review Requested | VALID_L3-RR_SANC-2_NO_02  | Sanctions: Cancel - Company Policy | 624689    | 2 Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Freeze  | L3 Review Requested | VALID_L3-RR_SANC-2_NO_03  | Sanctions: Freeze                  | 624689    | 2 Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Seize   | L3 Review Requested | VALID_L3-RR_FRAUD-2_NO_01 | Fraud: Seize                       | 200000001 | 2 Fraud     | Off    |

#      | L1 TSS Investigator NO group          | Release | L1 Review Requested | VALID_L1-RR_SANC-2_NO_02  | NSI - Vessel not Individual        | 624689    | 2 Sanctions | On     |
#      | L2 TSS Investigator NO group          | Release | L2 Review Requested | VALID_L2-RR_SANC-2_NO_02  | Pass - Permissible Sectoral        | 624689    | 2 Sanctions | On     |
#      | L3 TSS Sanction Investigator NO group | Release | L3 Review Requested | VALID_L3-RR_SANC-2_NO_04  | Sanctions: Pass - False Positive   | 624689    | 2 Sanctions | On     |
#      | L3 TSS Sanction Investigator NO group | Cancel  | L3 Review Requested | VALID_L3-RR_SANC-2_NO_05  | Sanctions: Cancel - Company Policy | 624689    | 2 Sanctions | On     |
#      | L3 TSS Sanction Investigator NO group | Freeze  | L3 Review Requested | VALID_L3-RR_SANC-2_NO_06  | Sanctions: Freeze                  | 624689    | 2 Sanctions | On     |
#      | L3 TSS Fraud Investigator NO group    | Seize   | L3 Review Requested | VALID_L3-RR_FRAUD-2_NO_02 | Fraud: Seize                       | 200000001 | 2 Fraud     | On     |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Action  | Status              | Message ID       | Outcome                            | ID        | Matches     | 4-eyes |
            | L1 TSS Investigator NO group          | Release | L1 Review Requested | %SWIFT_MX_L1-RR% | NSI - Vessel not Individual        | 624689    | 2 Sanctions | Off    |
            | L2 TSS Investigator NO group          | Release | L2 Review Requested | %SWIFT_MX_L2-RR% | Pass - Permissible Sectoral        | 624689    | 2 Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Release | L3 Review Requested | %SWIFT_MX_L3-RR% | Sanctions: Pass - False Positive   | 624689    | 2 Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Cancel  | L3 Review Requested | %SWIFT_MX_L3-RR% | Sanctions: Cancel - Company Policy | 624689    | 2 Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Freeze  | L3 Review Requested | %SWIFT_MX_L3-RR% | Sanctions: Freeze                  | 624689    | 2 Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Seize   | L3 Review Requested | %SWIFT_MX_L3-RR% | Fraud: Seize                       | 200000001 | 2 Fraud     | Off    |

#      | L1 TSS Investigator NO group          | Release | L1 Review Requested | %SWIFT_MX_L1-RR% | NSI - Vessel not Individual        | 624689    | 2 Sanctions | On     |
#      | L2 TSS Investigator NO group          | Release | L2 Review Requested | %SWIFT_MX_L2-RR% | Pass - Permissible Sectoral        | 624689    | 2 Sanctions | On     |
#      | L3 TSS Sanction Investigator NO group | Release | L3 Review Requested | %SWIFT_MX_L3-RR% | Sanctions: Pass - False Positive   | 624689    | 2 Sanctions | On     |
#      | L3 TSS Sanction Investigator NO group | Cancel  | L3 Review Requested | %SWIFT_MX_L3-RR% | Sanctions: Cancel - Company Policy | 624689    | 2 Sanctions | On     |
#      | L3 TSS Sanction Investigator NO group | Freeze  | L3 Review Requested | %SWIFT_MX_L3-RR% | Sanctions: Freeze                  | 624689    | 2 Sanctions | On     |
#      | L3 TSS Fraud Investigator NO group    | Seize   | L3 Review Requested | %SWIFT_MX_L3-RR% | Fraud: Seize                       | 200000001 | 2 Fraud     | On     |

    @20-76
        @WLM
        @Sepa
        @Permissions
        @Workflows
        @Outcomes
        @Validations
        @Negative
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-76 Verify that the <2nd Inv Action> action cannot be performed if one of the matches has a blocking outcome from a previous level (status: <Final Status>, matches: 2 Sanctions, 4-eyes: Off)
        When I log into NetReveal as "<1st Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value            |
            | Active/Inactive | Active           |
            | Status          | <Initial Status> |
            | Message ID      | <Message ID>     |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide following outcomes: "<1st Inv Outcomes>" with comment "AutoTest"
        And I perform the "<1st Inv Action>" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Final Status>" on the WLM SEPA RT Alert Details screen
        When I am on Main Menu
        And I log out
        And I log into NetReveal as "<2nd Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value          |
            | Active/Inactive | Active         |
            | Status          | <Final Status> |
            | Message ID      | <Message ID>   |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "<2nd Inv Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "624689" on the WLM SEPA RT Alert Details screen
        And I perform the "<2nd Inv Action>" key action on the WLM SEPA RT Alert Details screen
        Then I assert that the "NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added." warning is displayed on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | 1st Investigator             | 2nd Investigator                      | 1st Inv Action | 2nd Inv Action | Initial Status | Final Status | Message ID              | 1st Inv Outcomes               | 2nd Inv Outcome                  |
            | L1 TSS Investigator NO group | L2 TSS Investigator NO group          | Escalate       | Escalate       | L1 New         | L2 Pending   | VALID_L1-N_SANC-2_NO_06 | Escalate to L2, Escalate to L2 | Escalate to L3                   |
            | L1 TSS Investigator NO group | L2 TSS Investigator NO group          | Escalate       | Release        | L1 New         | L2 Pending   | VALID_L1-N_SANC-2_NO_07 | Escalate to L2, Escalate to L2 | Pass - Permissible Sectoral      |
            | L2 TSS Investigator NO group | L3 TSS Sanction Investigator NO group | Escalate       | Release        | L2 Pending     | L3 Pending   | VALID_L2-P_SANC-2_NO_07 | Escalate to L3, Escalate to L3 | Sanctions: Pass - False Positive |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | 1st Investigator             | 2nd Investigator                      | 1st Inv Action | 2nd Inv Action | Initial Status | Final Status | Message ID      | 1st Inv Outcomes               | 2nd Inv Outcome                  |
            | L1 TSS Investigator NO group | L2 TSS Investigator NO group          | Escalate       | Escalate       | L1 New         | L2 Pending   | %SWIFT_MX_L1-N% | Escalate to L2, Escalate to L2 | Escalate to L3                   |
            | L1 TSS Investigator NO group | L2 TSS Investigator NO group          | Escalate       | Release        | L1 New         | L2 Pending   | %SWIFT_MX_L1-N% | Escalate to L2, Escalate to L2 | Pass - Permissible Sectoral      |
            | L2 TSS Investigator NO group | L3 TSS Sanction Investigator NO group | Escalate       | Release        | L2 Pending     | L3 Pending   | %SWIFT_MX_L2-P% | Escalate to L3, Escalate to L3 | Sanctions: Pass - False Positive |

    @20-77
        @WLM
        @Sepa
        @Permissions
        @Workflows
        @Outcomes
        @Validations
        @Negative
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-77 Verify that a user with the <User Role> role cannot set a final outcome for a <Blocking Match> match and therefore perform the <Action> action (status: <Status>, matches: 1 Sanctions and 1 Fraud, 4-eyes: Off)
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | <Status>     |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "<1st Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 1>" on the WLM SEPA RT Alert Details screen
        And I provide an outcome: "<2nd Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 2>" on the WLM SEPA RT Alert Details screen
        Then I assert that the "NORDWLM007 - You are not a member of the group related to chosen outcome type (Sanctions/Fraud)" warning is displayed on the WLM SEPA RT Alert Details screen
        When I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
        Then I assert that the "NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added." warning is displayed on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Action  | Status     | Message ID            | 1st Outcome                        | 2nd Outcome                        | ID 1      | ID 2      | Blocking Match |
            | L3 TSS Sanction Investigator NO group | Release | L3 Pending | VALID_L3-P_SF-2_NO_01 | Sanctions: Pass - False Positive   | Fraud: Pass - False Positive       | 624689    | 200000001 | Fraud          |
            | L3 TSS Sanction Investigator NO group | Cancel  | L3 Pending | VALID_L3-P_SF-2_NO_02 | Sanctions: Cancel - Company Policy | Fraud: Cancel - Fraud Concern      | 624689    | 200000001 | Fraud          |
            | L3 TSS Sanction Investigator NO group | Freeze  | L3 Pending | VALID_L3-P_SF-2_NO_03 | Sanctions: Freeze                  | Fraud: Pass - False Positive       | 624689    | 200000001 | Fraud          |
            | L3 TSS Fraud Investigator NO group    | Release | L3 Pending | VALID_L3-P_SF-2_NO_04 | Fraud: Pass - False Positive       | Sanctions: Pass - False Positive   | 200000001 | 624689    | Sanctions      |
            | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Pending | VALID_L3-P_SF-2_NO_05 | Fraud: Cancel - Fraud Concern      | Sanctions: Cancel - Company Policy | 200000001 | 624689    | Sanctions      |
            | L3 TSS Fraud Investigator NO group    | Seize   | L3 Pending | VALID_L3-P_SF-2_NO_06 | Fraud: Seize                       | Sanctions: Pass - False Positive   | 200000001 | 624689    | Sanctions      |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Action  | Status     | Message ID      | 1st Outcome                        | 2nd Outcome                        | ID 1      | ID 2      | Blocking Match |
            | L3 TSS Sanction Investigator NO group | Release | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive   | Fraud: Pass - False Positive       | 624689    | 200000001 | Fraud          |
            | L3 TSS Sanction Investigator NO group | Cancel  | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Cancel - Company Policy | Fraud: Cancel - Fraud Concern      | 624689    | 200000001 | Fraud          |
            | L3 TSS Sanction Investigator NO group | Freeze  | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Freeze                  | Fraud: Pass - False Positive       | 624689    | 200000001 | Fraud          |
            | L3 TSS Fraud Investigator NO group    | Release | L3 Pending | %SWIFT_MX_L3-P% | Fraud: Pass - False Positive       | Sanctions: Pass - False Positive   | 200000001 | 624689    | Sanctions      |
            | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Pending | %SWIFT_MX_L3-P% | Fraud: Cancel - Fraud Concern      | Sanctions: Cancel - Company Policy | 200000001 | 624689    | Sanctions      |
            | L3 TSS Fraud Investigator NO group    | Seize   | L3 Pending | %SWIFT_MX_L3-P% | Fraud: Seize                       | Sanctions: Pass - False Positive   | 200000001 | 624689    | Sanctions      |

    @20-78
        @WLM
        @Sepa
        @Permissions
        @Workflows
        @Outcomes
        @Validations
        @Negative
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-78 Verify that the <Action> action cannot be performed if a Sanctions match has a <Sanctions Outcome> outcome and a Fraud match has a <Fraud Outcome> outcome (status: <Status>, matches: 1 Sanctions and 1 Fraud, 4-eyes: Off)
        When I log into NetReveal as "<1st Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | <Status>     |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "<1st Inv Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 1>" on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out
        And I log into NetReveal as "<2nd Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | <Status>     |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "<2nd Inv Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 2>" on the WLM SEPA RT Alert Details screen
        And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
        Then I assert that the "<Warning>" warning is displayed on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | 1st Investigator                      | 2nd Investigator                      | Action  | Status     | Message ID            | 1st Inv Outcome                    | 2nd Inv Outcome                    | Sanctions Outcome | Fraud Outcome | ID 1      | ID 2      | Warning                                                                                                         |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Release | L3 Pending | VALID_L3-P_SF-2_NO_07 | Sanctions: Cancel - Company Policy | Fraud: Pass - False Positive       | Cancel            | Release       | 624689    | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.            |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Release | L3 Pending | VALID_L3-P_SF-2_NO_08 | Sanctions: Freeze                  | Fraud: Pass - False Positive       | Freeze            | Release       | 624689    | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.            |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Pending | VALID_L3-P_SF-2_NO_09 | Sanctions: Freeze                  | Fraud: Cancel - Fraud Concern      | Freeze            | Cancel        | 624689    | 200000001 | NORDWLM010 - Action cannot be performed because at least one of Matches have 'Freeze' or 'Seize' Outcome added. |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Seize   | L3 Pending | VALID_L3-P_SF-2_NO_10 | Sanctions: Freeze                  | Fraud: Seize                       | Freeze            | Seize         | 624689    | 200000001 | NORDWLM011 - Action cannot be performed because at least one of Matches have 'Freeze' Outcome added.            |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Release | L3 Pending | VALID_L3-P_SF-2_NO_11 | Fraud: Cancel - Fraud Concern      | Sanctions: Pass - False Positive   | Release           | Cancel        | 200000001 | 624689    | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.            |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Release | L3 Pending | VALID_L3-P_SF-2_NO_12 | Fraud: Seize                       | Sanctions: Pass - False Positive   | Release           | Seize         | 200000001 | 624689    | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.            |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Pending | VALID_L3-P_SF-2_NO_13 | Fraud: Seize                       | Sanctions: Cancel - Company Policy | Cancel            | Seize         | 200000001 | 624689    | NORDWLM010 - Action cannot be performed because at least one of Matches have 'Freeze' or 'Seize' Outcome added. |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | 1st Investigator                      | 2nd Investigator                      | Action  | Status     | Message ID      | 1st Inv Outcome                    | 2nd Inv Outcome                    | Sanctions Outcome | Fraud Outcome | ID 1      | ID 2      | Warning                                                                                                         |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Release | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Cancel - Company Policy | Fraud: Pass - False Positive       | Cancel            | Release       | 624689    | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.            |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Release | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Freeze                  | Fraud: Pass - False Positive       | Freeze            | Release       | 624689    | 200000001 | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.            |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Freeze                  | Fraud: Cancel - Fraud Concern      | Freeze            | Cancel        | 624689    | 200000001 | NORDWLM010 - Action cannot be performed because at least one of Matches have 'Freeze' or 'Seize' Outcome added. |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Seize   | L3 Pending | %SWIFT_MX_L3-P% | Sanctions: Freeze                  | Fraud: Seize                       | Freeze            | Seize         | 624689    | 200000001 | NORDWLM011 - Action cannot be performed because at least one of Matches have 'Freeze' Outcome added.            |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Release | L3 Pending | %SWIFT_MX_L3-P% | Fraud: Cancel - Fraud Concern      | Sanctions: Pass - False Positive   | Release           | Cancel        | 200000001 | 624689    | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.            |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Release | L3 Pending | %SWIFT_MX_L3-P% | Fraud: Seize                       | Sanctions: Pass - False Positive   | Release           | Seize         | 200000001 | 624689    | NORDWLM002 - Action cannot be performed because at least one of Matches have blocking Outcome added.            |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Pending | %SWIFT_MX_L3-P% | Fraud: Seize                       | Sanctions: Cancel - Company Policy | Cancel            | Seize         | 200000001 | 624689    | NORDWLM010 - Action cannot be performed because at least one of Matches have 'Freeze' or 'Seize' Outcome added. |

    @20-79
        @WLM
        @Sepa
        @Permissions
        @Workflows
        @Outcomes
        @Validations
        @Positive
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-79 Verify that the <Action> action can be performed if a Sanctions match has a <Sanctions Outcome> outcome and a Fraud match has a <Fraud Outcome> outcome (<Status Before> -> <Status After>, matches: 1 Sanctions and 1 Fraud, 4-eyes: Off)
        When I log into NetReveal as "<1st Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value           |
            | Active/Inactive | Active          |
            | Status          | <Status Before> |
            | Message ID      | <Message ID>    |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "<1st Inv Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 1>" on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out
        And I log into NetReveal as "<2nd Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value           |
            | Active/Inactive | Active          |
            | Status          | <Status Before> |
            | Message ID      | <Message ID>    |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "<2nd Inv Outcome>" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "<ID 2>" on the WLM SEPA RT Alert Details screen
        And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and save changes on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | 1st Investigator                      | 2nd Investigator                      | Action  | Status Before | Status After | Message ID            | 1st Inv Outcome                    | 2nd Inv Outcome                    | Sanctions Outcome | Fraud Outcome | ID 1      | ID 2      |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Release | L3 Pending    | L3 Released  | VALID_L3-P_SF-2_NO_14 | Sanctions: Pass - False Positive   | Fraud: Pass - False Positive       | Release           | Release       | 624689    | 200000001 |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Pending    | L3 Cancelled | VALID_L3-P_SF-2_NO_15 | Sanctions: Pass - False Positive   | Fraud: Cancel - Fraud Concern      | Release           | Cancel        | 624689    | 200000001 |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Pending    | L3 Cancelled | VALID_L3-P_SF-2_NO_16 | Sanctions: Cancel - Company Policy | Fraud: Cancel - Fraud Concern      | Cancel            | Cancel        | 624689    | 200000001 |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Seize   | L3 Pending    | L3 Seized    | VALID_L3-P_SF-2_NO_17 | Sanctions: Pass - False Positive   | Fraud: Seize                       | Release           | Seize         | 624689    | 200000001 |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Seize   | L3 Pending    | L3 Seized    | VALID_L3-P_SF-2_NO_18 | Sanctions: Cancel - Company Policy | Fraud: Seize                       | Cancel            | Seize         | 624689    | 200000001 |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Release | L3 Pending    | L3 Released  | VALID_L3-P_SF-2_NO_19 | Fraud: Pass - False Positive       | Sanctions: Pass - False Positive   | Release           | Release       | 200000001 | 624689    |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Pending    | L3 Cancelled | VALID_L3-P_SF-2_NO_20 | Fraud: Pass - False Positive       | Sanctions: Cancel - Company Policy | Cancel            | Release       | 200000001 | 624689    |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Pending    | L3 Cancelled | VALID_L3-P_SF-2_NO_21 | Fraud: Cancel - Fraud Concern      | Sanctions: Cancel - Company Policy | Cancel            | Cancel        | 200000001 | 624689    |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Pending    | L3 Frozen    | VALID_L3-P_SF-2_NO_22 | Fraud: Pass - False Positive       | Sanctions: Freeze                  | Freeze            | Release       | 200000001 | 624689    |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Pending    | L3 Frozen    | VALID_L3-P_SF-2_NO_23 | Fraud: Cancel - Fraud Concern      | Sanctions: Freeze                  | Freeze            | Cancel        | 200000001 | 624689    |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Pending    | L3 Frozen    | VALID_L3-P_SF-2_NO_24 | Fraud: Seize                       | Sanctions: Freeze                  | Freeze            | Seize         | 200000001 | 624689    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | 1st Investigator                      | 2nd Investigator                      | Action  | Status Before | Status After | Message ID      | 1st Inv Outcome                    | 2nd Inv Outcome                    | Sanctions Outcome | Fraud Outcome | ID 1      | ID 2      |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Release | L3 Pending    | L3 Released  | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive   | Fraud: Pass - False Positive       | Release           | Release       | 624689    | 200000001 |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Pending    | L3 Cancelled | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive   | Fraud: Cancel - Fraud Concern      | Release           | Cancel        | 624689    | 200000001 |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Pending    | L3 Cancelled | %SWIFT_MX_L3-P% | Sanctions: Cancel - Company Policy | Fraud: Cancel - Fraud Concern      | Cancel            | Cancel        | 624689    | 200000001 |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Seize   | L3 Pending    | L3 Seized    | %SWIFT_MX_L3-P% | Sanctions: Pass - False Positive   | Fraud: Seize                       | Release           | Seize         | 624689    | 200000001 |
            | L3 TSS Sanction Investigator NO group | L3 TSS Fraud Investigator NO group    | Seize   | L3 Pending    | L3 Seized    | %SWIFT_MX_L3-P% | Sanctions: Cancel - Company Policy | Fraud: Seize                       | Cancel            | Seize         | 624689    | 200000001 |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Release | L3 Pending    | L3 Released  | %SWIFT_MX_L3-P% | Fraud: Pass - False Positive       | Sanctions: Pass - False Positive   | Release           | Release       | 200000001 | 624689    |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Pending    | L3 Cancelled | %SWIFT_MX_L3-P% | Fraud: Pass - False Positive       | Sanctions: Cancel - Company Policy | Cancel            | Release       | 200000001 | 624689    |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Pending    | L3 Cancelled | %SWIFT_MX_L3-P% | Fraud: Cancel - Fraud Concern      | Sanctions: Cancel - Company Policy | Cancel            | Cancel        | 200000001 | 624689    |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Pending    | L3 Frozen    | %SWIFT_MX_L3-P% | Fraud: Pass - False Positive       | Sanctions: Freeze                  | Freeze            | Release       | 200000001 | 624689    |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Pending    | L3 Frozen    | %SWIFT_MX_L3-P% | Fraud: Cancel - Fraud Concern      | Sanctions: Freeze                  | Freeze            | Cancel        | 200000001 | 624689    |
            | L3 TSS Fraud Investigator NO group    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Pending    | L3 Frozen    | %SWIFT_MX_L3-P% | Fraud: Seize                       | Sanctions: Freeze                  | Freeze            | Seize         | 200000001 | 624689    |


    @20-80
        @WLM
        @Sepa
        @Permissions
        @Workflows
        @Outcomes
        @Validations
        @Positive
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-80 Verify that the Release action can be performed on L2 after modifying a releasing outcome selected on L1 (L2 Pending -> L2 Released, matches: 2 Sanctions, 4-eyes: Off)
        When I log into NetReveal as "<1st Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | L1 New       |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide following outcomes: "NSI - Vessel not Individual, Escalate to L2" with comment ""
        And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "L2 Pending" on the WLM SEPA RT Alert Details screen
        When I am on Main Menu
        And I log out
        And I log into NetReveal as "<2nd Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | L2 Pending   |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide following outcomes: "Pass - Permissible Sectoral, Pass - Permissible Sectoral" with comment "AutoTest"
        And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "L2 Released" on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | 1st Investigator             | 2nd Investigator             | Message ID              |
            | L1 TSS Investigator NO group | L2 TSS Investigator NO group | VALID_L1-N_SANC-2_NO_08 |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | 1st Investigator             | 2nd Investigator             | Message ID      |
            | L1 TSS Investigator NO group | L2 TSS Investigator NO group | %SWIFT_MX_L1-N% |

    @20-81
        @WLM
        @Sepa
        @Permissions
        @Workflows
        @Outcomes
        @Validations
        @Positive
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-81 Verify that the Release action can be performed on L3 after modifying a releasing outcome selected on L2 (L3 Pending -> L3 Released, matches: 2 Sanctions, 4-eyes: Off)
        When I log into NetReveal as "<1st Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | L2 Pending   |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide following outcomes: "Pass - Permissible Sectoral, Escalate to L3" with comment "AutoTest"
        And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "L3 Pending" on the WLM SEPA RT Alert Details screen
        When I am on Main Menu
        And I log out
        And I log into NetReveal as "<2nd Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | L3 Pending   |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide following outcomes: "Sanctions: Pass - False Positive, Sanctions: Pass - False Positive" with comment "AutoTest"
        And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and save changes on the EIM Action Comment screen
        Then I assert that the alert workflow status is "L3 Released" on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | 1st Investigator             | 2nd Investigator                      | Message ID              |
            | L2 TSS Investigator NO group | L3 TSS Sanction Investigator NO group | VALID_L2-P_SANC-2_NO_08 |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | 1st Investigator             | 2nd Investigator                      | Message ID      |
            | L2 TSS Investigator NO group | L3 TSS Sanction Investigator NO group | %SWIFT_MX_L2-P% |

    @20-82
        @WLM
        @Sepa
        @Permissions
        @Workflows
        @Outcomes
        @Validations
        @Positive
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-82 Verify that the Release action can be performed on L3 after modifying a releasing outcome selected on L1 (L3 Pending -> L3 Released, matches: 2 Sanctions, 4-eyes: Off)
        When I log into NetReveal as "<1st Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | L1 New       |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "NSI - Vessel not Individual" and a comment: "" for the first match with a given Watchlist Entry ID: "624689" on the WLM SEPA RT Alert Details screen
        And I provide an outcome: "Escalate to L2" and a comment: "" for the first match with a given Watchlist Entry ID: "1016689" on the WLM SEPA RT Alert Details screen
        And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "L2 Pending" on the WLM SEPA RT Alert Details screen
        When I am on Main Menu
        And I log out
        And I log into NetReveal as "<2nd Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | L2 Pending   |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "Escalate to L3" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "1016689" on the WLM SEPA RT Alert Details screen
        And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "L3 Pending" on the WLM SEPA RT Alert Details screen
        When I am on Main Menu
        And I log out
        And I log into NetReveal as "<3rd Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | L3 Pending   |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide following outcomes: "Sanctions: Pass - False Positive, Sanctions: Pass - False Positive" with comment "AutoTest"
        And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and save changes on the EIM Action Comment screen
        Then I assert that the alert workflow status is "L3 Released" on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | 1st Investigator             | 2nd Investigator             | 3rd Investigator                      | Message ID              |
            | L1 TSS Investigator NO group | L2 TSS Investigator NO group | L3 TSS Sanction Investigator NO group | VALID_L1-N_SANC-2_NO_09 |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | 1st Investigator             | 2nd Investigator             | 3rd Investigator                      | Message ID      |
            | L1 TSS Investigator NO group | L2 TSS Investigator NO group | L3 TSS Sanction Investigator NO group | %SWIFT_MX_L1-N% |

    @20-84
        @WLM
        @Sepa
        @Permissions
        @Workflows
        @Outcomes
        @Validations
        @Positive
        @EBE000320-1623
        @EBE000320-2264
    Scenario Outline: 20-84 Verify that the Release action can be performed on L3 without modifying releasing outcomes selected on L1 and L2 (L3 Pending -> L3 Released, matches: 3 Sanctions, 4-eyes: Off)
        When I log into NetReveal as "<1st Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | L1 New       |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "NSI - Vessel not Individual" and a comment: "" for the first match with a given Watchlist Entry ID: "624689" on the WLM SEPA RT Alert Details screen
        And I provide an outcome: "Escalate to L2" and a comment: "" for the first match with a given Watchlist Entry ID: "1016689" on the WLM SEPA RT Alert Details screen
        And I provide an outcome: "Escalate to L2" and a comment: "" for the first match with a given Watchlist Entry ID: "1752925" on the WLM SEPA RT Alert Details screen
        And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "L2 Pending" on the WLM SEPA RT Alert Details screen
        When I am on Main Menu
        And I log out
        And I log into NetReveal as "<2nd Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | L2 Pending   |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "Pass - Permissible Sectoral" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "1016689" on the WLM SEPA RT Alert Details screen
        And I provide an outcome: "Escalate to L3" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "1752925" on the WLM SEPA RT Alert Details screen
        And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "L3 Pending" on the WLM SEPA RT Alert Details screen
        When I am on Main Menu
        And I log out
        And I log into NetReveal as "<3rd Investigator>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value        |
            | Active/Inactive | Active       |
            | Status          | L3 Pending   |
            | Message ID      | <Message ID> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide an outcome: "Sanctions: Pass - False Positive" and a comment: "AutoTest" for the first match with a given Watchlist Entry ID: "1752925" on the WLM SEPA RT Alert Details screen
        And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and save changes on the EIM Action Comment screen
        Then I assert that the alert workflow status is "L3 Released" on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | 1st Investigator             | 2nd Investigator             | 3rd Investigator                      | Message ID              |
            | L1 TSS Investigator NO group | L2 TSS Investigator NO group | L3 TSS Sanction Investigator NO group | VALID_L1-N_SANC-2_NO_09 |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | 1st Investigator             | 2nd Investigator             | 3rd Investigator                      | Message ID      |
            | L1 TSS Investigator NO group | L2 TSS Investigator NO group | L3 TSS Sanction Investigator NO group | %SWIFT_MX_L1-N% |

    @20-91
        @WLM
        @SingleLookup
        @EBE000320-2926
    Scenario Outline: 20-91 Verify that matches present in alert details but they are suppressed (Single Lookup):
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Watchlist Manager->Single Lookup"
        And I change Data Source to "SWIFT_MX" on Single Lookup screen
        And I enter following values to datasource fields on Single Lookup screen: "<Fields:Values>"
        And I process values with storing alerts on Single Lookup screen
        And I open generated alert on Single Lookup screen
        Then I assert that following data is in All Matches section on Alert Details screen "<All Matches Data>"
        And I am on Main Menu
        And I log out

        Examples:
            | Fields:Values                                                                                         | All Matches Data                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | organisation:Nordea Bank Denmark,creditor_name:Robert Mugabe Gabriel Mugabe                           | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
            | organisation:Nordea Bank Denmark,creditor_name:Robert Mugabe Gabriel                                  | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
            | organisation:Nordea Bank London,creditor_name:Aleksandr Viktorovich Galkin                            | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorov…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Halkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Alexander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Mat…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Oleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}] |
            | organisation:Nordea Bank London,creditor_name:Aleksandr Galkin Oleksandr Halkin                       | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Alexandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 8…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr V Halkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match &…', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
            | organisation:Nordea Bank London,creditor_name:Mustafa Tlass Tala                                      | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafá Tlas creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tlass Tala', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa T Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                    |
            | organisation:Nordea Bank Denmark,creditor_address_line:Robert Mugabe Gabriel                          | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
            | organisation:Nordea Bank Denmark,creditor_address_line:Robert Mugabe                                  | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
            | organisation:Nordea Bank Denmark,creditor_name:Crimean Sea Ports,creditor_address_line:Yamal 300      | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Ports', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal-300', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
            | organisation:Nordea Bank London,creditor_name:IBDA C,creditor_address_line:Hromadskyy rukh Novorosiya | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA-C', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Novorossiya', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
            | organisation:Nordea Bank Denmark,remittance_additional_information:RA 02791                           | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA-02791', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
            | organisation:Nordea Bank London,remittance_additional_information:Orenair VQ-BTG                      | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% VQ-BTG', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
            | organisation:Nordea Bank Denmark,remittance_additional_information:Transflot 02                       | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot-02', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
            | organisation:Nordea Bank London,remittance_additional_information:Djebel Amilah                       | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Jebel Amilah', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |

    @20-92
        @WLM
        @Sepa
        @EBE000320-2926
    Scenario Outline: 20-92 Verify that matches present in alert details and are not suppressed (Single Lookup):
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Watchlist Manager->Single Lookup"
        And I change Data Source to "SWIFT_MX" on Single Lookup screen
        And I enter following values to datasource fields on Single Lookup screen: "<Fields:Values>"
        And I process values with storing alerts on Single Lookup screen
        And I open generated alert on Single Lookup screen
        Then I assert that following data is in All Matches section on Alert Details screen "<All Matches Data>"
        And I am on Main Menu
        And I log out

        Examples:
            | Fields:Values                                                                                         | All Matches Data                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
            | organisation:Nordea Bank Denmark,creditor_name:Robert Mugabe Gabriel Mugabe                           | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
            | organisation:Nordea Bank Denmark,creditor_name:Sahib Hottak                                           | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
            | organisation:Nordea Bank Denmark,creditor_name:Robert Mugabe Gabriel                                  | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | organisation:Nordea Bank London,creditor_name:Aleksandr Galkin Oleksandr Halkin                       | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr Halkin', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
            | organisation:Nordea Bank London,creditor_name:Mustafa Tlass Tala                                      | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlas Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass Tala creditor_name = Mustafa T…', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlas creditor_name = Mustafa Tlass Tala Free …', 'Outcome Comment': ''}]                        |
            | organisation:Nordea Bank Denmark,creditor_name:Sahib Hottak,ultimate_creditor_name:Sahib Hottak       | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}] |
            | organisation:Nordea Bank Denmark,creditor_address_line:Robert Mugabe Gabriel                          | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | organisation:Nordea Bank Denmark,creditor_address_line:Robert Mugabe                                  | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | organisation:Nordea Bank Denmark,creditor_name:Crimean Sea Ports,creditor_address_line:Yamal 300      | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Sea Ports', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal 300', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
            | organisation:Nordea Bank London,creditor_name:IBDA C,creditor_address_line:Hromadskyy rukh Novorosiya | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA C', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Hromadskyy rukh Novorosiya', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                        |
            | organisation:Nordea Bank Denmark,remittance_additional_information:RA 02791                           | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA 02791', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
            | organisation:Nordea Bank London,remittance_additional_information:Orenair VQ-BTG                      | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTG', 'Outcome Comment': ''}, {'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTS', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                            |
            | organisation:Nordea Bank Denmark,remittance_additional_information:Transflot 02                       | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot 02', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | organisation:Nordea Bank London,remittance_additional_information:Djebel Amilah                       | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Djebel Amilah', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |

    @20-129
        @Functional
        @Positive
        @Workflows
        @WLM
        @SWIFT
        @Outcomes
        @EBE000320-4315
    Scenario Outline: 20-129 Verify that all required Sanctions match outcomes are present in "Outcome" dropdown on WLM SWIFT Batch Alert Details screen (status: <Status>)
        When I log into NetReveal as "L3 TSS Sanction Investigator NO group"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value               |
            | Created Between (From) | 01/01/2018          |
            | Alert Source           | Batch               |
            | Check Reason           | tss_g_sanc_ind_name |
            | Active/Inactive        | Active              |
            | Status                 | <Status>            |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:
            | Sanctions: Pass - False Positive          |
            | Sanctions: Pass - No US Nexus             |
            | Sanctions: Pass - Sectoral Sanction       |
            | Sanctions: Pass - GFCC Exemption in Place |
            | Sanctions: Permissible - General Licence  |
            | Sanctions: Permissible - Specific Licence |
            | Sanctions: Permissible - Other            |
            | Sanctions: Concern - Company Policy       |
            | Sanctions: Concern - Sanctions            |
            | Sanctions: Concern - Lack of Information  |
            | Sanctions: Concern - AML                  |
            | Sanctions: Concern - Other Reason         |
            | Request Advice                            |
            | Request Information                       |
        And I am on Main Menu
        And I log out

        Examples:
            | Status                  |
            | L3 Pending              |
            | L3 Review Requested     |
            | L3 Awaiting Information |
            | L3 Information Received |
            | L3 Awaiting Advice      |
            | L3 Advice Received      |

    @20-133
        @WLM
        @Sepa
        @Outcome
        @Positive
        @Workflows
        @TssLevel3
    Scenario Outline: Verify that "Permissible - Other" outcome is available for L3 Sanction units (investigator, trainee) on sanction matches for L3 alerts
        When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
        And I am on Main Menu
        And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                     |
            | Created Between (From) | 01/01/2000                |
            | Data Source            | SWIFT_MX                  |
            | Message ID             | %EBE000320-2996%positive% |
            | Active/Inactive        | Active                    |
            | Status                 | <Statuses>                |
            | Organization Unit      | Nordea Bank Sweden        |
        And I open first alert from search results list on All Alerts screen
        Then I assert that screen ID of the page contains: "RTAlertDetails"
        And I assert that Outcome dropdown contains following options on WLM SEPA Alert Details screen:
            | Sanctions: Permissible - Other |
        And I am on Main Menu
        And I log out

        Examples:
            | Statuses                |
            | L3 Advice Received      |
            | L3 Awaiting Advice      |
            | L3 Awaiting Information |
            | L3 Information Received |
            | L3 Pending              |
            | L3 Review Requested     |

    @20-134
    @WLM
    @Sepa
    @Outcome
    @Positive
    @Workflows
    @TssLevel3
    Scenario: Verify that after setting L3 Information Received alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
        When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
        And I am on Main Menu
        And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                    |
            | Created Between (From) | 01/01/2000               |
            | Data Source            | SWIFT_MX                 |
            | Message ID             | %EBE000320-2996%outcome% |
            | Active/Inactive        | Active                   |
            | Status                 | L3 Information Received  |
            | Organization Unit      | Nordea Bank Sweden       |
        And I open first alert from search results list on All Alerts screen
        Then I assert that screen ID of the page contains: "RTAlertDetails"
        When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
        And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
        When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
        When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
        When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
        When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
        Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
        When I click button with label: "Cancel"
        Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
        When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
        Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
        When I click button with label: "Cancel"
        Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
        And I am on Main Menu
        And I log out

    @20-135
    @WLM
    @Sepa
    @Outcome
    @Positive
    @Workflows
    @TssLevel3
    Scenario: Verify that after setting L3 Pending matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
        When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
        And I am on Main Menu
        And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                    |
            | Created Between (From) | 01/01/2000               |
            | Data Source            | SWIFT_MX                 |
            | Message ID             | %EBE000320-2996%outcome% |
            | Active/Inactive        | Active                   |
            | Status                 | L3 Pending               |
            | Organization Unit      | Nordea Bank Sweden       |
        And I open first alert from search results list on All Alerts screen
        Then I assert that screen ID of the page contains: "RTAlertDetails"
        When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
        And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
        When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
        When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
        When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
        When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
        Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
        When I click button with label: "Cancel"
        Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
        When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
        Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
        When I click button with label: "Cancel"
        Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
        And I am on Main Menu
        And I log out

    @20-136
    @WLM
    @Sepa
    @Outcome
    @Positive
    @Workflows
    @TssLevel3
    Scenario: Verify that after setting L3 Review Requested alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
        When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
        And I am on Main Menu
        And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                    |
            | Created Between (From) | 01/01/2000               |
            | Data Source            | SWIFT_MX                 |
            | Message ID             | %EBE000320-2996%outcome% |
            | Active/Inactive        | Active                   |
            | Status                 | L3 Review Requested      |
            | Organization Unit      | Nordea Bank Sweden       |
        And I open first alert from search results list on All Alerts screen
        Then I assert that screen ID of the page contains: "RTAlertDetails"
        When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
        And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
        When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
        When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
        When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
        When I confirm the review for the first match in the All Matches table on the WLM SEPA RT Alert Details screen
        And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
        Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
        When I click button with label: "Cancel"
        Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
        And I am on Main Menu
        And I log out

    @20-137
    @WLM
    @Sepa
    @Outcome
    @Positive
    @Workflows
    @TssLevel3
    Scenario: Verify that after setting L3 Advice Received alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
        When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
        And I am on Main Menu
        And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                    |
            | Created Between (From) | 01/01/2000               |
            | Data Source            | SWIFT_MX                 |
            | Message ID             | %EBE000320-2996%outcome% |
            | Active/Inactive        | Active                   |
            | Status                 | L3 Advice Received       |
            | Organization Unit      | Nordea Bank Sweden       |
        And I open first alert from search results list on All Alerts screen
        Then I assert that screen ID of the page contains: "RTAlertDetails"
        When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
        And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
        When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
        When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
        When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
        When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
        Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
        When I click button with label: "Cancel"
        Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
        When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
        Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
        When I click button with label: "Cancel"
        Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
        And I am on Main Menu
        And I log out

    @20-138
    @WLM
    @Sepa
    @Outcome
    @Positive
    @Workflows
    @TssLevel3
    Scenario: Verify that after setting L3 Awaiting Information alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
        When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
        And I am on Main Menu
        And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                    |
            | Created Between (From) | 01/01/2000               |
            | Data Source            | SWIFT_MX                 |
            | Message ID             | %EBE000320-2996%outcome% |
            | Active/Inactive        | Active                   |
            | Status                 | L3 Awaiting Information  |
            | Organization Unit      | Nordea Bank Sweden       |
        And I open first alert from search results list on All Alerts screen
        Then I assert that screen ID of the page contains: "RTAlertDetails"
        When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
        And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
        When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
        When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
        When I perform the "Info Received" key action on the WLM SEPA RT Alert Details screen
        Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
        When I click button with label: "Cancel"
        Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
        When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
        Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
        When I click button with label: "Cancel"
        Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
        When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
        Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
        When I click button with label: "Cancel"
        Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
        And I am on Main Menu
        And I log out

    @20-139
    @WLM
    @Sepa
    @Outcome
    @Positive
    @Workflows
    @TssLevel3
    Scenario: Verify that after setting L3 Awaiting Advice alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
        When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
        And I am on Main Menu
        And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                    |
            | Created Between (From) | 01/01/2000               |
            | Data Source            | SWIFT_MX                 |
            | Message ID             | %EBE000320-2996%outcome% |
            | Active/Inactive        | Active                   |
            | Status                 | L3 Awaiting Advice       |
            | Organization Unit      | Nordea Bank Sweden       |
        And I open first alert from search results list on All Alerts screen
        Then I assert that screen ID of the page contains: "RTAlertDetails"
        When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
        And I perform the "Advice Received" key action on the WLM SEPA RT Alert Details screen
        Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
        When I click button with label: "Cancel"
        Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
        And I am on Main Menu
        And I log out

    @20-140
        @WLM
        @Sepa
        @Outcome
        @Negative
        @Workflows
    Scenario Outline: Verify that "Permissible - Other" outcome cannot be set by L1 and L2 units "<User>" on L1, L2 alerts
        When I log into NetReveal as "<User>"
        And I am on Main Menu
        And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value              |
            | Created Between (From) | 01/01/2000         |
            | Data Source            | SWIFT_MX           |
            | Message ID             | <Message ID>       |
            | Active/Inactive        | Active             |
            | Status                 | <Statuses>         |
            | Organization Unit      | Nordea Bank Sweden |
        And I open first alert from search results list on All Alerts screen
        Then I assert that screen ID of the page contains: "RTAlertDetails"
        And I assert that Outcome dropdown does not contain following options on WLM SEPA Alert Details screen:
            | Sanctions: Permissible - Other |
        And I am on Main Menu
        And I log out

        Examples:
            | User                         | Statuses                | Message ID                        |
            | L1 TSS Investigator SE group | L1 New                  | %EBE000320-2996%negative%         |
            | L1 TSS Investigator SE group | L1 Review Requested     | %EBE000320-2996%negative%         |
            | L2 TSS Investigator SE group | L2 Awaiting Information | %EBE000320-2996%negative%         |
            | L2 TSS Investigator SE group | L2 Information Received | %EBE000320-2996%negative%         |
            | L2 TSS Investigator SE group | L2 Pending              | %EBE000320-2996%negative%         |
            | L2 TSS Investigator SE group | L2 Review Requested     | %EBE000320-2996%negative%         |
            | L1 TSS Trainee SE group      | L1 New                  | %EBE000320-2996%negative#trainee% |
            | L1 TSS Trainee SE group      | L1 Review Requested     | %EBE000320-2996%negative#trainee% |
            | L2 TSS Trainee SE group      | L2 Awaiting Information | %EBE000320-2996%negative#trainee% |
            | L2 TSS Trainee SE group      | L2 Information Received | %EBE000320-2996%negative#trainee% |
            | L2 TSS Trainee SE group      | L2 Pending              | %EBE000320-2996%negative#trainee% |
            | L2 TSS Trainee SE group      | L2 Review Requested     | %EBE000320-2996%negative#trainee% |

    @20-141
        @WLM
        @Sepa
        @Outcome
        @Negative
        @Workflows
    Scenario Outline: Verify that "Permissible - Other" outcome cannot be set by L3 Fraud units "<User>" on L3 Fraud alerts
        When I log into NetReveal as "<User>"
        And I am on Main Menu
        And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value              |
            | Created Between (From) | 01/01/2000         |
            | Data Source            | SWIFT_MX           |
            | Message ID             | <Message ID>       |
            | Active/Inactive        | Active             |
            | Status                 | <Statuses>         |
            | Organization Unit      | Nordea Bank Sweden |
        And I open first alert from search results list on All Alerts screen
        Then I assert that screen ID of the page contains: "RTAlertDetails"
        When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
        Then I assert that the "You are not a member of the group related to chosen outcome type (Sanctions/Fraud)" warning is displayed on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | User                               | Statuses                | Message ID                             |
            | L3 TSS Fraud Investigator SE group | L3 Advice Received      | %EBE000320-2996%negative#fraud%        |
            | L3 TSS Fraud Investigator SE group | L3 Awaiting Advice      | %EBE000320-2996%negative#fraud%        |
            | L3 TSS Fraud Investigator SE group | L3 Awaiting Information | %EBE000320-2996%negative#fraud%        |
            | L3 TSS Fraud Investigator SE group | L3 Information Received | %EBE000320-2996%negative#fraud%        |
            | L3 TSS Fraud Investigator SE group | L3 Pending              | %EBE000320-2996%negative#fraud%        |
            | L3 TSS Fraud Investigator SE group | L3 Review Requested     | %EBE000320-2996%negative#fraud%        |
            | L3 TSS Fraud Trainee SE group      | L3 Advice Received      | %EBE000320-2996%negative#fraudtrainee% |
            | L3 TSS Fraud Trainee SE group      | L3 Awaiting Advice      | %EBE000320-2996%negative#fraudtrainee% |
            | L3 TSS Fraud Trainee SE group      | L3 Awaiting Information | %EBE000320-2996%negative#fraudtrainee% |
            | L3 TSS Fraud Trainee SE group      | L3 Information Received | %EBE000320-2996%negative#fraudtrainee% |
            | L3 TSS Fraud Trainee SE group      | L3 Pending              | %EBE000320-2996%negative#fraudtrainee% |
            | L3 TSS Fraud Trainee SE group      | L3 Review Requested     | %EBE000320-2996%negative#fraudtrainee% |