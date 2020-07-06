#mvn clean verify -Dtags="@21" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0623

@21
@WLM
@BasePlat
@Permissions
@MyAlertsScreen
@NetReveal

Feature: 21 My Alerts Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @21-1
  @P2
  @Screens
  @TssLevel1
  @Visibility
  @Negative
  @MassActionLinkAlertToNewCase
  @MassActionLinkAlertToExistingCase
  @MassActionLinkAlertToCurrentCase
  @MyAlertsScreenGeneric
  @MyAlertsScreenWlm
  @EBE000320-625
  Scenario Outline: 21-1 Verify that logged user with <User> role cannot perform <Action> mass action on alert on <View> View
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "<View>"
    Then I assert that I don't see "<Action>" button in Matching Alerts section on "<View>" view on My Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                          | Action                   | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to a new Case       | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to a new Case       | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Link to a new Case       | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to a new Case       | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to a new Case       | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Link to a new Case       | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to an existing Case | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to an existing Case | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Link to an existing Case | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to an existing Case | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to an existing Case | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Link to an existing Case | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to the current Case | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to the current Case | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Link to the current Case | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Link to the current Case | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Link to the current Case | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Link to the current Case | Watch List Manager |

  @ignore
  @21-3
  @P2
  @Workflows
  @MassActionAssign
  @Positive
  @MyAlertsScreenGeneric
  @EBE000320-1217
  @EBE000320-1036
  Scenario: 21-3 Verify that logged user with AML Investigator role can perform Assign mass action on alert on My Alerts screen
    When I log into NetReveal as "AML Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Active     |
      | Type/Sub-Type          | AML        |
      | Alert Source           | SM         |
      | Status                 | Triage     |
    And I select Assign to me option for an unlocked alert on All Alerts screen
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I provide and submit a search criteria on My Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Status                 | Triage     |
    And I click on the first not locked alert from the search results list on the My Alerts screen
    And I click on "Assign" mass action button on My Alerts screen
    And I search for "admin lastname" Name in Find User section on EIM Search User screen
    And I select "admin lastname" from search results list in Matching Users section on EIM Search User screen
    And I add comment in Action Comment Section and click Save button
    Then I assert that the success message is displayed on the My Alerts screen
    And I am on Main Menu
    And I log out

  @ignore
  @21-4
  @P2
  @Screens
  @TssLevel1
  @Visibility
  @Positive
  @New
  @ReviewRequested
  @MyAlertsScreenGeneric
  @MyAlertsScreenWLM
  @EBE000320-625
  Scenario Outline: 21-4 Verify that logged <User Role> can see TSS alerts in status <Status> on <View> View
    When I log into NetReveal as "admin"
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
    Then I assert that I see "Assign" link in Matching Alerts section
    When I select an unlocked alert without "<Name>" value in Assigned to column on All Alerts screen
    And I click on "Assign" mass action button on My Alerts screen
    And I search for "<Name>" Name in Find User section on EIM Search User screen
    And I select "<Name>" from search results list in Matching Users section on EIM Search User screen
    And I populate mandatory fields on Action Comment Section and click Save button
    When I am on Main Menu
    And I log out
    When I open NetReveal Environment
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "<View>"
    And I provide and submit a search criteria on My Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
    Then I assert that I see alert in status "<Status>" on My Alerts screen
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                                     | Status           | View               | Name                                 |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Generic            | A L1_ON                              |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Generic            | A L1_OFF                             |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Generic            | A wlm_l1_investigator_4eyes_required |
      | WLM Real-Time L1 Supervisor                   | New              | Generic            | A WLM Real-Time L1 Supervisor        |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Generic            | A L1_ON                              |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Generic            | A L1_OFF                             |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Generic            | A wlm_l1_investigator_4eyes_required |
      | WLM Real-Time L1 Supervisor                   | Review Requested | Generic            | A WLM Real-Time L1 Supervisor        |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Watch List Manager | A L1_ON                              |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Watch List Manager | A L1_OFF                             |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Watch List Manager | A wlm_l1_investigator_4eyes_required |
      | WLM Real-Time L1 Supervisor                   | New              | Watch List Manager | A WLM Real-Time L1 Supervisor        |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Watch List Manager | A L1_ON                              |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Watch List Manager | A L1_OFF                             |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Watch List Manager | A wlm_l1_investigator_4eyes_required |
      | WLM Real-Time L1 Supervisor                   | Review Requested | Watch List Manager | A WLM Real-Time L1 Supervisor        |

  @ignore
  @21-7
  @P2
  @Workflows
  @TssLevel1
  @WorkflowLevel1
  @Negative
  @MassActionRelease
  @MassActionEscalate
  @MassActionRequestBlock
  @MassActionRequestTransactionInformation
  @MassActionBlock
  @ChangingStatus
  @MyAlertsScreenGeneric
  @MyAlertsScreenWLM
  @EBE000320-622
  Scenario Outline: 21-7 Verify that logged user with <User Role> role cannot perform <Action> mass action on alerts on <View> View
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "<View>"
    Then I assert that I don't see "<Action>" link in Matching Alerts section
    And I am on Main Menu
    And I log out

    Examples:
      | User Role                                     | Action      | View               |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions | Generic            |
      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions | Generic            |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Key Actions | Watch List Manager |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Key Actions | Watch List Manager |
      | WLM Real-Time L1 Investigator 4-eyes Required | Key Actions | Watch List Manager |

  @ignore
  @21-15
  @P2
  @TssLevel1
  @WorkflowLevel1
  @Negative
  @MassActionAddNote
  @MassActionSendEmail
  @MassActionSendNotification
  @MassActionCreateNewTask
  @NonChangingStatus
  @MyAlertsScreenWLM
  @MyAlertsScreenGeneric
  @EBE000320-623
  @EBE000320-625
  Scenario Outline: 21-15 Verify that logged user with <User Role> role cannot perform <Actions> mass action on alerts on <View> View
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "<View>"
    Then I assert that I don't see "<Actions>" button in Matching Alerts section on "<View>" view on My Alerts screen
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
  @21-16
  @P2
  @TssLevel1
  @WorkflowLevel1
  @Visibility
  @Negative
  @MyAlertsScreenToolbar
  @MyCasesButton
  @CreateNewCaseButton
  @EBE000320-625
  Scenario Outline: 21-16 Verify that logged user with <User Role> role can't see <Button> button in EIM: My Alerts screen toolbar
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    Then I assert that I don't see "<Button>" button in Toolbar section on My Alerts screen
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
  @21-17
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P2
  @EBE000320-1549
  Scenario Outline: 21-17 Verify that all required Organization Units are available in the Organization Unit dropdown on the My Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "<View>"
    Then I assert that the following values are present in the Organization Unit dropdown on the My Alerts screen:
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
  @21-18
  @WLM
  @Screens
  @BasePlat
  @Positive
  @NetReveal
  @P1
  Scenario Outline: Verify that <User> can open alert from My Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I open the first not locked alert from the search results list on My Alerts screen
    Then I assert that I do not see any error or warning message

  @EBE000320-1630
    Examples:
      | User                         |
      | TSS L1 Investigator          |
      | TSS L1 Trainee               |
      | TSS L2 Investigator          |
      | TSS L2 Trainee               |
      | TSS L3 SanctionsInvestigator |
      | TSS L3 FraudInvestigator     |
      | TSS L3 SanctionsTrainee      |
      | TSS L3 FraudTrainee          |

  @EBE000320-1652
    Examples:
      | User                                    |
      | TSS L1 Investigator DK group            |
      | TSS L1 Trainee DK group                 |
      | TSS L2 Investigator DK group            |
      | TSS L2 Trainee DK group                 |
      | Sanctions Response Unit Investigator DK |
      | Fraud Investigations Investigator DK    |
      | TSS L3 Sanction Trainee DK group        |
      | TSS L3 Fraud Trainee DK group           |
      | International Units Investigator GB     |
      | International Units Investigator CN     |

  @ignore
  @21-19
  @WLM
  @Screens
  @BasePlat
  @Positive
  @NetReveal
  @Permissions
  @P1
  Scenario Outline: Verify that <User> see only <Options> org unit options on My Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    Then I assert that I see only "<Options>" options in org unit dropdown on My Alerts screen
    And I am on Main Menu
    And I log out

  @TSSL1Investigator
  @TSSL1Trainee
  @TSSL2Investigator
  @TSSL2Trainee
  @TSSL3SanctionsInvestigator
  @TSSL3FraudInvestigator
  @TSSL3SanctionsTrainee
  @TSSL3FraudTrainee
  @InternationalUnitsInvestigatorGB
  @InternationalUnitsInvestigatorCN
  @EBE000320-1652
    Examples:
      | User                                    | Options             |
      | TSS L1 Investigator DK group            | Nordea Bank Denmark |
      | TSS L1 Trainee DK group                 | Nordea Bank Denmark |
      | TSS L2 Investigator DK group            | Nordea Bank Denmark |
      | TSS L2 Trainee DK group                 | Nordea Bank Denmark |
      | Sanctions Response Unit Investigator DK | Nordea Bank Denmark |
      | Fraud Investigations Investigator DK    | Nordea Bank Denmark |
      | TSS L3 Sanctions Trainee DK group       | Nordea Bank Denmark |
      | TSS L3 Fraud Trainee DK group           | Nordea Bank Denmark |
      | International Units Investigator GB     | Nordea Bank Denmark |
      | International Units Investigator CN     | Nordea Bank Denmark |
