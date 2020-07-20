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
  @WorkflowLevel1
  @Visibility
  @Negative
  @MassActionLinkAlertToNewCase
  @MassActionLinkAlertToExistingCase
  @MassActionLinkAlertToTheCurrentCase
  @AllAlertsScreenWLM
  @AllAlertsScreenGeneric
  @EBE000320-625
  @EBE000320-1036
  Scenario Outline: 22-1 Verify that logged user with <User Role> role cannot perform <Action> mass action on alerts on <View>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I assert that I don't see "<Actions>" button in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role             | Actions                  | View |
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

      | AML Supervisor        | Link to a new Case       |      |
      | AML Supervisor        | Link to an existing Case |      |
      | AML Supervisor        | Link to the current Case |      |

      | AML Read-Only         | Link to a new Case       |      |
      | AML Read-Only         | Link to an existing Case |      |
      | AML Read-Only         | Link to the current Case |      |

      | AML Quality Assurance | Link to a new Case       |      |
      | AML Quality Assurance | Link to an existing Case |      |
      | AML Quality Assurance | Link to the current Case |      |

      | Group CRO Role        | Link to a new Case       |      |
      | Group CRO Role        | Link to an existing Case |      |
      | Group CRO Role        | Link to the current Case |      |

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
  @EBE000320-1036
  Scenario Outline: 22-2 Verify that logged user with <User Role> role can't see 'Assign to me' on All Alerts screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Active     |
      | Status                 | <Status>   |
      | Type/Sub-Type          | AML        |
    Then I assert that I cannot use 'Assign to me' on any alert on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role             | Status    |
#      | AML Supervisor        | New       |
#      | AML Supervisor        | Triage    |
#      | AML Supervisor        | Escalated |

      | Group CRO Role        | New       |
      | Group CRO Role        | Triage    |
      | Group CRO Role        | Escalated |

      | AML Read-Only         | New       |
      | AML Read-Only         | Triage    |
      | AML Read-Only         | Escalated |

      | AML Quality Assurance | New       |
      | AML Quality Assurance | Triage    |
      | AML Quality Assurance | Escalated |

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
  Scenario Outline: 22-4 Verify that logged <User Role> can see TSS alerts in status <Status> on <View> View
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
  Scenario Outline: 22-7 Verify that logged user with <User Role> role can perform Assign mass action on alerts in status <Status Before> on <View> View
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
      | Active/Inactive        | Active          |
      | Status                 | <Status After>  |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Alert Source           | <Source>        |
    Then I assert that previously assigned alerts are assigned to "admin lastname" in Assigned to column and they are in status "<Status After>" on All Alerts screen
    And I am on Main Menu
    And I log out

  @EBE000320-623
  @EBE000320-1217
  @EBE000320-1036
    Examples:
      | User Role        | Status Before | View | Status After | Type/Sub-Type | Source |
#      | WLM Real-Time L1 Supervisor | New              | Generic            | New     |Filtering Transactions|Real Time|
#      | WLM Real-Time L1 Supervisor | Review Requested | Generic            | New     |Filtering Transactions|Real Time|
#      | WLM Real-Time L1 Supervisor | New              | Watch List Manager | New     |Filtering Transactions|Real Time|
#      | WLM Real-Time L1 Supervisor | Review Requested | Watch List Manager | New     |Filtering Transactions|Real Time|

      | AML Investigator | New           |      | Triage       | AML           | SM     |
      | AML Investigator | Triage        |      | Triage       | AML           | SM     |
      | AML Investigator | Escalated     |      | Escalated    | AML           | SM     |

  @EBE000320-1652
    Examples:
      | User Role                           | Status Before | View | Status After | Type/Sub-Type | Source |
      | TSS L1 Supervisor DK group          | New           |      | New          | WLM           |        |
      | TSS L2 Supervisor DK group          | New           |      | New          | WLM           |        |
      | TSS L3 Supervisor DK group          | New           |      | New          | WLM           |        |
      | International Units Investigator GB | New           |      | New          | WLM           |        |
      | International Units Investigator CN | New           |      | New          | WLM           |        |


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
  Scenario Outline: 22-8 Verify that logged user with <User Role> role cannot perform <Action> mass action on alerts on <View> View
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I assert that I don't see "<Actions>" link in Matching Alerts section
    And I am on Main Menu
    And I log out

  @EBE000320-622
  @EBE000320-1036
    Examples:
      | User Role             | Actions | View |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions | Generic            |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions | Generic            |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions | Watch List Manager |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions | Watch List Manager |
#      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions | Watch List Manager |
#      | AML Supervisor        | Assign  |      |
      | Group CRO Role        | Assign  |      |
      | AML Read-Only         | Assign  |      |
      | AML Quality Assurance | Assign  |      |

  @EBE000320-1652
    Examples:
      | User Role                                     | Actions | View |
      | TSS L1 Investigator DK group                  | Assign  |      |
      | TSS L2 Investigator DK group                  | Assign  |      |
      | TSS L1 Trainee DK group                       | Assign  |      |
      | TSS L2 Trainee DK group                       | Assign  |      |
      | Sanctions Response Unit Investigator DK group | Assign  |      |
      | Fraud Investigations Investigator DK group    | Assing  |      |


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
  @EBE000320-1219
  @EBE000320-1036
  Scenario Outline: 22-9 Verify that logged user with <User Role> role can use mass action 'Link to a new Case' on AML SA alerts in status <Status Before>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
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

    Examples:
      | User Role        | Status Before | Status After | Case Name            |
      | AML Investigator | New           | Linked       | newCaseLinkNew       |
      | AML Investigator | Triage        | Linked       | newCaseLinkTriage    |
      | AML Investigator | Escalated     | Linked       | newCaseLinkEscalated |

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
  @EBE000320-1219
  @EBE000320-1036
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

    Examples:
      | User Role        | Status Before | Status After | Case Name                |
      | AML Investigator | New           | Linked       | CurrentCaseLinkNew       |
      | AML Investigator | Triage        | Linked       | CurrentCaseLinkTriage    |
      | AML Investigator | Escalated     | Linked       | CurrentCaseLinkEscalated |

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
  @EBE000320-1219
  @EBE000320-1036
  Scenario Outline: 22-11 Verify that logged user with <User Role> role can use mass action 'Link to an existing Case' on AML SA alerts in status <Status Before>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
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

    Examples:
      | User Role        | Status Before | Status After |
      | AML Investigator | New           | Linked       |
      | AML Investigator | Triage        | Linked       |
      | AML Investigator | Escalated     | Linked       |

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
  @EBE000320-623
  @EBE000320-625
  Scenario Outline: 22-17 Verify that logged user with <User Role> role cannot perform <Actions> mass action on alerts on <View> View
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I assert that I don't see "<Actions>" button in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                                     | Actions           | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Add Note          | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Add Note          | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Add Note          | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Add Note          | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Add Note          | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Add Note          | Watch List Manager |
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
  @EBE000320-623
  @EBE000320-1217
  @EBE000320-1036
  Scenario Outline: 22-18 Verify that logged user with <User Role> role can perform Assign to me action on alerts on <View> View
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
    And I select Assign to me option for an unlocked alert on All Alerts screen
    Then I assert that I see that "<User Name>" is displayed in Assigned To field on Alert Details screen
    And I assert that I see alert in status "<Status After>" on Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role        | User Name                 | View | Type/Sub-Type | Status Before | Source | Status After |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | A L1_ON                              | Generic            | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | A L1_OFF                             | Generic            | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator 4-eyes Required | A wlm_l1_investigator_4eyes_required | Generic            | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator (4-eyes ON)     | A L1_ON                              | Watch List Manager | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator (4-eyes OFF)    | A L1_OFF                             | Watch List Manager | Filtering Transactions | New    | Real Time |
#      | WLM Real-Time L1 Investigator 4-eyes Required | A wlm_l1_investigator_4eyes_required | Watch List Manager | Filtering Transactions | New    | Real Time |

      | AML Investigator | aml_investigator lastname |      | AML           | New           | SM     | Triage       |
      | AML Investigator | aml_investigator lastname |      | AML           | Escalated     | SM     | Escalated    |

  @ignore
  @22-19
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P2
  @EBE000320-1520
  Scenario Outline: 22-19 Verify that all required Organization Units are available in the Organization Unit dropdown on the All Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I assert that the following values are present in the Organization Unit dropdown on the All Alerts screen:
      | Nordea Bank Denmark                |
      | Nordea Bank Denmark - CBB          |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank Denmark - PeB          |
      | Nordea Bank Denmark - Wealth       |
      | Nordea Bank Denmark - Wholesale    |
      | Nordea Bank Estonia                |
      | Nordea Bank Estonia - Employee     |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - CBB          |
      | Nordea Bank Finland - Employee     |
      | Nordea Bank Finland - PeB          |
      | Nordea Bank Finland - Wealth       |
      | Nordea Bank Finland - Wholesale    |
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
      | Nordea Bank Norway - CBB           |
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Norway - PeB           |
      | Nordea Bank Norway - Wealth        |
      | Nordea Bank Norway - Wholesale     |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - CBB           |
      | Nordea Bank Sweden - Employee      |
      | Nordea Bank Sweden - PeB           |
      | Nordea Bank Sweden - Wealth        |
      | Nordea Bank Sweden - Wholesale     |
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
  @P2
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
      | Nordea Bank Denmark - CBB          |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank Denmark - PeB          |
      | Nordea Bank Denmark - Wealth       |
      | Nordea Bank Denmark - Wholesale    |
      | Nordea Bank Estonia                |
      | Nordea Bank Estonia - Employee     |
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
      | Nordea Bank Norway - CBB           |
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Norway - PeB           |
      | Nordea Bank Norway - Wealth        |
      | Nordea Bank Norway - Wholesale     |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - CBB           |
      | Nordea Bank Sweden - Employee      |
      | Nordea Bank Sweden - PeB           |
      | Nordea Bank Sweden - Wealth        |
      | Nordea Bank Sweden - Wholesale     |
      | Nordea Group                       |
      | Shared                             |
      | Nordea Bank Finland - CBB          |
      | Nordea Bank Finland - Employee     |
      | Nordea Bank Finland - PeB          |
      | Nordea Bank Finland - Wealth       |
      | Nordea Bank Finland - Wholesale    |
      | Nordea Bank Finland                |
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
  @TSSL1Investigator
  @TSSL1Supervisor
  @TSSL1Trainee
  @TSSL2Investigator
  @TSSL2Supervisor
  @TSSL2Trainee
  @TSSL3FraudInvestigator
  @TSSL3SanctionsInvestigator
  @TSSL3Supervisor
  @TSSL3FraudTrainee
  @TSSL3SanctionsTrainee
    Examples:
      | User                            | Options                                    |
      | [TSS L1 Investigator]           | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L1 Supervisor]             | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L1 Trainee]                | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L2 Investigator]           | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L2 Supervisor]             | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L2 Trainee]                | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Fraud Investigator]     | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Supervisor]             | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Sanctions Investigator] | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Fraud Trainee]          | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Sanctions Trainee]      | WLM,Sanctions & PEP,Filtering Transactions |

  @EBE000320-1652
  @TSSL1Investigator
  @TSSL1Supervisor
  @TSSL1Trainee
  @TSSL2Investigator
  @TSSL2Supervisor
  @TSSL2Trainee
  @TSSL3FraudInvestigator
  @TSSL3SanctionsInvestigator
  @TSSL3Supervisor
  @TSSL3FraudTrainee
  @TSSL3SanctionsTrainee
    Examples:
      | User                                      | Options                                    |
      | [TSS L1 Investigator DK group]            | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L1 Supervisor DK group]              | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L1 Trainee DK group]                 | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L2 Investigator DK group]            | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L2 Supervisor DK group]              | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L2 Trainee DK group]                 | WLM,Sanctions & PEP,Filtering Transactions |
      | [Fraud Investigations Investigator DK]    | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Supervisor DK group]              | WLM,Sanctions & PEP,Filtering Transactions |
      | [Sanctions Response Unit Investigator DK] | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Fraud Trainee DK group]           | WLM,Sanctions & PEP,Filtering Transactions |
      | [TSS L3 Sanctions Trainee DK group]       | WLM,Sanctions & PEP,Filtering Transactions |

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
      | User                            |
      | [TSS L1 Investigator]           |
      | [TSS L1 Trainee]                |
      | [TSS L2 Investigator]           |
      | [TSS L2 Trainee]                |
      | [TSS L3 Sanctions Investigator] |
      | [TSS L3 Fraud Investigator]     |
      | [TSS L3 Sanctions Trainee]      |
      | [TSS L3 Fraud Trainee]          |

  @EBE000320-1652
    Examples:
      | User                                      |
      | [TSS L1 Investigator DK group]            |
      | [TSS L1 Trainee DK group]                 |
      | [TSS L2 Investigator DK group]            |
      | [TSS L2 Trainee DK group]                 |
      | [Sanctions Response Unit Investigator DK] |
      | [Fraud Investigations Investigator DK]    |
      | [TSS L3 Sanction Trainee DK group]        |
      | [TSS L3 Fraud Trainee DK group]           |
      | [International Units Investigator GB]     |
      | [International Units Investigator CN]     |

  @ignore
  @22-23
  @WLM
  @Screens
  @BasePlat
  @Positive
  @NetReveal
  @Permissions
  @P1
  Scenario Outline: 22-23 Verify that <User> see only <Options> org units options on My Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I see only "<Options>" options in org unit dropdown on All Alerts screen
    And I am on Main Menu
    And I log out

  @EBE000320-1652
    Examples:
      | User                                      | Options             |
      | [TSS L1 Investigator DK group]            | Nordea Bank Denmark |
      | [TSS L1 Trainee DK group]                 | Nordea Bank Denmark |
      | [TSS L2 Investigator DK group]            | Nordea Bank Denmark |
      | [TSS L2 Trainee DK group]                 | Nordea Bank Denmark |
      | [Sanctions Response Unit Investigator DK] | Nordea Bank Denmark |
      | [Fraud Investigations Investigator DK]    | Nordea Bank Denmark |
      | [TSS L3 Sanctions Trainee DK group]       | Nordea Bank Denmark |
      | [TSS L3 Fraud Trainee DK group]           | Nordea Bank Denmark |
      | [International Units Investigator GB]     | Nordea Bank Denmark |
      | [International Units Investigator CN]     | Nordea Bank Denmark |

  @ignore
  @22-24
  @P2
  @WLM
  @AML
  @Screens
  @Workflows
  @Positive
  @MassActionSendEmail
  @NonChangingStatus
  Scenario Outline: 22-24 Verify that logged user <User> can perform mass send email action on alerts in status <Status>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2010 |
      | Active/Inactive        | Active     |
      | Type/Sub-Type          | WLM        |
    And I select "1" unlocked alerts without "admin" value in Assigned to column on All Alerts screen
    And I click on "Send Email" mass action button on All Alerts screen
    And I populate mandatory fields on Action Comment Section and click Save button
    And I populate compose email section with following data on EIM: Create Alert screen
      | field | value  |
      | To    | <To>   |
      | Body  | <Body> |
    Then I assert that I see "CFG-20009 - Workflow action completed." success message

  @EBE000320-1652
    Examples:
      | User  | To     | Body          |
      | Admin | a@a.aa | Body of email |


  @ignore
  @22-24
  @WLM
  @Screens
  @Visibility
  @SanctionsView
  @FraudView
  @Positive
  @Functional
  @NetReveal
  @P2
  @EBE000320-1628
  Scenario Outline:  22-24 Verify that All Alerts <View> View displays only active L3 alerts with a match against <Check> checks
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    Then I assert that currently displayed view equals "<View>" on All Alerts screen
    When I provide and submit a search criteria on All Alerts screen:
      | field                  | value            |
      | Created Between (From) | 01/01/2000       |
      | Data Source            | SWIFT_MX_SEPA_IN |
      | Type/Sub-Type          | WLM              |
      | Active/Inactive        | Active           |
    Then I assert that there are only "<Level>" alerts with "<Check>" Detection Check displayed in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | View                         | Level | Check     |
      | Watch List Manager Sanctions | L3    | sanctions |
      | Watch List Manager Fraud     | L3    | fraud     |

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
  @EBE000320-1628
  Scenario Outline: 22-25 Verify that All Alerts Watch List Manager View displays active <Status> alerts with a match against <Check> checks
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager View"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value            |
      | Created Between (From) | 01/01/2018       |
      | Data Source            | SWIFT_MX_SEPA_IN |
      | Type/Sub-Type          | WLM              |
      | Active/Inactive        | Active           |
      | Status                 | <Status>         |
    Then I assert that there is at least one alert with "<Check>" Detection Check displayed in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | Status                  | Check     |
      | L3 Awaiting Advice      | sanctions |
      | L3 Advice Received      | sanctions |
      | L3 Awaiting Information | sanctions |
      | L3 Information Received | sanctions |
      | L3 Pending              | sanctions |
      | L3 Review Requested     | sanctions |

      | L3 Awaiting Advice      | fraud     |
      | L3 Advice Received      | fraud     |
      | L3 Awaiting Information | fraud     |
      | L3 Information Received | fraud     |
      | L3 Pending              | fraud     |
      | L3 Review Requested     | fraud     |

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
  @EBE000320-1628
  Scenario Outline: 22-26 Verify that All Alerts <View> View does not display inactive alerts
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value            |
      | Created Between (From) | 01/01/2000       |
      | Data Source            | SWIFT_MX_SEPA_IN |
      | Type/Sub-Type          | WLM              |
      | Active/Inactive        | Inactive         |
    Then I assert that I can't see any alerts in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | View                         |
      | Watch List Manager Sanctions |
      | Watch List Manager Fraud     |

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
  @EBE000320-1628
  Scenario Outline:  22-27 Verify that All Alerts Watch List Manager View displays <Active/Inactive> alerts in status <Status>
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    Then I assert that currently displayed view equals "Watch List Manager" on All Alerts screen
    When I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2018        |
      | Data Source            | SWIFT_MX_SEPA_IN  |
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
      | Active          | L2 Information Received |
      | Active          | L2 Pending              |
      | Active          | L2 Review Requested     |
      | Active          | L3 Awaiting Advice      |
      | Active          | L3 Advice Received      |
      | Active          | L3 Awaiting Information |
      | Active          | L3 Information Received |
      | Active          | L3 Pending              |
      | Active          | L3 Review Requested     |

      | Inactive        | L1 Close                |
      | Inactive        | L1 Released             |
      | Inactive        | L2 Released             |
      | Inactive        | L3 Released             |
      | Inactive        | L3 Frozen               |
      | Inactive        | L3 Seized               |