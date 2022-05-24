#mvn clean verify -Dtags="@22" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@22
@BasePlat
@Permissions
@AllAlertsScreen
@NetReveal

Feature: 22 All Alerts Screen

  Background:
    Given I open NetReveal Environment

  @ignore
    @22-1
    @P2
    @WLM
    @AML
    @Screens
    @Workflows
    @TssLevel1
    @TssLevel2
    @TssLevel3
    @Visibility
    @Negative
    @MassActionLinkAlertToNewCase
    @MassActionLinkAlertToExistingCase
    @MassActionLinkAlertToTheCurrentCase
    @MassActionSendEmail
    @AllAlertsScreenWLM
    @AllAlertsScreenGeneric
  Scenario Outline: 22-1 Verify that logged user with <User Role> role cannot perform <Action> mass action on alerts on <View> view
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I assert that I don't see "<Action>" button in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

#  @EBE000320-625
#    Examples:
#      | User Role             | Action                   | View |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to a new Case       | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to a new Case       | Watch List Manager |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to an existing Case | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to an existing Case | Watch List Manager |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to the current Case | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to the current Case | Watch List Manager |
#
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to a new Case       | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to a new Case       | Watch List Manager |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to an existing Case | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to an existing Case | Watch List Manager |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to the current Case | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to the current Case | Watch List Manager |
#
#      | WLM Real-Time L1 Investigator 4-eyes Required | Link to a new Case       | Generic            |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Link to a new Case       | Watch List Manager |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Link to an existing Case | Generic            |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Link to an existing Case | Watch List Manager |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Link to the current Case | Generic            |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Link to the current Case | Watch List Manager |
    @EBE000320-1036
    Examples:
      | User Role                  | Action                   | View |
      | AML Read-Only Role         | Link to a new Case       |      |
      | AML Read-Only Role         | Link to an existing Case |      |
      | AML Read-Only Role         | Link to the current Case |      |

      | AML Quality Assurance Role | Link to a new Case       |      |
      | AML Quality Assurance Role | Link to an existing Case |      |
      | AML Quality Assurance Role | Link to the current Case |      |
    @EBE000320-1036
    @EBE000320-1918
    Examples:
      | User Role | Action             | View |
#      | AML Supervisor Role | Link to a new Case |      |
      | Group CRO | Link to a new Case |      |
    @EBE000320-1036
    @EBE000320-1919
    Examples:
      | User Role | Action                   | View |
#      | AML Supervisor Role | Link to an existing Case |      |
      | Group CRO | Link to an existing Case |      |
    @EBE000320-1036
    @EBE000320-1920
    Examples:
      | User Role | Action                   | View |
#      | AML Supervisor Role | Link to the current Case |      |
      | Group CRO | Link to the current Case |      |
    @EBE000320-2288
    Examples:
      | User Role     | Action                   | View               |
      | CPL Requestor Role | Link to a new Case       | Watch List Manager |
      | CPL Requestor Role | Link to an existing Case | Watch List Manager |
      | CPL Requestor Role | Link to the current Case | Watch List Manager |
    @EBE000320-3227
    Examples:
      | User Role                     | Action     | View                         |
      | L1 Investigator Role          | Send Email | Generic                      |
      | L1 Investigator Role          | Send Email | Watch List Manager           |
      | L1 Trainee Role               | Send Email | Generic                      |
      | L1 Trainee Role               | Send Email | Watch List Manager           |
      | L1 Supervisor Role            | Send Email | Generic                      |
      | L1 Supervisor Role            | Send Email | Watch List Manager           |
      | L2 Investigator Role          | Send Email | Generic                      |
      | L2 Investigator Role          | Send Email | Watch List Manager           |
      | L2 Trainee Role               | Send Email | Generic                      |
      | L2 Trainee Role               | Send Email | Watch List Manager           |
      | L2 Supervisor Role            | Send Email | Generic                      |
      | L2 Supervisor Role            | Send Email | Watch List Manager           |
      | L3 Sanction Investigator Role | Send Email | Generic                      |
      | L3 Sanction Investigator Role | Send Email | Watch List Manager           |
      | L3 Sanction Investigator Role | Send Email | Watch List Manager Sanctions |
      | L3 Sanction Trainee Role      | Send Email | Generic                      |
      | L3 Sanction Trainee Role      | Send Email | Watch List Manager           |
      | L3 Sanction Trainee Role      | Send Email | Watch List Manager Sanctions |
      | L3 Fraud Investigator Role    | Send Email | Generic                      |
      | L3 Fraud Investigator Role    | Send Email | Watch List Manager           |
      | L3 Fraud Investigator Role    | Send Email | Watch List Manager Fraud     |
      | L3 Fraud Trainee Role         | Send Email | Generic                      |
      | L3 Fraud Trainee Role         | Send Email | Watch List Manager           |
      | L3 Fraud Trainee Role         | Send Email | Watch List Manager Fraud     |
      | L3 Supervisor Role            | Send Email | Generic                      |
      | L3 Supervisor Role            | Send Email | Watch List Manager           |
    @EBE000320-3260
    Examples:
      | User Role                     | Action             | View                         |
      | L1 Investigator Role          | Link to a new Case | Generic                      |
      | L1 Investigator Role          | Link to a new Case | Watch List Manager           |
      | L1 Trainee Role               | Link to a new Case | Generic                      |
      | L1 Trainee Role               | Link to a new Case | Watch List Manager           |
      | L1 Supervisor Role            | Link to a new Case | Generic                      |
      | L1 Supervisor Role            | Link to a new Case | Watch List Manager           |
      | L2 Investigator Role          | Link to a new Case | Generic                      |
      | L2 Investigator Role          | Link to a new Case | Watch List Manager           |
      | L2 Trainee Role               | Link to a new Case | Generic                      |
      | L2 Trainee Role               | Link to a new Case | Watch List Manager           |
      | L2 Supervisor Role            | Link to a new Case | Generic                      |
      | L2 Supervisor Role            | Link to a new Case | Watch List Manager           |
      | L3 Sanction Investigator Role | Link to a new Case | Generic                      |
      | L3 Sanction Investigator Role | Link to a new Case | Watch List Manager           |
      | L3 Sanction Investigator Role | Link to a new Case | Watch List Manager Sanctions |
      | L3 Sanction Trainee Role      | Link to a new Case | Generic                      |
      | L3 Sanction Trainee Role      | Link to a new Case | Watch List Manager           |
      | L3 Sanction Trainee Role      | Link to a new Case | Watch List Manager Sanctions |
      | L3 Fraud Investigator Role    | Link to a new Case | Generic                      |
      | L3 Fraud Investigator Role    | Link to a new Case | Watch List Manager           |
      | L3 Fraud Investigator Role    | Link to a new Case | Watch List Manager Fraud     |
      | L3 Fraud Trainee Role         | Link to a new Case | Generic                      |
      | L3 Fraud Trainee Role         | Link to a new Case | Watch List Manager           |
      | L3 Fraud Trainee Role         | Link to a new Case | Watch List Manager Fraud     |
      | L3 Supervisor Role            | Link to a new Case | Generic                      |
      | L3 Supervisor Role            | Link to a new Case | Watch List Manager           |
    @P3
    @EBE000320-3409
    Examples:
      | User Role                              | Action             | View |
      | AML Supervisor Nordea Bank CN group    | Link to a new Case |      |
      | AML Supervisor Nordea Bank DE group    | Link to a new Case |      |
      | AML Supervisor Nordea Bank DK group    | Link to a new Case |      |
      | AML Supervisor Nordea Bank FCIIA group | Link to a new Case |      |
      | AML Supervisor Nordea Bank FI group    | Link to a new Case |      |
      | AML Supervisor Nordea Bank GB group    | Link to a new Case |      |
      | AML Supervisor Nordea Bank LU group    | Link to a new Case |      |
      | AML Supervisor Nordea Bank NO group    | Link to a new Case |      |
      | AML Supervisor Nordea Bank PL group    | Link to a new Case |      |
      | AML Supervisor Nordea Bank SE group    | Link to a new Case |      |
      | AML Supervisor Nordea Bank SG group    | Link to a new Case |      |
      | MLRO group                             | Link to a new Case |      |

  @ignore
    @22-2
    @P2
    @AML
    @Workflows
    @Screens
    @Visibility
    @Negative
    @ActionAssignToMe
    @AllAlertsScreenGeneric
  Scenario Outline: 22-2 Verify that logged user with <User Role> role can't see 'Assign to me' on All Alerts screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Active/Inactive        | Active          |
      | Status                 | <Status>        |
    Then I assert that I cannot use 'Assign to me' on any alert on All Alerts screen
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    Examples:
      | User Role                  | Status    | View | Type/Sub-Type |
      | AML Read-Only Role         | New       |      | AML           |
      | AML Read-Only Role         | Triage    |      | AML           |
      | AML Read-Only Role         | Escalated |      | AML           |

      | AML Quality Assurance Role | New       |      | AML           |
      | AML Quality Assurance Role | Triage    |      | AML           |
      | AML Quality Assurance Role | Escalated |      | AML           |
    @EBE000320-1036
    @EBE000320-1923
    Examples:
      | User Role           | Status    | View | Type/Sub-Type |
      | AML Supervisor Role | New       |      | AML           |
      | AML Supervisor Role | Triage    |      | AML           |
      | AML Supervisor Role | Escalated |      | AML           |
    @EBE000320-1036
    @EBE000320-1922
    Examples:
      | User Role | Status    | View | Type/Sub-Type |
      | Group CRO | New       |      | AML           |
      | Group CRO | Triage    |      | AML           |
      | Group CRO | Escalated |      | AML           |
    @EBE000320-2288
    Examples:
      | User Role          | Status     | View               | Type/Sub-Type |
      | CPL Requestor Role | L1 New     | Watch List Manager | WLM           |
      | CPL Requestor Role | L2 Pending | Watch List Manager | WLM           |
      | CPL Requestor Role | L3 Pending | Watch List Manager | WLM           |

  @ignore
    @22-4
    @P2
    @WLM
    @Screens
    @TssLevel1
    @Visibility
    @Positive
    @New
    @ReviewRequested
    @AllAlertsScreenGeneric
    @AllAlertsScreenWLM
    @EBE000320-625
  Scenario Outline: 22-4 Verify that logged <User Role> can see TSS alerts in status <Status> on <View> view
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
    Then I assert that I see alert in status "<Status>" on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                                     | Status           | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Generic            |
      | WLM Real-Time L1 Supervisor                   | New              | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Generic            |
      | WLM Real-Time L1 Supervisor                   | Review Requested | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Watch List Manager |
      | WLM Real-Time L1 Supervisor                   | New              | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Watch List Manager |
      | WLM Real-Time L1 Supervisor                   | Review Requested | Watch List Manager |

  @ignore
    @22-7
    @P2
    @WLM
    @AML
    @Screens
    @Workflows
    @TssLevel1
    @WorkflowLevel1
    @Positive
    @MassActionAssign
    @NonChangingStatus
    @ChangingStatus
    @AllAlertsScreenGeneric
    @AllAlertsScreenWLM
  Scenario Outline: 22-7 Verify that logged user with <User Role> role can perform Assign mass action on alerts in status <Status Before> on <View> view
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Alert Source           | <Source>        |
    Then I assert that I see "Assign" link in Matching Alerts section
    When I select "1" unlocked alerts without "admin" value in Assigned to column on All Alerts screen
    And I note down selected Alerts IDs on All Alerts screen
    And I click on "Assign" mass action button on All Alerts screen
    And I search for "admin lastname" Name in Find User section on EIM Search User screen
    And I select "admin lastname" from search results list in Matching Users section on EIM Search User screen
    And I populate mandatory fields on Action Comment Section and click Save button
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Active/Inactive        | Active          |
      | Status                 | <Status After>  |
      | Alert Source           | <Source>        |
    Then I assert that previously assigned alerts are assigned to "admin lastname" in Assigned to column and they are in status "<Status After>" on All Alerts screen
    And I am on Main Menu
    And I log out

#  @EBE000320-623
#    Examples:
#      | User Role        | Status Before | View | Status After | Type/Sub-Type | Source |
#      | WLM Real-Time L1 Supervisor | New              | Generic            | New     |Filtering Transactions|Real Time|
#      | WLM Real-Time L1 Supervisor | Review Requested | Generic            | New     |Filtering Transactions|Real Time|
#      | WLM Real-Time L1 Supervisor | New              | Watch List Manager | New     |Filtering Transactions|Real Time|
#      | WLM Real-Time L1 Supervisor | Review Requested | Watch List Manager | New     |Filtering Transactions|Real Time|
    @EBE000320-1036
    @EBE000320-1217
    Examples:
      | User Role        | Status Before | View | Status After | Type/Sub-Type | Source |
      | AML Investigator | New           |      | Triage       | AML           | SM     |
      | AML Investigator | Triage        |      | Triage       | AML           | SM     |
      | AML Investigator | Escalated     |      | Escalated    | AML           | SM     |
    @EBE000320-1036
    @EBE000320-1922
    Examples:
      | User Role | Status Before | View | Status After | Type/Sub-Type | Source |
      | Group CRO | New           |      | Triage       | AML           |        |
      | Group CRO | Triage        |      | Triage       | AML           |        |
      | Group CRO | Escalated     |      | Escalated    | AML           |        |
    @EBE000320-1630
    Examples:
      | User Role          | Status Before | View               | Status After | Type/Sub-Type          | Source |
      | L1 Supervisor Role | L1 New        | Watch List Manager | L1 New       | Filtering Transactions |        |
      | L2 Supervisor Role | L1 New        | Watch List Manager | L1 New       | Filtering Transactions |        |
      | L3 Supervisor Role | L1 New        | Watch List Manager | L1 New       | Filtering Transactions |        |
    @EBE000320-1652
    Examples:
      | User Role                                        | Status Before | View               | Status After | Type/Sub-Type          | Source |
      | L1 TSS Supervisor DK group                       | L1 New        | Watch List Manager | L1 New       | Filtering Transactions |        |
      | L2 TSS Supervisor DK group                       | L1 New        | Watch List Manager | L1 New       | Filtering Transactions |        |
      | L3 TSS Supervisor DK group                       | L1 New        | Watch List Manager | L1 New       | Filtering Transactions |        |
      | L3 TSS International Units Investigator GB group | L1 New        | Watch List Manager | L1 New       | Filtering Transactions |        |
      | L3 TSS International Units Investigator CN group | L1 New        | Watch List Manager | L1 New       | Filtering Transactions |        |

  @ignore
    @22-8
    @P2
    @WLM
    @AML
    @Screens
    @TssLevel1
    @Workflows
    @WorkflowLevel1
    @Visibility
    @Negative
    @MassActionRelease
    @MassActionEscalate
    @MassActionRequestBlock
    @MassActionRequestTransactionInformation
    @MassActionBlock
    @MassActionAssign
    @AllAlertsScreenGeneric
    @AllAlertsScreenWLM
  Scenario Outline: 22-8 Verify that logged user with <User Role> role cannot perform <Action> mass action on alerts on <View> view
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I assert that I don't see "<Actions>" link in Matching Alerts section
    And I am on Main Menu
    And I log out

    @EBE000320-622
    Examples:
      | User Role                                     | Actions     | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions | Watch List Manager |
    @EBE000320-1036
    Examples:
      | User Role                  | Actions | View |
      | AML Read-Only Role         | Assign  |      |
      | AML Quality Assurance Role | Assign  |      |
    @EBE000320-1630
    Examples:
      | User Role            | Actions | View |
      | L1 Investigator Role | Assign  |      |
      | L2 Investigator Role | Assign  |      |
      | L1 Trainee Role      | Assign  |      |
      | L2 Trainee Role      | Assign  |      |
    @EBE000320-1652
    Examples:
      | User Role                             | Actions | View |
      | L1 TSS Investigator DK group          | Assign  |      |
      | L2 TSS Investigator DK group          | Assign  |      |
      | L1 TSS Trainee DK group               | Assign  |      |
      | L2 TSS Trainee DK group               | Assign  |      |
      | L3 TSS Sanction Investigator DK group | Assign  |      |
      | L3 TSS Fraud Investigator DK group    | Assing  |      |
    @EBE000320-2288
    Examples:
      | User Role          | Actions     | View               |
      | CPL Requestor Role | Assign      | Watch List Manager |
      | CPL Requestor Role | Key Actions | Watch List Manager |

  @ignore
    @22-9
    @P2
    @AML
    @Workflows
    @AllAlertsScreenGeneric
    @ChangingStatus
    @MassActionLinkToANewCase
    @Screens
    @Positive
    @ActionOnSave
  Scenario Outline: 22-9 Verify that logged user with <User Role> role can use mass action 'Link to a new Case' on AML SA alerts in status <Status Before>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Type/Sub-Type          | AML             |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
      | Alert Source           | SM              |
    And I select "1" unlocked alerts on All Alerts screen
    And I note down selected Alerts IDs on All Alerts screen
    And I click on "Link to a new Case" mass action button on All Alerts screen
    And I add comment in Action Comment Section without changing Action on Save and click Save button
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | <Case Name>               |
      | Description       | <Case Name>               |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    Then I assert that the title of the page contains: "<Case Name>"
    And I assert that previously linked alerts are in status "<Status After>" in current alerts section on Case Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-1219
    @EBE000320-1036
    Examples:
      | User Role        | Status Before | Status After | Case Name            |
      | AML Investigator | New           | Linked       | newCaseLinkNew       |
      | AML Investigator | Triage        | Linked       | newCaseLinkTriage    |
      | AML Investigator | Escalated     | Linked       | newCaseLinkEscalated |

    @EBE000320-1036
    Examples:
      | User Role           | Status Before | Status After | Case Name            |
      | AML Supervisor Role | New           | Linked       | newCaseLinkNew       |
      | AML Supervisor Role | Triage        | Linked       | newCaseLinkTriage    |
      | AML Supervisor Role | Escalated     | Linked       | newCaseLinkEscalated |

  @ignore
    @22-10
    @P2
    @AML
    @Workflows
    @AllAlertsScreenGeneric
    @MassActionLinkToTheCurrentCase
    @Screens
    @Positive
    @ChangingStatus
    @ActionOnSave
  Scenario Outline: 22-10 Verify that logged user with <User Role> role can use mass action 'Link to the current Case' on AML SA alerts in status <Status Before>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | <Case Name>               |
      | Description       | <Case Name>               |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    And  I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
      | Type/Sub-Type          | AML             |
      | Alert Source           | SM              |
    And I select "1" unlocked alerts on All Alerts screen
    And I note down selected Alerts IDs on All Alerts screen
    And I click on "Link to the current Case" mass action button on All Alerts screen
    And I add comment in Action Comment Section without changing Action on Save and click Save button
    Then I assert that the title of the page contains: "<Case Name>"
    And I assert that previously linked alerts are in status "<Status After>" in current alerts section on Case Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-1219
    @EBE000320-1036
    Examples:
      | User Role        | Status Before | Status After | Case Name                |
      | AML Investigator | New           | Linked       | CurrentCaseLinkNew       |
      | AML Investigator | Triage        | Linked       | CurrentCaseLinkTriage    |
      | AML Investigator | Escalated     | Linked       | CurrentCaseLinkEscalated |

    @EBE000320-1036
    Examples:
      | User Role           | Status Before | Status After | Case Name                |
      | AML Supervisor Role | New           | Linked       | CurrentCaseLinkNew       |
      | AML Supervisor Role | Triage        | Linked       | CurrentCaseLinkTriage    |
      | AML Supervisor Role | Escalated     | Linked       | CurrentCaseLinkEscalated |

  @ignore
    @22-11
    @P2
    @AML
    @Workflows
    @AllAlertsScreenGeneric
    @MassActionLinkToAnExistingCase
    @Screens
    @Positive
    @ChangingStatus
    @ActionOnSave
  Scenario Outline: 22-11 Verify that logged user with <User Role> role can use mass action 'Link to an existing Case' on AML SA alerts in status <Status Before>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Type/Sub-Type          | AML             |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
      | Alert Source           | SM              |
    And I select "1" unlocked alerts on All Alerts screen
    And I note down selected Alerts IDs on All Alerts screen
    And I click on "Link to an existing Case" mass action button on All Alerts screen
    And I search for cases with following data on Eim Search Cases screen:
      | field           | value |
      | Case Identifier | c%    |
    And I select first case on Eim Search Cases screen
    And I add comment in Action Comment Section without changing Action on Save and click Save button
    Then I assert that the title of the page contains: "Case"
    And I assert that previously linked alerts are in status "<Status After>" in current alerts section on Case Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-1219
    @EBE000320-1036
    Examples:
      | User Role        | Status Before | Status After |
      | AML Investigator | New           | Linked       |
      | AML Investigator | Triage        | Linked       |
      | AML Investigator | Escalated     | Linked       |

    @EBE000320-1036
    Examples:
      | User Role           | Status Before | Status After |
      | AML Supervisor Role | New           | Linked       |
      | AML Supervisor Role | Triage        | Linked       |
      | AML Supervisor Role | Escalated     | Linked       |

  @ignore
    @22-16
    @P2
    @WLM
    @Screens
    @TssLevel1
    @WorkflowLevel1
    @Visibility
    @Negative
    @AllAlertsScreenToolbar
    @MyCasesButton
    @CreateNewCaseButton
    @EBE000320-625
  Scenario Outline: 22-16 Verify that logged user with <User Role> role can't see <Button> button in EIM: Search Alerts screen toolbar
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I don't see "<Button>" button in Toolbar section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                                     | Button          |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | My Cases        |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | My Cases        |
      | WLM Real-Time L1 Investigator 4-eyes Required | My Cases        |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Create New Case |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Create New Case |
      | WLM Real-Time L1 Investigator 4-eyes Required | Create New Case |

  @ignore
    @22-17
    @P2
    @WLM
    @Workflows
    @Screens
    @TssLevel1
    @WorkflowLevel1
    @Negative
    @MassActionAddNote
    @NonChangingStatus
    @AllAlertsScreenGeneric
    @AllAlertsScreenWLM
  Scenario Outline: 22-17 Verify that logged user with <User Role> role cannot perform <Actions> mass action on alerts on <View> view
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I assert that I don't see "<Actions>" button in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    @EBE000320-623
    @EBE000320-625
    Examples:
      | User Role                                     | Actions           | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Attach new Note   | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Attach new Note   | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Attach new Note   | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Attach new Note   | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Attach new Note   | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Attach new Note   | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Send Email        | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Send Email        | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Send Email        | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Send Email        | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Send Email        | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Send Email        | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Send Notification | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Send Notification | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Send Notification | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Send Notification | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Send Notification | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Send Notification | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Create new Task   | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Create new Task   | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Create new Task   | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Create new Task   | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Create new Task   | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Create new Task   | Watch List Manager |

  @ignore
    @22-18
    @P2
    @WLM
    @AML
    @Workflows
    @TssLevel1
    @WorkflowLevel1
    @Positive
    @ActionAssignToMe
    @NonChangingStatus
    @ChangingStatus
    @AllAlertsScreenGeneric
    @AllAlertsScreenWLM
  Scenario Outline: 22-18 Verify that logged user with <User Role> role can perform Assign to me action on alerts on <View> view
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
      | Alert Source           | <Source>        |
    And I select Assign to me option for an unlocked alert on All Alerts screen
    Then I assert that I see that "<User Name>" is displayed in Assigned To field on Alert Details screen
    And I assert that I see alert in status "<Status After>" on Alert Details screen
    And I am on Main Menu
    And I log out

#  @EBE000320-623
#    Examples:
#      | User Role        | User Name                 | View | Type/Sub-Type | Status Before | Source | Status After |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | A L1_ON                              | Generic            | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | A L1_OFF                             | Generic            | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator 4-eyes Required | A wlm_l1_investigator_4eyes_required | Generic            | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | A L1_ON                              | Watch List Manager | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | A L1_OFF                             | Watch List Manager | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator 4-eyes Required | A wlm_l1_investigator_4eyes_required | Watch List Manager | Filtering Transactions | New    | Real Time |
    @EBE000320-1217
    @EBE000320-1036
    Examples:
      | User Role        | User Name                 | View | Type/Sub-Type | Status Before | Source | Status After |
      | AML Investigator | aml_investigator lastname |      | AML           | New           | SM     | Triage       |
      | AML Investigator | aml_investigator lastname |      | AML           | Escalated     | SM     | Escalated    |

    @EBE000320-1036
    Examples:
      | User Role           | User Name                      | View | Type/Sub-Type | Status Before | Source | Status After |
      | AML Supervisor Role | aml_investigator_role lastname |      | AML           | New           | SM     | Triage       |
      | AML Supervisor Role | aml_investigator_role lastname |      | AML           | Escalated     | SM     | Escalated    |

  @ignore
    @22-19
    @BasePlat
    @Screens
    @OrganizationUnit
    @Positive
    @Functional
    @P3
    @EBE000320-1520
    @EBE000320-3899
  Scenario Outline: 22-19 Verify that all required Organization Units are available in the Organization Unit dropdown on the All Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I assert that the following values are present in the Organization Unit dropdown on the All Alerts screen:
      | Nordea Bank Denmark                |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank FCIIA                  |
      | Nordea Bank FCIIA - Employee       |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - Employee     |
      | Nordea Bank Frankfurt              |
      | Nordea Bank Frankfurt - Employee   |
      | Nordea Bank Frankfurt - Wholesale  |
      | Nordea Bank London                 |
      | Nordea Bank London - Employee      |
      | Nordea Bank London - Wholesale     |
      | Nordea Bank Luxembourg             |
      | Nordea Bank Luxembourg - Employee  |
      | Nordea Bank Luxembourg - Wholesale |
      | Nordea Bank Norway                 |
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - Employee      |
      | Nordea Group                       |
      | Shared                             |
    And I am on Main Menu
    And I log out

    Examples:
      | View               |
      | Generic            |
      | Watch List Manager |

  @ignore
    @22-20
    @BasePlat
    @Screens
    @Visibility
    @OrganizationUnit
    @Positive
    @Functional
    @NetReveal
    @P3
    @EBE000320-1520
  Scenario Outline: 22-20 Verify that filtering by given Organization Unit works correctly in the Matching Alerts section on the All Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
    Then I filter the search results by given Organization Unit and I see corresponding alerts on the All Alerts screen:
      | Nordea Bank Denmark                |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank FCIIA                  |
      | Nordea Bank FCIIA - Employee       |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - Employee     |
      | Nordea Bank Frankfurt              |
      | Nordea Bank Frankfurt - Employee   |
      | Nordea Bank Frankfurt - Wholesale  |
      | Nordea Bank London                 |
      | Nordea Bank London - Employee      |
      | Nordea Bank London - Wholesale     |
      | Nordea Bank Luxembourg             |
      | Nordea Bank Luxembourg - Employee  |
      | Nordea Bank Luxembourg - Wholesale |
      | Nordea Bank Norway                 |
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - Employee      |
      | Nordea Group                       |
      | Shared                             |
    And I am on Main Menu
    And I log out

    Examples:
      | View               |
      | Generic            |
      | Watch List Manager |

  @ignore
    @22-21
    @BasePlat
    @Screens
    @Visibility
    @Positive
    @Functional
    @NetReveal
    @P2
  Scenario Outline: 22-21 Verify that <User> can see only <Options> in Type/Subtype dropdown on All Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that "<Options>" options are available on Type/Sub-Type dropdown on All Alerts screen
    And I am on Main Menu
    And I log out

    @EBE000320-1630
    Examples:
      | User                          | Options                |
      | L1 Investigator Role          | Filtering Transactions |
      | L1 Supervisor Role            | Filtering Transactions |
      | L1 Trainee Role               | Filtering Transactions |
      | L2 Investigator Role          | Filtering Transactions |
      | L2 Supervisor Role            | Filtering Transactions |
      | L2 Trainee Role               | Filtering Transactions |
      | L3 Fraud Investigator Role    | Filtering Transactions |
      | L3 Supervisor Role            | Filtering Transactions |
      | L3 Sanction Investigator Role | Filtering Transactions |
      | L3 Fraud Trainee Role         | Filtering Transactions |
      | L3 Sanction Trainee Role      | Filtering Transactions |

    @EBE000320-1652
    Examples:
      | User                                  | Options                |
      | L1 TSS Investigator DK group          | Filtering Transactions |
      | L1 TSS Supervisor DK group            | Filtering Transactions |
      | L1 TSS Trainee DK group               | Filtering Transactions |
      | L2 TSS Investigator DK group          | Filtering Transactions |
      | L2 TSS Supervisor DK group            | Filtering Transactions |
      | L2 TSS Trainee DK group               | Filtering Transactions |
      | L3 TSS Fraud Investigator DK group    | Filtering Transactions |
      | L3 TSS Supervisor DK group            | Filtering Transactions |
      | L3 TSS Sanction Investigator DK group | Filtering Transactions |
      | L3 TSS Fraud Trainee DK group         | Filtering Transactions |
      | L3 TSS Sanction Trainee DK group      | Filtering Transactions |

    @EBE000320-3897
    Examples:
      | User       | Options                                                     |
      | MLRO group | AML, AML - Correspondent Banking, AML - Suspicious Activity |

  @ignore
    @22-22
    @Screens
    @Visibility
    @Positive
    @Functional
    @NetReveal
    @P2
  Scenario Outline: 22-22 Verify that <User> can open alert from All Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I do not see any error or warning message

    @EBE000320-1630
    Examples:
      | User                          |
      | L1 Investigator Role          |
      | L1 Trainee Role               |
      | L2 Investigator Role          |
      | L2 Trainee Role               |
      | L3 Sanction Investigator Role |
      | L3 Fraud Investigator Role    |
      | L3 Sanction Trainee Role      |
      | L3 Fraud Trainee Role         |

    @EBE000320-1652
    Examples:
      | User                                             |
      | L1 TSS Investigator DK group                     |
      | L1 TSS Trainee DK group                          |
      | L2 TSS Investigator DK group                     |
      | L2 TSS Trainee DK group                          |
      | L3 TSS Sanction Investigator DK group            |
      | L3 TSS Fraud Investigator DK group               |
      | L3 TSS Sanction Trainee DK group                 |
      | L3 TSS Fraud Trainee DK group                    |
      | L3 TSS International Units Investigator GB group |
      | L3 TSS International Units Investigator CN group |

  @ignore
    @22-25
    @WLM
    @Screens
    @Visibility
    @SanctionsView
    @FraudView
    @Negative
    @Functional
    @NetReveal
    @P2
  Scenario Outline: 22-25 Verify that All Alerts <View> view displays active <Status> alerts with a match against <Check> checks
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Data Source            | SWIFT_MX   |
      | Type/Sub-Type          | WLM        |
      | Active/Inactive        | Active     |
      | Status                 | <Status>   |
    Then I assert that there is at least one alert with "<Check>" Detection Check displayed in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    @EBE000320-1628
    Examples:
      | User Role                          | Status                  | Check     | View                         |
      | L3 TSS Sanction Investigator group | L3 Awaiting Advice      | Sanctions | Watch List Manager Sanctions |
      | L3 TSS Sanction Investigator group | L3 Advice Received      | Sanctions | Watch List Manager Sanctions |
      | L3 TSS Sanction Investigator group | L3 Awaiting Information | Sanctions | Watch List Manager Sanctions |
      | L3 TSS Sanction Investigator group | L3 Information Received | Sanctions | Watch List Manager Sanctions |
      | L3 TSS Sanction Investigator group | L3 Pending              | Sanctions | Watch List Manager Sanctions |
      | L3 TSS Sanction Investigator group | L3 Review Requested     | Sanctions | Watch List Manager Sanctions |

      | L3 TSS Fraud Investigator group    | L3 Awaiting Advice      | Fraud     | Watch List Manager Fraud     |
      | L3 TSS Fraud Investigator group    | L3 Advice Received      | Fraud     | Watch List Manager Fraud     |
      | L3 TSS Fraud Investigator group    | L3 Awaiting Information | Fraud     | Watch List Manager Fraud     |
      | L3 TSS Fraud Investigator group    | L3 Information Received | Fraud     | Watch List Manager Fraud     |
      | L3 TSS Fraud Investigator group    | L3 Pending              | Fraud     | Watch List Manager Fraud     |
      | L3 TSS Fraud Investigator group    | L3 Review Requested     | Fraud     | Watch List Manager Fraud     |

      | L3 TSS Sanction Investigator group | L3 Awaiting Advice      | Sanctions | Watch List Manager           |
      | L3 TSS Sanction Investigator group | L3 Advice Received      | Sanctions | Watch List Manager           |
      | L3 TSS Sanction Investigator group | L3 Awaiting Information | Sanctions | Watch List Manager           |
      | L3 TSS Sanction Investigator group | L3 Information Received | Sanctions | Watch List Manager           |
      | L3 TSS Sanction Investigator group | L3 Pending              | Sanctions | Watch List Manager           |
      | L3 TSS Sanction Investigator group | L3 Review Requested     | Sanctions | Watch List Manager           |

      | L3 TSS Fraud Investigator group    | L3 Awaiting Advice      | Fraud     | Watch List Manager           |
      | L3 TSS Fraud Investigator group    | L3 Advice Received      | Fraud     | Watch List Manager           |
      | L3 TSS Fraud Investigator group    | L3 Awaiting Information | Fraud     | Watch List Manager           |
      | L3 TSS Fraud Investigator group    | L3 Information Received | Fraud     | Watch List Manager           |
      | L3 TSS Fraud Investigator group    | L3 Pending              | Fraud     | Watch List Manager           |
      | L3 TSS Fraud Investigator group    | L3 Review Requested     | Fraud     | Watch List Manager           |

  @ignore
    @22-26
    @WLM
    @Screens
    @Visibility
    @SanctionsView
    @FraudView
    @Negative
    @Functional
    @Regression
    @NetReveal
    @P2
  Scenario Outline: 22-26 Verify that All Alerts <View> view does not display inactive alerts
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Inactive   |
    Then I assert that I can't see any alerts in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    @EBE000320-1628
    @EBE000320-3015Regression
    Examples:
      | User Role                          | View                         |
      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions |
      | L3 TSS Fraud Investigator group    | Watch List Manager Fraud     |

  @ignore
    @22-27
    @WLM
    @Screens
    @Visibility
    @SanctionsView
    @FraudView
    @Positive
    @Regression
    @Functional
    @NetReveal
    @P2
  Scenario Outline: 22-27 Verify that All Alerts Watch List Manager View displays <Active/Inactive> alerts in status <Status>
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    Then I assert that currently displayed view equals "Watch List Manager" on All Alerts screen
    When I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2018        |
      | Data Source            | SWIFT_MX          |
      | Type/Sub-Type          | WLM               |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
    Then I assert that I see at least one alert in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    @EBE000320-1628
    Examples:
      | Active/Inactive | Status                  |
      | Active          | L1 New                  |
      | Active          | L1 Review Requested     |
      | Active          | L2 Awaiting Information |
      | Active          | L2 Information Received |
      | Active          | L2 Pending              |
      | Active          | L2 Review Requested     |
      | Active          | L3 Awaiting Advice      |
      | Active          | L3 Advice Received      |
      | Active          | L3 Awaiting Information |
      | Active          | L3 Information Received |
      | Active          | L3 Pending              |
      | Active          | L3 Review Requested     |

      | Inactive        | L1 Released             |
      | Inactive        | L2 Released             |
      | Inactive        | L3 Released             |
      | Inactive        | L3 Frozen               |
      | Inactive        | L3 Seized               |

  @ignore
  @22-28
  @WLM
  @Screens
  @Positive
  @Functional
  @NetReveal
  @WLM
  @P2
  @EBE000320-1277
  Scenario: Verify that SWIFT_MX data source and related checks are available on All Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field       | value    |
      | Data Source | SWIFT_MX |
    Then I assert that I can see following values in detection checks dropdown on All Alerts screen:
      | Charges Information Party BIC against Global Sanctions Entity BIC6                |
      | Charges Information Party BIC against Local Sanctions Entity BIC6                 |
      | Charges Information Party BIC against Location ISO                                |
      | Creditor Account against Global Fraud BBAN                                        |
      | Creditor Account against Global Fraud IBAN                                        |
      | Creditor Account against Global Sanctions Entity BBAN                             |
      | Creditor Account against Global Sanctions Entity IBAN                             |
      | Creditor Account against Global Sanctions Individual BBAN                         |
      | Creditor Account against Global Sanctions Individual IBAN                         |
      | Creditor Account against Local Fraud BBAN                                         |
      | Creditor Account against Local Fraud IBAN                                         |
      | Creditor Account against Local Sanctions Entity BBAN                              |
      | Creditor Account against Local Sanctions Entity IBAN                              |
      | Creditor Account against Local Sanctions Individual BBAN                          |
      | Creditor Account against Local Sanctions Individual IBAN                          |
      | Creditor Address Line against Global Sanctions Entity Name                        |
      | Creditor Address Line against Global Sanctions Individual Name                    |
      | Creditor Address Line against Local Sanctions Entity Name                         |
      | Creditor Address Line against Local Sanctions Individual Name                     |
      | Creditor Address Line against Location Name                                       |
      | Creditor Agent BIC against Global Sanctions Entity BIC6                           |
      | Creditor Agent BIC against Local Sanctions Entity BIC6                            |
      | Creditor Agent BIC against Location ISO                                           |
      | Creditor BICORBEI against Global Sanctions Entity BIC6                            |
      | Creditor BICORBEI against Local Sanctions Entity BIC6                             |
      | Creditor BICORBEI against Location ISO                                            |
      | Creditor Contact Details Name against Global Sanctions Entity Name                |
      | Creditor Contact Details Name against Global Sanctions Individual Name            |
      | Creditor Contact Details Name against Local Sanctions Entity Name                 |
      | Creditor Contact Details Name against Local Sanctions Individual Name             |
      | Creditor Contact Details Name against Location Name                               |
      | Creditor Country against Location ISO                                             |
      | Creditor Country of Residence against Location ISO                                |
      | Creditor Name against Global Sanctions Entity Name                                |
      | Creditor Name against Global Sanctions Individual Name                            |
      | Creditor Name against Local Sanctions Entity Name                                 |
      | Creditor Name against Local Sanctions Individual Name                             |
      | Creditor Name against Location Name                                               |
      | Creditor Organization Issuer against Global Sanctions Entity Name                 |
      | Creditor Organization Issuer against Local Sanctions Entity Name                  |
      | Creditor Organization Issuer against Location ISO                                 |
      | Creditor Organization Issuer against Location Name                                |
      | Creditor Private Issuer against Global Sanctions Entity Name                      |
      | Creditor Private Issuer against Local Sanctions Entity Name                       |
      | Creditor Private Issuer against Location ISO                                      |
      | Creditor Private Issuer against Location Name                                     |
      | Creditor Scheme Address Line against Global Sanctions Entity Name                 |
      | Creditor Scheme Address Line against Global Sanctions Individual Name             |
      | Creditor Scheme Address Line against Local Sanctions Entity Name                  |
      | Creditor Scheme Address Line against Local Sanctions Individual Name              |
      | Creditor Scheme Address Line against Location Name                                |
      | Creditor Scheme BICORBEI against Global Sanctions Entity BIC6                     |
      | Creditor Scheme BICORBEI against Local Sanctions Entity BIC6                      |
      | Creditor Scheme BICORBEI against Location ISO                                     |
      | Creditor Scheme Country against Location ISO                                      |
      | Creditor Scheme Country of Residence against Location ISO                         |
      | Creditor Scheme Name against Global Sanctions Entity Name                         |
      | Creditor Scheme Name against Global Sanctions Individual Name                     |
      | Creditor Scheme Name against Local Sanctions Entity Name                          |
      | Creditor Scheme Name against Local Sanctions Individual Name                      |
      | Creditor Scheme Name against Location Name                                        |
      | Creditor Scheme Town Name against Location Name                                   |
      | Creditor Town Name against Location Name                                          |
      | Debtor Account against Global Fraud BBAN                                          |
      | Debtor Account against Global Fraud IBAN                                          |
      | Debtor Account against Global Sanctions Entity BBAN                               |
      | Debtor Account against Global Sanctions Entity IBAN                               |
      | Debtor Account against Global Sanctions Individual BBAN                           |
      | Debtor Account against Global Sanctions Individual IBAN                           |
      | Debtor Account against Local Fraud BBAN                                           |
      | Debtor Account against Local Fraud IBAN                                           |
      | Debtor Account against Local Sanctions Entity BBAN                                |
      | Debtor Account against Local Sanctions Entity IBAN                                |
      | Debtor Account against Local Sanctions Individual BBAN                            |
      | Debtor Account against Local Sanctions Individual IBAN                            |
      | Debtor Address Line against Global Sanctions Entity Name                          |
      | Debtor Address Line against Global Sanctions Individual Name                      |
      | Debtor Address Line against Local Sanctions Entity Name                           |
      | Debtor Address Line against Local Sanctions Individual Name                       |
      | Debtor Address Line against Location Name                                         |
      | Debtor Agent BIC against Global Sanctions Entity BIC6                             |
      | Debtor Agent BIC against Local Sanctions Entity BIC6                              |
      | Debtor Agent BIC against Location ISO                                             |
      | Debtor BICORBEI against Global Sanctions Entity BIC6                              |
      | Debtor BICORBEI against Local Sanctions Entity BIC6                               |
      | Debtor BICORBEI against Location ISO                                              |
      | Debtor Contact Details Name against Global Sanctions Entity Name                  |
      | Debtor Contact Details Name against Global Sanctions Individual Name              |
      | Debtor Contact Details Name against Local Sanctions Entity Name                   |
      | Debtor Contact Details Name against Local Sanctions Individual Name               |
      | Debtor Contact Details Name against Location Name                                 |
      | Debtor Country against Location ISO                                               |
      | Debtor Country of Residence against Location ISO                                  |
      | Debtor Name against Global Sanctions Entity Name                                  |
      | Debtor Name against Global Sanctions Individual Name                              |
      | Debtor Name against Local Sanctions Entity Name                                   |
      | Debtor Name against Local Sanctions Individual Name                               |
      | Debtor Name against Location Name                                                 |
      | Debtor Organization Issuer against Global Sanctions Entity Name                   |
      | Debtor Organization Issuer against Local Sanctions Entity Name                    |
      | Debtor Organization Issuer against Location ISO                                   |
      | Debtor Organization Issuer against Location Name                                  |
      | Debtor Private Issuer against Global Sanctions Entity Name                        |
      | Debtor Private Issuer against Local Sanctions Entity Name                         |
      | Debtor Private Issuer against Location ISO                                        |
      | Debtor Private Issuer against Location Name                                       |
      | Debtor Town Name against Location Name                                            |
      | Header Instructed Agent BIC against Global Sanctions Entity BIC6                  |
      | Header Instructed Agent BIC against Local Sanctions Entity BIC6                   |
      | Header Instructed Agent BIC against Location ISO                                  |
      | Header Instructing Agent BIC against Local Sanctions Entity BIC6                  |
      | Header Instructing Agent BIC against Location ISO                                 |
      | Header Settlement Account against Global Fraud BBAN                               |
      | Header Settlement Account against Global Fraud IBAN                               |
      | Header Settlement Account against Global Sanctions Entity BBAN                    |
      | Header Settlement Account against Global Sanctions Entity IBAN                    |
      | Header Settlement Account against Global Sanctions Individual BBAN                |
      | Header Settlement Account against Global Sanctions Individual IBAN                |
      | Header Settlement Account against Local Fraud BBAN                                |
      | Header Settlement Account against Local Fraud IBAN                                |
      | Header Settlement Account against Local Sanctions Entity BBAN                     |
      | Header Settlement Account against Local Sanctions Entity IBAN                     |
      | Header Settlement Account against Local Sanctions Individual BBAN                 |
      | Header Settlement Account against Local Sanctions Individual IBAN                 |
      | Instructed Agent BIC against Global Sanctions Entity BIC6                         |
      | Instructed Agent BIC against Local Sanctions Entity BIC6                          |
      | Instructed Agent BIC against Location ISO                                         |
      | Instructing Agent BIC against Location ISO                                        |
      | Original Creditor Scheme Address Line against Global Sanctions Entity Name        |
      | Original Creditor Scheme Address Line against Global Sanctions Individual Name    |
      | Original Creditor Scheme Address Line against Local Sanctions Entity Name         |
      | Original Creditor Scheme Address Line against Local Sanctions Individual Name     |
      | Original Creditor Scheme Address Line against Location Name                       |
      | Original Creditor Scheme BICORBEI against Global Sanctions Entity BIC6            |
      | Original Creditor Scheme BICORBEI against Local Sanctions Entity BIC6             |
      | Original Creditor Scheme BICORBEI against Location ISO                            |
      | Original Creditor Scheme Country against Location ISO                             |
      | Original Creditor Scheme Country of Residence against Location ISO                |
      | Original Creditor Scheme Name against Global Sanctions Entity Name                |
      | Original Creditor Scheme Name against Global Sanctions Individual Name            |
      | Original Creditor Scheme Name against Local Sanctions Entity Name                 |
      | Original Creditor Scheme Name against Local Sanctions Individual Name             |
      | Original Creditor Scheme Name against Location Name                               |
      | Original Creditor Scheme Town Name against Location Name                          |
      | Original Debtor Account against Global Fraud BBAN                                 |
      | Original Debtor Account against Global Fraud IBAN                                 |
      | Original Debtor Account against Global Sanctions Entity BBAN                      |
      | Original Debtor Account against Global Sanctions Entity IBAN                      |
      | Original Debtor Account against Global Sanctions Individual BBAN                  |
      | Original Debtor Account against Global Sanctions Individual IBAN                  |
      | Original Debtor Account against Local Fraud BBAN                                  |
      | Original Debtor Account against Local Fraud IBAN                                  |
      | Original Debtor Account against Local Sanctions Entity BBAN                       |
      | Original Debtor Account against Local Sanctions Entity IBAN                       |
      | Original Debtor Account against Local Sanctions Individual BBAN                   |
      | Original Debtor Account against Local Sanctions Individual IBAN                   |
      | Original Debtor Agent BIC against Global Sanctions Entity BIC6                    |
      | Original Debtor Agent BIC against Local Sanctions Entity BIC6                     |
      | Original Debtor Agent BIC against Location ISO                                    |
      | Original Settlement Account against Global Fraud BBAN                             |
      | Original Settlement Account against Global Fraud IBAN                             |
      | Original Settlement Account against Global Sanctions Entity BBAN                  |
      | Original Settlement Account against Global Sanctions Entity IBAN                  |
      | Original Settlement Account against Global Sanctions Individual BBAN              |
      | Original Settlement Account against Global Sanctions Individual IBAN              |
      | Original Settlement Account against Local Fraud BBAN                              |
      | Original Settlement Account against Local Fraud IBAN                              |
      | Original Settlement Account against Local Sanctions Entity BBAN                   |
      | Original Settlement Account against Local Sanctions Entity IBAN                   |
      | Original Settlement Account against Local Sanctions Individual BBAN               |
      | Original Settlement Account against Local Sanctions Individual IBAN               |
      | Remittance Additional Information against Global Fraud IBAN                       |
      | Remittance Additional Information against Global Sanctions Aircraft MSN           |
      | Remittance Additional Information against Global Sanctions Aircraft Name          |
      | Remittance Additional Information against Global Sanctions Entity BIC6            |
      | Remittance Additional Information against Global Sanctions Entity IBAN            |
      | Remittance Additional Information against Global Sanctions Entity ISIN            |
      | Remittance Additional Information against Global Sanctions Entity Name            |
      | Remittance Additional Information against Global Sanctions Individual IBAN        |
      | Remittance Additional Information against Global Sanctions Individual Name        |
      | Remittance Additional Information against Global Sanctions Ship IMO               |
      | Remittance Additional Information against Global Sanctions Ship MMSI              |
      | Remittance Additional Information against Global Sanctions Ship Name              |
      | Remittance Additional Information against Local Fraud IBAN                        |
      | Remittance Additional Information against Local Sanctions Aircraft MSN            |
      | Remittance Additional Information against Local Sanctions Aircraft Name           |
      | Remittance Additional Information against Local Sanctions Entity BIC6             |
      | Remittance Additional Information against Local Sanctions Entity IBAN             |
      | Remittance Additional Information against Local Sanctions Entity ISIN             |
      | Remittance Additional Information against Local Sanctions Entity Name             |
      | Remittance Additional Information against Local Sanctions Individual IBAN         |
      | Remittance Additional Information against Local Sanctions Individual Name         |
      | Remittance Additional Information against Local Sanctions Ship IMO                |
      | Remittance Additional Information against Local Sanctions Ship MMSI               |
      | Remittance Additional Information against Local Sanctions Ship Name               |
      | Remittance Additional Information against Location Name                           |
      | Remittance Creditor Reference Issuer against Global Sanctions Entity Name         |
      | Remittance Creditor Reference Issuer against Local Sanctions Entity Name          |
      | Remittance Creditor Reference Issuer against Location ISO                         |
      | Remittance Creditor Reference Issuer against Location Name                        |
      | Remittance Creditor Reference against Global Fraud IBAN                           |
      | Remittance Creditor Reference against Global Sanctions Aircraft MSN               |
      | Remittance Creditor Reference against Global Sanctions Aircraft Name              |
      | Remittance Creditor Reference against Global Sanctions Entity BIC6                |
      | Remittance Creditor Reference against Global Sanctions Entity IBAN                |
      | Remittance Creditor Reference against Global Sanctions Entity ISIN                |
      | Remittance Creditor Reference against Global Sanctions Entity Name                |
      | Remittance Creditor Reference against Global Sanctions Individual IBAN            |
      | Remittance Creditor Reference against Global Sanctions Individual Name            |
      | Remittance Creditor Reference against Global Sanctions Ship IMO                   |
      | Remittance Creditor Reference against Global Sanctions Ship MMSI                  |
      | Remittance Creditor Reference against Global Sanctions Ship Name                  |
      | Remittance Creditor Reference against Local Fraud IBAN                            |
      | Remittance Creditor Reference against Local Sanctions Aircraft MSN                |
      | Remittance Creditor Reference against Local Sanctions Aircraft Name               |
      | Remittance Creditor Reference against Local Sanctions Entity BIC6                 |
      | Remittance Creditor Reference against Local Sanctions Entity IBAN                 |
      | Remittance Creditor Reference against Local Sanctions Entity ISIN                 |
      | Remittance Creditor Reference against Local Sanctions Entity Name                 |
      | Remittance Creditor Reference against Local Sanctions Individual IBAN             |
      | Remittance Creditor Reference against Local Sanctions Individual Name             |
      | Remittance Creditor Reference against Local Sanctions Ship IMO                    |
      | Remittance Creditor Reference against Local Sanctions Ship MMSI                   |
      | Remittance Creditor Reference against Local Sanctions Ship Name                   |
      | Remittance Creditor Reference against Location Name                               |
      | Remittance Information Unstructured against Global Fraud IBAN                     |
      | Remittance Information Unstructured against Global Sanctions Aircraft MSN         |
      | Remittance Information Unstructured against Global Sanctions Aircraft Name        |
      | Remittance Information Unstructured against Global Sanctions Entity BIC6          |
      | Remittance Information Unstructured against Global Sanctions Entity IBAN          |
      | Remittance Information Unstructured against Global Sanctions Entity ISIN          |
      | Remittance Information Unstructured against Global Sanctions Entity Name          |
      | Remittance Information Unstructured against Global Sanctions Individual IBAN      |
      | Remittance Information Unstructured against Global Sanctions Individual Name      |
      | Remittance Information Unstructured against Global Sanctions Ship IMO             |
      | Remittance Information Unstructured against Global Sanctions Ship MMSI            |
      | Remittance Information Unstructured against Global Sanctions Ship Name            |
      | Remittance Information Unstructured against Local Fraud IBAN                      |
      | Remittance Information Unstructured against Local Sanctions Aircraft MSN          |
      | Remittance Information Unstructured against Local Sanctions Aircraft Name         |
      | Remittance Information Unstructured against Local Sanctions Entity BIC6           |
      | Remittance Information Unstructured against Local Sanctions Entity IBAN           |
      | Remittance Information Unstructured against Local Sanctions Entity ISIN           |
      | Remittance Information Unstructured against Local Sanctions Entity Name           |
      | Remittance Information Unstructured against Local Sanctions Individual IBAN       |
      | Remittance Information Unstructured against Local Sanctions Individual Name       |
      | Remittance Information Unstructured against Local Sanctions Ship IMO              |
      | Remittance Information Unstructured against Local Sanctions Ship MMSI             |
      | Remittance Information Unstructured against Local Sanctions Ship Name             |
      | Remittance Information Unstructured against Location Name                         |
      | Remittance Invoicee Address Line against Global Sanctions Entity Name             |
      | Remittance Invoicee Address Line against Global Sanctions Individual Name         |
      | Remittance Invoicee Address Line against Local Sanctions Entity Name              |
      | Remittance Invoicee Address Line against Local Sanctions Individual Name          |
      | Remittance Invoicee Address Line against Location Name                            |
      | Remittance Invoicee BICORBEI against Global Sanctions Entity BIC6                 |
      | Remittance Invoicee BICORBEI against Local Sanctions Entity BIC6                  |
      | Remittance Invoicee BICORBEI against Location ISO                                 |
      | Remittance Invoicee Contact Details Name against Global Sanctions Entity Name     |
      | Remittance Invoicee Contact Details Name against Global Sanctions Individual Name |
      | Remittance Invoicee Contact Details Name against Local Sanctions Entity Name      |
      | Remittance Invoicee Contact Details Name against Local Sanctions Individual Name  |
      | Remittance Invoicee Contact Details Name against Location Name                    |
      | Remittance Invoicee Country against Location ISO                                  |
      | Remittance Invoicee Country of Residence against Location ISO                     |
      | Remittance Invoicee Name against Global Sanctions Entity Name                     |
      | Remittance Invoicee Name against Global Sanctions Individual Name                 |
      | Remittance Invoicee Name against Local Sanctions Entity Name                      |
      | Remittance Invoicee Name against Local Sanctions Individual Name                  |
      | Remittance Invoicee Name against Location Name                                    |
      | Remittance Invoicee Organization Issuer against Global Sanctions Entity Name      |
      | Remittance Invoicee Organization Issuer against Local Sanctions Entity Name       |
      | Remittance Invoicee Organization Issuer against Location ISO                      |
      | Remittance Invoicee Organization Issuer against Location Name                     |
      | Remittance Invoicee Private Issuer against Global Sanctions Entity Name           |
      | Remittance Invoicee Private Issuer against Local Sanctions Entity Name            |
      | Remittance Invoicee Private Issuer against Location ISO                           |
      | Remittance Invoicee Private Issuer against Location Name                          |
      | Remittance Invoicee Town Name against Location Name                               |
      | Remittance Invoicer Address Line against Global Sanctions Entity Name             |
      | Remittance Invoicer Address Line against Global Sanctions Individual Name         |
      | Remittance Invoicer Address Line against Local Sanctions Entity Name              |
      | Remittance Invoicer Address Line against Local Sanctions Individual Name          |
      | Remittance Invoicer Address Line against Location Name                            |
      | Remittance Invoicer BICORBEI against Location ISO                                 |
      | Remittance Invoicer Contact Details Name against Global Sanctions Entity Name     |
      | Remittance Invoicer Contact Details Name against Global Sanctions Individual Name |
      | Remittance Invoicer Contact Details Name against Local Sanctions Entity Name      |
      | Remittance Invoicer Contact Details Name against Local Sanctions Individual Name  |
      | Remittance Invoicer Contact Details Name against Location Name                    |
      | Remittance Invoicer Country against Location ISO                                  |
      | Remittance Invoicer Country of Residence against Location ISO                     |
      | Remittance Invoicer Name against Global Sanctions Entity Name                     |
      | Remittance Invoicer Name against Global Sanctions Individual Name                 |
      | Remittance Invoicer Name against Local Sanctions Entity Name                      |
      | Remittance Invoicer Name against Local Sanctions Individual Name                  |
      | Remittance Invoicer Name against Location Name                                    |
      | Remittance Invoicer Organization Issuer against Global Sanctions Entity Name      |
      | Remittance Invoicer Organization Issuer against Local Sanctions Entity Name       |
      | Remittance Invoicer Organization Issuer against Location ISO                      |
      | Remittance Invoicer Organization Issuer against Location Name                     |
      | Remittance Invoicer Private Issuer against Global Sanctions Entity Name           |
      | Remittance Invoicer Private Issuer against Local Sanctions Entity Name            |
      | Remittance Invoicer Private Issuer against Location ISO                           |
      | Remittance Invoicer Private Issuer against Location Name                          |
      | Remittance Invoicer Town Name against Location Name                               |
      | Remittance Referred Issuer against Global Sanctions Entity Name                   |
      | Remittance Referred Issuer against Local Sanctions Entity Name                    |
      | Remittance Referred Issuer against Location ISO                                   |
      | Remittance Referred Issuer against Location Name                                  |
      | Return Reason Additional Information against Global Fraud IBAN                    |
      | Return Reason Additional Information against Global Sanctions Aircraft MSN        |
      | Return Reason Additional Information against Global Sanctions Aircraft Name       |
      | Return Reason Additional Information against Global Sanctions Entity BIC6         |
      | Return Reason Additional Information against Global Sanctions Entity IBAN         |
      | Return Reason Additional Information against Global Sanctions Entity ISIN         |
      | Return Reason Additional Information against Global Sanctions Entity Name         |
      | Return Reason Additional Information against Global Sanctions Individual IBAN     |
      | Return Reason Additional Information against Global Sanctions Individual Name     |
      | Return Reason Additional Information against Global Sanctions Ship IMO            |
      | Return Reason Additional Information against Global Sanctions Ship MMSI           |
      | Return Reason Additional Information against Global Sanctions Ship Name           |
      | Return Reason Additional Information against Local Fraud IBAN                     |
      | Return Reason Additional Information against Local Sanctions Aircraft MSN         |
      | Return Reason Additional Information against Local Sanctions Aircraft Name        |
      | Return Reason Additional Information against Local Sanctions Entity BIC6          |
      | Return Reason Additional Information against Local Sanctions Entity IBAN          |
      | Return Reason Additional Information against Local Sanctions Entity ISIN          |
      | Return Reason Additional Information against Local Sanctions Entity Name          |
      | Return Reason Additional Information against Local Sanctions Individual IBAN      |
      | Return Reason Additional Information against Local Sanctions Individual Name      |
      | Return Reason Additional Information against Local Sanctions Ship IMO             |
      | Return Reason Additional Information against Local Sanctions Ship MMSI            |
      | Return Reason Additional Information against Local Sanctions Ship Name            |
      | Return Reason Additional Information against Location Name                        |
      | Return Reason Originator Address Line against Global Sanctions Entity Name        |
      | Return Reason Originator Address Line against Global Sanctions Individual Name    |
      | Return Reason Originator Address Line against Local Sanctions Entity Name         |
      | Return Reason Originator Address Line against Local Sanctions Individual Name     |
      | Return Reason Originator Address Line against Location Name                       |
      | Return Reason Originator BICORBEI against Global Sanctions Entity BIC6            |
      | Return Reason Originator BICORBEI against Local Sanctions Entity BIC6             |
      | Return Reason Originator BICORBEI against Location ISO                            |
      | Return Reason Originator Country against Location ISO                             |
      | Return Reason Originator Country of Residence against Location ISO                |
      | Return Reason Originator Name against Global Sanctions Entity Name                |
      | Return Reason Originator Name against Global Sanctions Individual Name            |
      | Return Reason Originator Name against Local Sanctions Entity Name                 |
      | Return Reason Originator Name against Local Sanctions Individual Name             |
      | Return Reason Originator Name against Location Name                               |
      | Return Reason Originator Private Issuer against Global Sanctions Entity Name      |
      | Return Reason Originator Private Issuer against Local Sanctions Entity Name       |
      | Return Reason Originator Private Issuer against Location ISO                      |
      | Return Reason Originator Private Issuer against Location Name                     |
      | Return Reason Originator Town Name against Location Name                          |
      | Ultimate Creditor Address Line against Global Sanctions Entity Name               |
      | Ultimate Creditor Address Line against Global Sanctions Individual Name           |
      | Ultimate Creditor Address Line against Local Sanctions Entity Name                |
      | Ultimate Creditor Address Line against Local Sanctions Individual Name            |
      | Ultimate Creditor Address Line against Location Name                              |
      | Ultimate Creditor BICORBEI against Global Sanctions Entity BIC6                   |
      | Ultimate Creditor BICORBEI against Local Sanctions Entity BIC6                    |
      | Ultimate Creditor BICORBEI against Location ISO                                   |
      | Ultimate Creditor Contact Details Name against Global Sanctions Entity Name       |
      | Ultimate Creditor Contact Details Name against Global Sanctions Individual Name   |
      | Ultimate Creditor Contact Details Name against Local Sanctions Entity Name        |
      | Ultimate Creditor Contact Details Name against Local Sanctions Individual Name    |
      | Ultimate Creditor Contact Details Name against Location Name                      |
      | Ultimate Creditor Country against Location ISO                                    |
      | Ultimate Creditor Country of Residence against Location ISO                       |
      | Ultimate Creditor Name against Global Sanctions Entity Name                       |
      | Ultimate Creditor Name against Global Sanctions Individual Name                   |
      | Ultimate Creditor Name against Local Sanctions Entity Name                        |
      | Ultimate Creditor Name against Local Sanctions Individual Name                    |
      | Ultimate Creditor Name against Location Name                                      |
      | Ultimate Creditor Organization Issuer against Global Sanctions Entity Name        |
      | Ultimate Creditor Organization Issuer against Local Sanctions Entity Name         |
      | Ultimate Creditor Organization Issuer against Location ISO                        |
      | Ultimate Creditor Organization Issuer against Location Name                       |
      | Ultimate Creditor Private Issuer against Global Sanctions Entity Name             |
      | Ultimate Creditor Private Issuer against Local Sanctions Entity Name              |
      | Ultimate Creditor Private Issuer against Location ISO                             |
      | Ultimate Creditor Private Issuer against Location Name                            |
      | Ultimate Creditor Town Name against Location Name                                 |
      | Ultimate Debtor Address Line against Global Sanctions Entity Name                 |
      | Ultimate Debtor Address Line against Global Sanctions Individual Name             |
      | Ultimate Debtor Address Line against Local Sanctions Entity Name                  |
      | Ultimate Debtor Address Line against Local Sanctions Individual Name              |
      | Ultimate Debtor Address Line against Location Name                                |
      | Ultimate Debtor BICORBEI against Global Sanctions Entity BIC6                     |
      | Ultimate Debtor BICORBEI against Local Sanctions Entity BIC6                      |
      | Ultimate Debtor BICORBEI against Location ISO                                     |
      | Ultimate Debtor Contact Details Name against Global Sanctions Entity Name         |
      | Ultimate Debtor Contact Details Name against Global Sanctions Individual Name     |
      | Ultimate Debtor Contact Details Name against Local Sanctions Entity Name          |
      | Ultimate Debtor Contact Details Name against Local Sanctions Individual Name      |
      | Ultimate Debtor Contact Details Name against Location Name                        |
      | Ultimate Debtor Country against Location ISO                                      |
      | Ultimate Debtor Country of Residence against Location ISO                         |
      | Ultimate Debtor Name against Global Sanctions Entity Name                         |
      | Ultimate Debtor Name against Global Sanctions Individual Name                     |
      | Ultimate Debtor Name against Local Sanctions Entity Name                          |
      | Ultimate Debtor Name against Local Sanctions Individual Name                      |
      | Ultimate Debtor Name against Location Name                                        |
      | Ultimate Debtor Organization Issuer against Global Sanctions Entity Name          |
      | Ultimate Debtor Organization Issuer against Local Sanctions Entity Name           |
      | Ultimate Debtor Organization Issuer against Location ISO                          |
      | Ultimate Debtor Organization Issuer against Location Name                         |
      | Ultimate Debtor Private Issuer against Global Sanctions Entity Name               |
      | Ultimate Debtor Private Issuer against Local Sanctions Entity Name                |
      | Ultimate Debtor Private Issuer against Location ISO                               |
      | Ultimate Debtor Private Issuer against Location Name                              |
      | Ultimate Debtor Town Name against Location Name                                   |
    And I am on Main Menu
    And I log out

  @ignore
    @22-29
    @WLM
    @Screens
    @Positive
    @Functional
    @NetReveal
    @WLM
    @P2
    @EBE000320-1277
  Scenario Outline: 22-29 Verify that alert can be found with <Check> detection check on All Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field           | value        |
      | Data Source     | SWIFT_MX     |
      | Detection Check | <Check Name> |
    Then I assert that I see at least one alert in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out
    Examples:
      | Check Name                                              |
      | Creditor Agent BIC against Global Sanctions Entity BIC6 |
      | Original Debtor Account against Global Fraud BBAN       |

  @ignore
    @22-30
    @P2
    @Permissions
    @Screens
    @Visibility
    @Negative
    @EBE000320-2288
  Scenario Outline: 22-30 Verify that <User role> does not see CPL data-source in the "Data Source" dropdown on All Alerts screen
    When I log into NetReveal as "<User role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I assert that I can't see following values in data source dropdown on All Alerts screen:
      | CPL data-source |
    And I am on Main Menu
    And I log out

    Examples:
      | User role                          | View               |
      | L1 TSS Investigator group          | Watch List Manager |
      | L1 TSS Trainee group               | Watch List Manager |
      | L2 TSS Investigator group          | Watch List Manager |
      | L2 TSS Trainee group               | Watch List Manager |
      | L3 TSS Sanction Investigator group | Watch List Manager |
      | L3 TSS Fraud Investigator group    | Watch List Manager |
      | L3 TSS Sanction Trainee group      | Watch List Manager |
      | L3 TSS Fraud Trainee group         | Watch List Manager |
      | CPL Requestor Role                 | Watch List Manager |

  @ignore
    @22-31
    @P2
    @Permissions
    @Positive
    @EBE000320-2288
  Scenario Outline: 22-31 Verify that a user with the CPL Requestor role can access the "All Alerts" screen and search for <Status> alerts
    When I log into NetReveal as "CPL Requestor Role"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2018        |
      | Type/Sub-Type          | WLM               |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
    Then I assert that I see at least one alert in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | Active/Inactive | Status                  |
      | Active          | L1 New                  |
      | Active          | L1 Review Requested     |
      | Active          | L2 Pending              |
      | Active          | L2 Awaiting Information |
      | Active          | L2 Information Received |
      | Active          | L2 Review Requested     |
      | Active          | L3 Pending              |
      | Active          | L3 Review Requested     |
      | Active          | L3 Awaiting Information |
      | Active          | L3 Information Received |
      | Active          | L3 Awaiting Advice      |
      | Active          | L3 Advice Received      |
      | Inactive        | L1 Released             |
      | Inactive        | L2 Released             |
      | Inactive        | L3 Released             |
      | Inactive        | L3 Cancelled            |
      | Inactive        | L3 Frozen               |
      | Inactive        | L3 Seized               |

  @ignore
    @22-32
    @P2
    @WLM
    @Screens
    @Visibility
    @Functional
    @Positive
    @EBE000320-2657
  Scenario Outline: 22-32 Verify that only required active and inactive statuses for WLM alerts are displayed in the Status dropdown on the All Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I fill in the following search fields on the All Alerts screen:
      | field           | value  |
      | Type/Sub-Type   | WLM    |
      | Active/Inactive | Active |
    Then I assert that only the following values are present in the Status dropdown on the All Alerts screen:
      | L1 New                  |
      | L1 Review Requested     |
      | L2 Pending              |
      | L2 Awaiting Information |
      | L2 Information Received |
      | L2 Review Requested     |
      | L3 Pending              |
      | L3 Review Requested     |
      | L3 Awaiting Information |
      | L3 Information Received |
      | L3 Awaiting Advice      |
      | L3 Advice Received      |
    When I fill in the following search fields on the All Alerts screen:
      | field           | value    |
      | Type/Sub-Type   | WLM      |
      | Active/Inactive | Inactive |
    Then I assert that only the following values are present in the Status dropdown on the All Alerts screen:
      | Auto Cancelled |
      | L1 Released    |
      | L2 Released    |
      | L3 Released    |
      | L3 Cancelled   |
      | L3 Frozen      |
      | L3 Seized      |
    And I am on Main Menu
    And I log out

    Examples:
      | View                         |
      | Generic                      |
      | Watch List Manager           |
      | Watch List Manager Sanctions |
      | Watch List Manager Fraud     |

  @ignore
    @22-33
    @P2
    @WLM
    @BasePlat
    @Permissions
    @SEPA
    @Workflows
    @Positive
    @ActionAssign
    @NonChangingStatus
  Scenario Outline: 22-33 Verify that logged user with <User 1 Role> role can assign an alert to another user
    When I log into NetReveal as "<User 1 Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value               |
      | Type/Sub-Type          | <Type>              |
      | Alert Source           | <Alert Source>      |
      | Created Between (From) | 01/01/2018          |
      | Active/Inactive        | Active              |
      | Status                 | <Status>            |
      | Organization Unit      | <Organization Unit> |
      | Message ID             | <Message ID>        |
    And I select "1" unlocked alerts on All Alerts screen
    And I note down selected Alerts IDs on All Alerts screen
    And I click on "Assign" mass action button on All Alerts screen
    And I search for "<User 2 Name>" Name in Find User section on EIM Search User screen
    And I select "<User 2 Name>" from search results list in Matching Users section on EIM Search User screen
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that I do not see any error or warning message
    And I assert that previously assigned alerts are assigned to "<User 2 Name>" in Assigned to column and they are in status "<Status>" on All Alerts screen
    And I am on Main Menu
    And I log out

    @EBE000320-2682Regression
    Examples:
      | User 1 Role                | User 2 Name                    | Organization Unit  | Status     | Type                   | Alert Source | Message ID          |
      | L3 TSS supervisor no group | qa_wf l3_sanction_trainee      | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Sanc-match-NO-1-PZ  |
      | L3 TSS supervisor no group | qa_wf l3_sanction_investigator | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Sanc-match-NO-2-PZ  |
      | L3 TSS supervisor no group | qa_wf l3_fraud_trainee         | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Fraud-match-NO-1-PZ |
      | L3 TSS supervisor no group | qa_wf l3_fraud_investigator    | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Fraud-match-NO-2-PZ |

      | L3 TSS supervisor no group | qa_wf l3_sanction_trainee      | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-1-PZ |
      | L3 TSS supervisor no group | qa_wf l3_sanction_trainee      | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-1-PZ |
      | L3 TSS supervisor no group | qa_wf l3_sanction_investigator | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-2-PZ |
      | L3 TSS supervisor no group | qa_wf l3_sanction_investigator | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-2-PZ |
      | L3 TSS supervisor no group | qa_wf l3_fraud_trainee         | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-3-PZ |
      | L3 TSS supervisor no group | qa_wf l3_fraud_trainee         | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-3-PZ |
      | L3 TSS supervisor no group | qa_wf l3_fraud_investigator    | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-4-PZ |
      | L3 TSS supervisor no group | qa_wf l3_fraud_investigator    | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-4-PZ |

    @EBE000320-2682
    Examples:
      | User 1 Role                           | User 2 Name                    | Organization Unit  | Status     | Type                   | Alert Source | Message ID          |
      | L3 TSS Sanction Investigator no group | qa_wf l3_sanction_trainee      | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Sanc-match-NO-2-PZ  |
      | L3 TSS Sanction Trainee no group      | qa_wf l3_sanction_investigator | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Sanc-match-NO-1-PZ  |
      | L3 TSS Fraud Investigator no group    | qa_wf l3_fraud_trainee         | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Fraud-match-NO-2-PZ |
      | L3 TSS Fraud Trainee no group         | qa_wf l3_fraud_investigator    | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Fraud-match-NO-1-PZ |

      | L3 TSS Sanction Investigator no group | qa_wf l3_fraud_investigator    | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-2-PZ |
      | L3 TSS Sanction Investigator no group | qa_wf l3_fraud_trainee         | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-2-PZ |
      | L3 TSS Sanction Trainee no group      | qa_wf l3_fraud_investigator    | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-1-PZ |
      | L3 TSS Sanction Trainee no group      | qa_wf l3_fraud_trainee         | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-1-PZ |

      | L3 TSS Fraud Investigator no group    | qa_wf l3_sanction_investigator | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-4-PZ |
      | L3 TSS Fraud Investigator no group    | qa_wf l3_sanction_trainee      | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-4-PZ |
      | L3 TSS Fraud Trainee no group         | qa_wf l3_sanction_investigator | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-3-PZ |
      | L3 TSS Fraud Trainee no group         | qa_wf l3_sanction_trainee      | Nordea Bank Norway | L3 Pending | Filtering Transactions | Real Time    | Mixed-match-NO-3-PZ |

  @ignore
    @22-34
    @P3
    @Permissions
    @Screens
    @Visibility
    @Positive
    @TssLevel1
    @TssLevel2
    @TssLevel3
    @MassActionAssign
    @MassActionCreateNewTask
    @MassActionAttachNewNote
    @AllAlertsScreenWLM
    @AllAlertsScreenGeneric
  Scenario Outline: 22-34 Verify that a user with the <User Role> role can see the <Action> mass action button on the All Alerts screen (<View> view)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I assert that I see the "<Action>" button in the Matching Alerts section on the All Alerts screen
    And I am on Main Menu
    And I log out

    @EBE000320-3260
    Examples:
      | User Role                     | Action          | View                         |
      | L1 Investigator Role          | Attach new Note | Generic                      |
      | L1 Investigator Role          | Attach new Note | Watch List Manager           |
      | L1 Trainee Role               | Attach new Note | Generic                      |
      | L1 Trainee Role               | Attach new Note | Watch List Manager           |
      | L2 Investigator Role          | Attach new Note | Generic                      |
      | L2 Investigator Role          | Attach new Note | Watch List Manager           |
      | L2 Trainee Role               | Attach new Note | Generic                      |
      | L2 Trainee Role               | Attach new Note | Watch List Manager           |
      | L3 Sanction Investigator Role | Attach new Note | Generic                      |
      | L3 Sanction Investigator Role | Attach new Note | Watch List Manager           |
      | L3 Sanction Investigator Role | Attach new Note | Watch List Manager Sanctions |
      | L3 Sanction Trainee Role      | Attach new Note | Generic                      |
      | L3 Sanction Trainee Role      | Attach new Note | Watch List Manager           |
      | L3 Sanction Trainee Role      | Attach new Note | Watch List Manager Sanctions |
      | L3 Fraud Investigator Role    | Attach new Note | Generic                      |
      | L3 Fraud Investigator Role    | Attach new Note | Watch List Manager           |
      | L3 Fraud Investigator Role    | Attach new Note | Watch List Manager Fraud     |
      | L3 Fraud Trainee Role         | Attach new Note | Generic                      |
      | L3 Fraud Trainee Role         | Attach new Note | Watch List Manager           |
      | L3 Fraud Trainee Role         | Attach new Note | Watch List Manager Fraud     |

      | L2 Investigator Role          | Create new Task | Generic                      |
      | L2 Investigator Role          | Create new Task | Watch List Manager           |
      | L2 Trainee Role               | Create new Task | Generic                      |
      | L2 Trainee Role               | Create new Task | Watch List Manager           |
      | L2 Supervisor Role            | Create new Task | Generic                      |
      | L2 Supervisor Role            | Create new Task | Watch List Manager           |
      | L3 Sanction Investigator Role | Create new Task | Generic                      |
      | L3 Sanction Investigator Role | Create new Task | Watch List Manager           |
      | L3 Sanction Investigator Role | Create new Task | Watch List Manager Sanctions |
      | L3 Sanction Trainee Role      | Create new Task | Generic                      |
      | L3 Sanction Trainee Role      | Create new Task | Watch List Manager           |
      | L3 Sanction Trainee Role      | Create new Task | Watch List Manager Sanctions |
      | L3 Fraud Investigator Role    | Create new Task | Generic                      |
      | L3 Fraud Investigator Role    | Create new Task | Watch List Manager           |
      | L3 Fraud Investigator Role    | Create new Task | Watch List Manager Fraud     |
      | L3 Fraud Trainee Role         | Create new Task | Generic                      |
      | L3 Fraud Trainee Role         | Create new Task | Watch List Manager           |
      | L3 Fraud Trainee Role         | Create new Task | Watch List Manager Fraud     |
      | L3 Supervisor Role            | Create new Task | Generic                      |
      | L3 Supervisor Role            | Create new Task | Watch List Manager           |

      | L1 Supervisor Role            | Assign          | Generic                      |
      | L1 Supervisor Role            | Assign          | Watch List Manager           |
      | L2 Supervisor Role            | Assign          | Generic                      |
      | L2 Supervisor Role            | Assign          | Watch List Manager           |
      | L3 Sanction Investigator Role | Assign          | Generic                      |
      | L3 Sanction Investigator Role | Assign          | Watch List Manager           |
      | L3 Sanction Investigator Role | Assign          | Watch List Manager Sanctions |
      | L3 Sanction Trainee Role      | Assign          | Generic                      |
      | L3 Sanction Trainee Role      | Assign          | Watch List Manager           |
      | L3 Sanction Trainee Role      | Assign          | Watch List Manager Sanctions |
      | L3 Fraud Investigator Role    | Assign          | Generic                      |
      | L3 Fraud Investigator Role    | Assign          | Watch List Manager           |
      | L3 Fraud Investigator Role    | Assign          | Watch List Manager Fraud     |
      | L3 Fraud Trainee Role         | Assign          | Generic                      |
      | L3 Fraud Trainee Role         | Assign          | Watch List Manager           |
      | L3 Fraud Trainee Role         | Assign          | Watch List Manager Fraud     |
      | L3 Supervisor Role            | Assign          | Generic                      |
      | L3 Supervisor Role            | Assign          | Watch List Manager           |

  @22-35
    @ignore
    @P3
    @Functional
    @Positive
    @Permissions
    @AML
    @AmlAlert
    @AmlCase
    @LinkAlertToNewCaseMassAction
  Scenario Outline: 22-35 Verify a possibility to perform the "Link alert(s) to a new case" mass action with the "<Option>" option on the "EIM: Search Alerts" screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Active/Inactive        | Active     |
      | Status                 | New        |
    And I select "1" unlocked alerts on All Alerts screen
    And I click on "Link to a new Case: <Option>" mass action button on All Alerts screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that I see "CFG-20009 - Workflow action completed." success message
    And I am on Main Menu
    And I log out

    @EBE000320-3502
    Examples:
      | User             | Option                      |
      | AML Investigator | AML                         |
      | AML Investigator | AML - Corresponding Banking |
      | AML Investigator | AML - Suspicious Activity   |