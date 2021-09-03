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
  @Workflows
  @TssLevel1
  @TssLevel2
  @TssLevel3
  @Visibility
  @Negative
  @MassActionLinkAlertToNewCase
  @MassActionLinkAlertToExistingCase
  @MassActionLinkAlertToCurrentCase
  @MassActionSendEmail
  @MyAlertsScreenGeneric
  @MyAlertsScreenWlm
  Scenario Outline: 21-1 Verify that logged user with <User Role> role cannot perform <Action> mass action on alerts on <View> view
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "<View>"
    Then I assert that I don't see "<Action>" button in My Alerts section on My Alerts screen
    And I am on Main Menu
    And I log out

  @EBE000320-625
    Examples:
      | User Role                                     | Action                   | View               |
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
  @EBE000320-3227
    Examples:
      | User Role                    | Action     | View               |
      | TSS L1 Investigator          | Send Email | Generic            |
      | TSS L1 Investigator          | Send Email | Watch List Manager |
      | TSS L1 Trainee               | Send Email | Generic            |
      | TSS L1 Trainee               | Send Email | Watch List Manager |
      | TSS L2 Investigator          | Send Email | Generic            |
      | TSS L2 Investigator          | Send Email | Watch List Manager |
      | TSS L2 Trainee               | Send Email | Generic            |
      | TSS L2 Trainee               | Send Email | Watch List Manager |
      | TSS L3 Sanction Investigator | Send Email | Generic            |
      | TSS L3 Sanction Investigator | Send Email | Watch List Manager |
      | TSS L3 Sanction Trainee      | Send Email | Generic            |
      | TSS L3 Sanction Trainee      | Send Email | Watch List Manager |
      | TSS L3 Fraud Investigator    | Send Email | Generic            |
      | TSS L3 Fraud Investigator    | Send Email | Watch List Manager |
      | TSS L3 Fraud Trainee         | Send Email | Generic            |
      | TSS L3 Fraud Trainee         | Send Email | Watch List Manager |
  @EBE000320-3260
    Examples:
      | User Role                    | Action             | View               |
      | TSS L1 Investigator          | Link to a new Case | Generic            |
      | TSS L1 Investigator          | Link to a new Case | Watch List Manager |
      | TSS L1 Trainee               | Link to a new Case | Generic            |
      | TSS L1 Trainee               | Link to a new Case | Watch List Manager |
      | TSS L2 Investigator          | Link to a new Case | Generic            |
      | TSS L2 Investigator          | Link to a new Case | Watch List Manager |
      | TSS L2 Trainee               | Link to a new Case | Generic            |
      | TSS L2 Trainee               | Link to a new Case | Watch List Manager |
      | TSS L3 Sanction Investigator | Link to a new Case | Generic            |
      | TSS L3 Sanction Investigator | Link to a new Case | Watch List Manager |
      | TSS L3 Sanction Trainee      | Link to a new Case | Generic            |
      | TSS L3 Sanction Trainee      | Link to a new Case | Watch List Manager |
      | TSS L3 Fraud Investigator    | Link to a new Case | Generic            |
      | TSS L3 Fraud Investigator    | Link to a new Case | Watch List Manager |
      | TSS L3 Fraud Trainee         | Link to a new Case | Generic            |
      | TSS L3 Fraud Trainee         | Link to a new Case | Watch List Manager |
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
    And I select the first unlocked alert on the My Alerts screen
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
    Then I assert that I don't see "<Actions>" button in My Alerts section on My Alerts screen
    And I am on Main Menu
    And I log out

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
  @BasePlat
  @Screens
  @OrganizationUnit
  @Positive
  @Functional
  @P3
  @EBE000320-1520
  @EBE000320-3899
  Scenario Outline: 21-17 Verify that all required Organization Units are available in the Organization Unit dropdown on the My Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "<View>"
    Then I assert that the following values are present in the Organization Unit dropdown on the My Alerts screen:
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
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Active     |
    And I select Assign to me option for an unlocked alert on All Alerts screen
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I provide and submit a search criteria on My Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
    And I open the first not locked alert from the search results list on My Alerts screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

  @EBE000320-1630
    Examples:
      | User                         |
      | TSS L1 Investigator          |
      | TSS L1 Trainee               |
      | TSS L2 Investigator          |
      | TSS L2 Trainee               |
      | TSS L3 Sanction Investigator |
      | TSS L3 Fraud Investigator    |
      | TSS L3 Sanction Trainee      |
      | TSS L3 Fraud Trainee         |

  @EBE000320-1652
    Examples:
      | User                                          |
      | TSS L1 Investigator DK group                  |
      | TSS L1 Trainee DK group                       |
      | TSS L2 Investigator DK group                  |
      | TSS L2 Trainee DK group                       |
      | Sanctions Response Unit Investigator DK group |
      | Fraud Response Unit Investigator DK group     |
      | TSS L3 Sanction Trainee DK group              |
      | TSS L3 Fraud Trainee DK group                 |
      | International Units Investigator GB group     |
      | International Units Investigator CN group     |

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

  @EBE000320-1652
    Examples:
      | User                                          | Options                                                        |
      | TSS L1 Investigator DK group                  | Nordea Bank Denmark,Shared                                     |
      | TSS L1 Trainee DK group                       | Nordea Bank Denmark,Shared                                     |
      | TSS L2 Investigator DK group                  | Nordea Bank Denmark,Shared                                     |
      | TSS L2 Trainee DK group                       | Nordea Bank Denmark,Shared                                     |
      | Sanctions Response Unit Investigator DK group | Nordea Bank Denmark,Shared                                     |
      | Fraud Response Unit Investigator DK group     | Nordea Bank Denmark,Shared                                     |
      | TSS L3 Sanction Trainee DK group              | Nordea Bank Denmark,Shared                                     |
      | TSS L3 Fraud Trainee DK group                 | Nordea Bank Denmark,Shared                                     |
      | International Units Investigator GB group     | Nordea Bank London,Nordea Bank London - Wholesale, Shared      |
      | International Units Investigator CN group     | Nordea Bank Shanghai, Nordea Bank Shanghai - Wholesale, Shared |

  @ignore
  @21-20
  @WLM
  @Screens
  @Positive
  @Functional
  @NetReveal
  @WLM
  @P2
  @EBE000320-1277
  Scenario: Verify that SWIFT_MX data source and related checks are available on My Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on My Alerts screen:
      | field       | value    |
      | Data Source | SWIFT_MX |
    Then I assert that I can see following values in detection checks dropdown on My Alerts screen:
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
    And I am on Main Menu
    And I log out

  @ignore
  @21-21
  @WLM
  @Screens
  @Positive
  @Functional
  @NetReveal
  @WLM
  @P2
  @EBE000320-1277
  Scenario Outline: Verify that alert can be found with <Check> detection check on My Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field       | value        |
      | Data Source | SWIFT_MX     |
      | Check       | <Check Name> |
    And I select Assign to me option for an unlocked alert on All Alerts screen
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I provide and submit a search criteria on My Alerts screen:
      | field | value |
    Then I assert that I see at least one alert in Matching Alerts section on My Alerts screen
    And I am on Main Menu
    And I log out
    Examples:
      | Check Name                                              |
      | Creditor Agent BIC against Global Sanctions Entity BIC6 |
      | Original Debtor Account against Global Fraud BBAN       |

  @ignore
  @21-22
  @P2
  @WLM
  @Visibility
  @Permissions
  @Negative
  @EBE000320-2288
  Scenario Outline: 21-22 Verify that the CPL data-source is not visible in the "Data Source" dropdown for <User role> role
    When I log into NetReveal as "<User role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "<View>"
    Then I assert that I can't see following values in data source dropdown on My Alerts screen:
      | CPL data-source |
    And I am on Main Menu
    And I log out

    Examples:
      | User role                    | View               |
      | QA_L1_Investigator           | Watch List Manager |
      | QA_L1_Trainee                | Watch List Manager |
      | QA_L2_Investigator           | Watch List Manager |
      | QA_L2_Trainee                | Watch List Manager |
      | QA_L3_Sanctions_Investigator | Watch List Manager |
      | QA_L3_Fraud_Investigator     | Watch List Manager |
      | QA_L3_Sanctions_Trainee      | Watch List Manager |
      | QA_L3_Fraud_Trainee          | Watch List Manager |

  @ignore
  @21-23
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
  @MyAlertsScreenGeneric
  @MyAlertsScreenWlm
  Scenario Outline: 21-23 Verify that a user with the <User Role> role can see the <Action> mass action button on the My Alerts screen (<View> view)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "<View>"
    Then I assert that I see the "<Action>" button in the My Alerts section on the My Alerts screen
    And I am on Main Menu
    And I log out

  @EBE000320-3260
    Examples:
      | User Role                    | Action          | View               |
      | TSS L1 Investigator          | Attach new Note | Generic            |
      | TSS L1 Investigator          | Attach new Note | Watch List Manager |
      | TSS L1 Trainee               | Attach new Note | Generic            |
      | TSS L1 Trainee               | Attach new Note | Watch List Manager |
      | TSS L2 Investigator          | Attach new Note | Generic            |
      | TSS L2 Investigator          | Attach new Note | Watch List Manager |
      | TSS L2 Trainee               | Attach new Note | Generic            |
      | TSS L2 Trainee               | Attach new Note | Watch List Manager |
      | TSS L3 Sanction Investigator | Attach new Note | Generic            |
      | TSS L3 Sanction Investigator | Attach new Note | Watch List Manager |
      | TSS L3 Sanction Trainee      | Attach new Note | Generic            |
      | TSS L3 Sanction Trainee      | Attach new Note | Watch List Manager |
      | TSS L3 Fraud Investigator    | Attach new Note | Generic            |
      | TSS L3 Fraud Investigator    | Attach new Note | Watch List Manager |
      | TSS L3 Fraud Trainee         | Attach new Note | Generic            |
      | TSS L3 Fraud Trainee         | Attach new Note | Watch List Manager |

      | TSS L2 Investigator          | Create new Task | Generic            |
      | TSS L2 Investigator          | Create new Task | Watch List Manager |
      | TSS L2 Trainee               | Create new Task | Generic            |
      | TSS L2 Trainee               | Create new Task | Watch List Manager |
      | TSS L3 Sanction Investigator | Create new Task | Generic            |
      | TSS L3 Sanction Investigator | Create new Task | Watch List Manager |
      | TSS L3 Sanction Trainee      | Create new Task | Generic            |
      | TSS L3 Sanction Trainee      | Create new Task | Watch List Manager |
      | TSS L3 Fraud Investigator    | Create new Task | Generic            |
      | TSS L3 Fraud Investigator    | Create new Task | Watch List Manager |
      | TSS L3 Fraud Trainee         | Create new Task | Generic            |
      | TSS L3 Fraud Trainee         | Create new Task | Watch List Manager |

      | TSS L3 Sanction Investigator | Assign          | Generic            |
      | TSS L3 Sanction Investigator | Assign          | Watch List Manager |
      | TSS L3 Sanction Trainee      | Assign          | Generic            |
      | TSS L3 Sanction Trainee      | Assign          | Watch List Manager |
      | TSS L3 Fraud Investigator    | Assign          | Generic            |
      | TSS L3 Fraud Investigator    | Assign          | Watch List Manager |
      | TSS L3 Fraud Trainee         | Assign          | Generic            |
      | TSS L3 Fraud Trainee         | Assign          | Watch List Manager |

  @21-24
  @ignore
  @P3
  @Functional
  @Positive
  @Permissions
  @AML
  @AmlAlert
  @AmlCase
  @LinkAlertToNewCaseMassAction
  Scenario Outline: 21-24 Verify a possibility to perform the "Link alert(s) to a new case" mass action with the "<Option>" option on the "EIM: My Alerts" screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I provide and submit a search criteria on My Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Status                 | Triage     |
    And I select the first unlocked alert on the My Alerts screen
    And I click on "Link to a new Case: <Option>" mass action button on My Alerts screen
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

  @ignore
  @21-25
  @WLM
  @Screens
  @Positive
  @Functional
  @NetReveal
  @WLM
  @P2
  @EBE000320-1277
  @SwiftScreens
  @21SwiftScreens
  @SWIFT
  Scenario: Verify that SWIFT data source and related checks are available on My Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on My Alerts screen:
      | field       | value    |
      | Data Source | SWIFT    |
    Then I assert that I can see following values in detection checks dropdown on My Alerts screen:
      | 22_text against Global Sanctions Aircraft MSN					|
      | 22_text against Global Sanctions Aircraft Name                  |
      | 22_text against Global Sanctions Entity Name                    |
      | 22_text against Global Sanctions Individual Name                |
      | 22_text against Global Sanctions Ship IMO                       |
      | 22_text against Global Sanctions Ship MMSI                      |
      | 22_text against Global Sanctions Ship Name                      |
      | 22_text against Local Sanctions Aircraft MSN                    |
      | 22_text against Local Sanctions Aircraft Name                   |
      | 22_text against Local Sanctions Entity Name                     |
      | 22_text against Local Sanctions Individual Name                 |
      | 22_text against Local Sanctions Ship IMO                        |
      | 22_text against Local Sanctions Ship MMSI                       |
      | 22_text against Local Sanctions Ship Name                       |
      | 22_text against Location ISO                                    |
      | 22_text against Location Name                                   |
      | 22_text_bic6 against Global Sanctions Entity BIC6               |
      | 22_text_bic6 against Local Sanctions Entity BIC6                |
      | 22_text_iso2 against Location ISO                               |
      | 23_text against Global Sanctions Aircraft MSN                   |
      | 23_text against Global Sanctions Aircraft Name                  |
      | 23_text against Global Sanctions Entity Name                    |
      | 23_text against Global Sanctions Individual Name                |
      | 23_text against Global Sanctions Ship IMO                       |
      | 23_text against Global Sanctions Ship MMSI                      |
      | 23_text against Global Sanctions Ship Name                      |
      | 23_text against Local Sanctions Aircraft MSN                    |
      | 23_text against Local Sanctions Aircraft Name                   |
      | 23_text against Local Sanctions Entity Name                     |
      | 23_text against Local Sanctions Individual Name                 |
      | 23_text against Local Sanctions Ship IMO                        |
      | 23_text against Local Sanctions Ship MMSI                       |
      | 23_text against Local Sanctions Ship Name                       |
      | 23_text against Location ISO                                    |
      | 23_text against Location Name                                   |
      | 23_text_bic6 against Global Sanctions Entity BIC6               |
      | 23_text_bic6 against Local Sanctions Entity BIC6                |
      | 23_text_iso2 against Location ISO                               |
      | 24_na against Global Sanctions Entity Name                      |
      | 24_na against Global Sanctions Individual Name                  |
      | 24_na against Local Sanctions Entity Name                       |
      | 24_na against Local Sanctions Individual Name                   |
      | 24_na against Location Name                                     |
      | 24_text against Global Sanctions Aircraft MSN                   |
      | 24_text against Global Sanctions Aircraft Name                  |
      | 24_text against Global Sanctions Entity Name                    |
      | 24_text against Global Sanctions Individual Name                |
      | 24_text against Global Sanctions Ship IMO                       |
      | 24_text against Global Sanctions Ship MMSI                      |
      | 24_text against Global Sanctions Ship Name                      |
      | 24_text against Local Sanctions Aircraft MSN                    |
      | 24_text against Local Sanctions Aircraft Name                   |
      | 24_text against Local Sanctions Entity Name                     |
      | 24_text against Local Sanctions Individual Name                 |
      | 24_text against Local Sanctions Ship IMO                        |
      | 24_text against Local Sanctions Ship MMSI                       |
      | 24_text against Local Sanctions Ship Name                       |
      | 24_text against Location ISO                                    |
      | 24_text against Location Name                                   |
      | 24_text_bic6 against Global Sanctions Entity BIC6               |
      | 24_text_bic6 against Local Sanctions Entity BIC6                |
      | 24_text_iso2 against Location ISO                               |
      | 35_isin against Global Sanctions Entity ISIN                    |
      | 35_isin against Local Sanctions Entity ISIN                     |
      | 35_iso2 against Location ISO                                    |
      | 35_text against Global Sanctions Aircraft MSN                   |
      | 35_text against Global Sanctions Aircraft Name                  |
      | 35_text against Global Sanctions Entity Name                    |
      | 35_text against Global Sanctions Individual Name                |
      | 35_text against Global Sanctions Ship IMO                       |
      | 35_text against Global Sanctions Ship MMSI                      |
      | 35_text against Global Sanctions Ship Name                      |
      | 35_text against Local Sanctions Aircraft MSN                    |
      | 35_text against Local Sanctions Aircraft Name                   |
      | 35_text against Local Sanctions Entity Name                     |
      | 35_text against Local Sanctions Individual Name                 |
      | 35_text against Local Sanctions Ship IMO                        |
      | 35_text against Local Sanctions Ship MMSI                       |
      | 35_text against Local Sanctions Ship Name                       |
      | 35_text against Location ISO                                    |
      | 35_text against Location Name                                   |
      | 35_text_b against Global Sanctions Entity ISIN                  |
      | 35_text_b against Global Sanctions Entity Name                  |
      | 35_text_b against Local Sanctions Entity ISIN                   |
      | 35_text_b against Local Sanctions Entity Name                   |
      | 35_text_b against Location ISO                                  |
      | 35_text_b against Location Name                                 |
      | 35_text_bic6 against Global Sanctions Entity BIC6               |
      | 35_text_bic6 against Local Sanctions Entity BIC6                |
      | 35_text_iso2 against Location ISO                               |
      | 39_text against Global Sanctions Aircraft MSN                   |
      | 39_text against Global Sanctions Aircraft Name                  |
      | 39_text against Global Sanctions Entity Name                    |
      | 39_text against Global Sanctions Individual Name                |
      | 39_text against Global Sanctions Ship IMO                       |
      | 39_text against Global Sanctions Ship MMSI                      |
      | 39_text against Global Sanctions Ship Name                      |
      | 39_text against Local Sanctions Aircraft MSN                    |
      | 39_text against Local Sanctions Aircraft Name                   |
      | 39_text against Local Sanctions Entity Name                     |
      | 39_text against Local Sanctions Individual Name                 |
      | 39_text against Local Sanctions Ship IMO                        |
      | 39_text against Local Sanctions Ship MMSI                       |
      | 39_text against Local Sanctions Ship Name                       |
      | 39_text against Location ISO                                    |
      | 39_text against Location Name                                   |
      | 39_text_bic6 against Global Sanctions Entity BIC6               |
      | 39_text_bic6 against Local Sanctions Entity BIC6                |
      | 39_text_iso2 against Location ISO                               |
      | 41_bic6 against Global Sanctions Entity BIC6                    |
      | 41_bic6 against Local Sanctions Entity BIC6                     |
      | 41_iso2 against Location ISO                                    |
      | 41_na against Global Sanctions Entity Name                      |
      | 41_na against Global Sanctions Individual Name                  |
      | 41_na against Local Sanctions Entity Name                       |
      | 41_na against Local Sanctions Individual Name                   |
      | 41_na against Location Name                                     |
      | 42_bic6 against Global Sanctions Entity BIC6                    |
      | 42_bic6 against Local Sanctions Entity BIC6                     |
      | 42_iso2 against Location ISO                                    |
      | 42_na against Global Sanctions Entity Name                      |
      | 42_na against Global Sanctions Individual Name                  |
      | 42_na against Local Sanctions Entity Name                       |
      | 42_na against Local Sanctions Individual Name                   |
      | 42_na against Location Name                                     |
      | 44_iso2 against Location ISO                                    |
      | 44_text against Global Sanctions Entity Name                    |
      | 44_text against Local Sanctions Entity Name                     |
      | 44_text against Location Name                                   |
      | 44_text_h against Global Sanctions Entity Name                  |
      | 44_text_h against Local Sanctions Entity Name                   |
      | 44_text_h against Location ISO                                  |
      | 44_text_h against Location Name                                 |
      | 45_text against Global Sanctions Aircraft MSN                   |
      | 45_text against Global Sanctions Aircraft Name                  |
      | 45_text against Global Sanctions Entity Name                    |
      | 45_text against Global Sanctions Individual Name                |
      | 45_text against Global Sanctions Ship IMO                       |
      | 45_text against Global Sanctions Ship MMSI                      |
      | 45_text against Global Sanctions Ship Name                      |
      | 45_text against Local Sanctions Aircraft MSN                    |
      | 45_text against Local Sanctions Aircraft Name                   |
      | 45_text against Local Sanctions Entity Name                     |
      | 45_text against Local Sanctions Individual Name                 |
      | 45_text against Local Sanctions Ship IMO                        |
      | 45_text against Local Sanctions Ship MMSI                       |
      | 45_text against Local Sanctions Ship Name                       |
      | 45_text against Location ISO                                    |
      | 45_text against Location Name                                   |
      | 45_text_bic6 against Global Sanctions Entity BIC6               |
      | 45_text_bic6 against Local Sanctions Entity BIC6                |
      | 45_text_iso2 against Location ISO                               |
      | 46_text against Global Sanctions Aircraft MSN                   |
      | 46_text against Global Sanctions Aircraft Name                  |
      | 46_text against Global Sanctions Entity Name                    |
      | 46_text against Global Sanctions Individual Name                |
      | 46_text against Global Sanctions Ship IMO                       |
      | 46_text against Global Sanctions Ship MMSI                      |
      | 46_text against Global Sanctions Ship Name                      |
      | 46_text against Local Sanctions Aircraft MSN                    |
      | 46_text against Local Sanctions Aircraft Name                   |
      | 46_text against Local Sanctions Entity Name                     |
      | 46_text against Local Sanctions Individual Name                 |
      | 46_text against Local Sanctions Ship IMO                        |
      | 46_text against Local Sanctions Ship MMSI                       |
      | 46_text against Local Sanctions Ship Name                       |
      | 46_text against Location Name                                   |
      | 47_text against Global Sanctions Aircraft MSN                   |
      | 47_text against Global Sanctions Aircraft Name                  |
      | 47_text against Global Sanctions Entity Name                    |
      | 47_text against Global Sanctions Individual Name                |
      | 47_text against Global Sanctions Ship IMO                       |
      | 47_text against Global Sanctions Ship MMSI                      |
      | 47_text against Global Sanctions Ship Name                      |
      | 47_text against Local Sanctions Aircraft MSN                    |
      | 47_text against Local Sanctions Aircraft Name                   |
      | 47_text against Local Sanctions Entity Name                     |
      | 47_text against Local Sanctions Individual Name                 |
      | 47_text against Local Sanctions Ship IMO                        |
      | 47_text against Local Sanctions Ship MMSI                       |
      | 47_text against Local Sanctions Ship Name                       |
      | 47_text against Location ISO                                    |
      | 47_text against Location Name                                   |
      | 47_text_bic6 against Global Sanctions Entity BIC6               |
      | 47_text_bic6 against Local Sanctions Entity BIC6                |
      | 47_text_iso2 against Location ISO                               |
      | 49_text against Global Sanctions Aircraft MSN                   |
      | 49_text against Global Sanctions Aircraft Name                  |
      | 49_text against Global Sanctions Entity Name                    |
      | 49_text against Global Sanctions Individual Name                |
      | 49_text against Global Sanctions Ship IMO                       |
      | 49_text against Global Sanctions Ship MMSI                      |
      | 49_text against Global Sanctions Ship Name                      |
      | 49_text against Local Sanctions Aircraft MSN                    |
      | 49_text against Local Sanctions Aircraft Name                   |
      | 49_text against Local Sanctions Entity Name                     |
      | 49_text against Local Sanctions Individual Name                 |
      | 49_text against Local Sanctions Ship IMO                        |
      | 49_text against Local Sanctions Ship MMSI                       |
      | 49_text against Local Sanctions Ship Name                       |
      | 49_text against Location ISO                                    |
      | 49_text against Location Name                                   |
      | 49_text_bic6 against Global Sanctions Entity BIC6               |
      | 49_text_bic6 against Local Sanctions Entity BIC6                |
      | 49_text_iso2 against Location ISO                               |
      | 50_acc against Global Fraud BBAN                                |
      | 50_acc against Global Fraud IBAN                                |
      | 50_acc against Global Sanctions Entity BBAN                     |
      | 50_acc against Global Sanctions Entity IBAN                     |
      | 50_acc against Global Sanctions Individual BBAN                 |
      | 50_acc against Global Sanctions Individual IBAN                 |
      | 50_acc against Local Fraud BBAN                                 |
      | 50_acc against Local Fraud IBAN                                 |
      | 50_acc against Local Sanctions Entity BBAN                      |
      | 50_acc against Local Sanctions Entity IBAN                      |
      | 50_acc against Local Sanctions Individual BBAN                  |
      | 50_acc against Local Sanctions Individual IBAN                  |
      | 50_bic6 against Global Sanctions Entity BIC6                    |
      | 50_bic6 against Local Sanctions Entity BIC6                     |
      | 50_iso2 against Location ISO                                    |
      | 50_na against Global Sanctions Entity Name                      |
      | 50_na against Global Sanctions Individual Name                  |
      | 50_na against Local Sanctions Entity Name                       |
      | 50_na against Local Sanctions Individual Name                   |
      | 50_na against Location Name                                     |
      | 51_bic6 against Global Sanctions Entity BIC6                    |
      | 51_bic6 against Local Sanctions Entity BIC6                     |
      | 51_iso2 against Location ISO                                    |
      | 51_na against Global Sanctions Entity Name                      |
      | 51_na against Global Sanctions Individual Name                  |
      | 51_na against Local Sanctions Entity Name                       |
      | 51_na against Local Sanctions Individual Name                   |
      | 51_na against Location Name                                     |
      | 52_bic6 against Global Sanctions Entity BIC6                    |
      | 52_bic6 against Local Sanctions Entity BIC6                     |
      | 52_iso2 against Location ISO                                    |
      | 52_na against Global Sanctions Entity Name                      |
      | 52_na against Local Sanctions Entity Name                       |
      | 52_na against Location Name                                     |
      | 53_acc against Global Fraud BBAN                                |
      | 53_acc against Global Fraud IBAN                                |
      | 53_acc against Global Sanctions Entity BBAN                     |
      | 53_acc against Global Sanctions Entity IBAN                     |
      | 53_acc against Global Sanctions Individual BBAN                 |
      | 53_acc against Global Sanctions Individual IBAN                 |
      | 53_acc against Local Fraud BBAN                                 |
      | 53_acc against Local Fraud IBAN                                 |
      | 53_acc against Local Sanctions Entity BBAN                      |
      | 53_acc against Local Sanctions Entity IBAN                      |
      | 53_acc against Local Sanctions Individual BBAN                  |
      | 53_acc against Local Sanctions Individual IBAN                  |
      | 53_bic6 against Global Sanctions Entity BIC6                    |
      | 53_bic6 against Local Sanctions Entity BIC6                     |
      | 53_iso2 against Location ISO                                    |
      | 53_location against Location Name                               |
      | 53_na against Global Sanctions Entity Name                      |
      | 53_na against Local Sanctions Entity Name                       |
      | 53_na against Location Name                                     |
      | 54_bic6 against Global Sanctions Entity BIC6                    |
      | 54_bic6 against Local Sanctions Entity BIC6                     |
      | 54_iso2 against Location ISO                                    |
      | 54_location against Location Name                               |
      | 54_na against Global Sanctions Entity Name                      |
      | 54_na against Local Sanctions Entity Name                       |
      | 54_na against Location Name                                     |
      | 55_bic6 against Global Sanctions Entity BIC6                    |
      | 55_bic6 against Local Sanctions Entity BIC6                     |
      | 55_iso2 against Location ISO                                    |
      | 55_location against Location Name                               |
      | 55_na against Global Sanctions Entity Name                      |
      | 55_na against Local Sanctions Entity Name                       |
      | 55_na against Location Name                                     |
      | 56_bic6 against Global Sanctions Entity BIC6                    |
      | 56_bic6 against Local Sanctions Entity BIC6                     |
      | 56_iso2 against Location ISO                                    |
      | 56_location against Global Sanctions Entity Name                |
      | 56_location against Local Sanctions Entity Name                 |
      | 56_location against Location Name                               |
      | 56_na against Global Sanctions Entity Name                      |
      | 56_na against Local Sanctions Entity Name                       |
      | 56_na against Location Name                                     |
      | 57_bic6 against Global Sanctions Entity BIC6                    |
      | 57_bic6 against Local Sanctions Entity BIC6                     |
      | 57_iso2 against Location ISO                                    |
      | 57_location against Location Name                               |
      | 57_na against Global Sanctions Entity Name                      |
      | 57_na against Local Sanctions Entity Name                       |
      | 57_na against Location Name                                     |
      | 58_acc against Global Fraud BBAN                                |
      | 58_acc against Global Fraud IBAN                                |
      | 58_acc against Global Sanctions Entity BBAN                     |
      | 58_acc against Global Sanctions Entity IBAN                     |
      | 58_acc against Global Sanctions Individual BBAN                 |
      | 58_acc against Global Sanctions Individual IBAN                 |
      | 58_acc against Local Fraud BBAN                                 |
      | 58_acc against Local Fraud IBAN                                 |
      | 58_acc against Local Sanctions Entity BBAN                      |
      | 58_acc against Local Sanctions Entity IBAN                      |
      | 58_acc against Local Sanctions Individual BBAN                  |
      | 58_acc against Local Sanctions Individual IBAN                  |
      | 58_bic6 against Global Sanctions Entity BIC6                    |
      | 58_bic6 against Local Sanctions Entity BIC6                     |
      | 58_iso2 against Location ISO                                    |
      | 58_location against Location Name                               |
      | 58_na against Global Sanctions Entity Name                      |
      | 58_na against Local Sanctions Entity Name                       |
      | 58_na against Location Name                                     |
      | 59_acc against Global Fraud BBAN                                |
      | 59_acc against Global Fraud IBAN                                |
      | 59_acc against Global Sanctions Entity BBAN                     |
      | 59_acc against Global Sanctions Entity IBAN                     |
      | 59_acc against Global Sanctions Individual BBAN                 |
      | 59_acc against Global Sanctions Individual IBAN                 |
      | 59_acc against Local Fraud BBAN                                 |
      | 59_acc against Local Fraud IBAN                                 |
      | 59_acc against Local Sanctions Entity BBAN                      |
      | 59_acc against Local Sanctions Entity IBAN                      |
      | 59_acc against Local Sanctions Individual BBAN                  |
      | 59_acc against Local Sanctions Individual IBAN                  |
      | 59_bic6 against Global Sanctions Entity BIC6                    |
      | 59_bic6 against Local Sanctions Entity BIC6                     |
      | 59_iso2 against Location ISO                                    |
      | 59_na against Global Sanctions Entity Name                      |
      | 59_na against Global Sanctions Individual Name                  |
      | 59_na against Local Sanctions Entity Name                       |
      | 59_na against Local Sanctions Individual Name                   |
      | 59_na against Location Name                                     |
      | 70_text against Global Fraud BBAN                               |
      | 70_text against Global Fraud IBAN                               |
      | 70_text against Global Sanctions Aircraft MSN                   |
      | 70_text against Global Sanctions Aircraft Name                  |
      | 70_text against Global Sanctions Entity BBAN                    |
      | 70_text against Global Sanctions Entity IBAN                    |
      | 70_text against Global Sanctions Entity ISIN                    |
      | 70_text against Global Sanctions Entity Name                    |
      | 70_text against Global Sanctions Individual BBAN                |
      | 70_text against Global Sanctions Individual IBAN                |
      | 70_text against Global Sanctions Individual Name                |
      | 70_text against Global Sanctions Ship IMO                       |
      | 70_text against Global Sanctions Ship MMSI                      |
      | 70_text against Global Sanctions Ship Name                      |
      | 70_text against Local Fraud BBAN                                |
      | 70_text against Local Fraud IBAN                                |
      | 70_text against Local Sanctions Aircraft MSN                    |
      | 70_text against Local Sanctions Aircraft Name                   |
      | 70_text against Local Sanctions Entity BBAN                     |
      | 70_text against Local Sanctions Entity IBAN                     |
      | 70_text against Local Sanctions Entity ISIN                     |
      | 70_text against Local Sanctions Entity Name                     |
      | 70_text against Local Sanctions Individual BBAN                 |
      | 70_text against Local Sanctions Individual IBAN                 |
      | 70_text against Local Sanctions Individual Name                 |
      | 70_text against Local Sanctions Ship IMO                        |
      | 70_text against Local Sanctions Ship MMSI                       |
      | 70_text against Local Sanctions Ship Name                       |
      | 70_text against Location ISO                                    |
      | 70_text against Location Name                                   |
      | 70_text_bic6 against Global Sanctions Entity BIC6               |
      | 70_text_bic6 against Local Sanctions Entity BIC6                |
      | 70_text_iso2 against Location ISO                               |
      | 71_text against Global Sanctions Aircraft MSN                   |
      | 71_text against Global Sanctions Aircraft Name                  |
      | 71_text against Global Sanctions Entity Name                    |
      | 71_text against Global Sanctions Individual Name                |
      | 71_text against Global Sanctions Ship IMO                       |
      | 71_text against Global Sanctions Ship MMSI                      |
      | 71_text against Global Sanctions Ship Name                      |
      | 71_text against Local Sanctions Aircraft MSN                    |
      | 71_text against Local Sanctions Aircraft Name                   |
      | 71_text against Local Sanctions Entity Name                     |
      | 71_text against Local Sanctions Individual Name                 |
      | 71_text against Local Sanctions Ship IMO                        |
      | 71_text against Local Sanctions Ship MMSI                       |
      | 71_text against Local Sanctions Ship Name                       |
      | 71_text against Location ISO                                    |
      | 71_text against Location Name                                   |
      | 71_text_bic6 against Global Sanctions Entity BIC6               |
      | 71_text_bic6 against Local Sanctions Entity BIC6                |
      | 71_text_iso2 against Location ISO                               |
      | 72_text against Global Sanctions Aircraft MSN                   |
      | 72_text against Global Sanctions Aircraft Name                  |
      | 72_text against Global Sanctions Entity ISIN                    |
      | 72_text against Global Sanctions Entity Name                    |
      | 72_text against Global Sanctions Individual Name                |
      | 72_text against Global Sanctions Ship IMO                       |
      | 72_text against Global Sanctions Ship MMSI                      |
      | 72_text against Global Sanctions Ship Name                      |
      | 72_text against Local Sanctions Aircraft MSN                    |
      | 72_text against Local Sanctions Aircraft Name                   |
      | 72_text against Local Sanctions Entity ISIN                     |
      | 72_text against Local Sanctions Entity Name                     |
      | 72_text against Local Sanctions Individual Name                 |
      | 72_text against Local Sanctions Ship IMO                        |
      | 72_text against Local Sanctions Ship MMSI                       |
      | 72_text against Local Sanctions Ship Name                       |
      | 72_text against Location ISO                                    |
      | 72_text against Location Name                                   |
      | 72_text_bic6 against Global Sanctions Entity BIC6               |
      | 72_text_bic6 against Local Sanctions Entity BIC6                |
      | 72_text_iso2 against Location ISO                               |
      | 73_text against Global Sanctions Aircraft MSN                   |
      | 73_text against Global Sanctions Aircraft Name                  |
      | 73_text against Global Sanctions Entity Name                    |
      | 73_text against Global Sanctions Individual Name                |
      | 73_text against Global Sanctions Ship IMO                       |
      | 73_text against Global Sanctions Ship MMSI                      |
      | 73_text against Global Sanctions Ship Name                      |
      | 73_text against Local Sanctions Aircraft MSN                    |
      | 73_text against Local Sanctions Aircraft Name                   |
      | 73_text against Local Sanctions Entity Name                     |
      | 73_text against Local Sanctions Individual Name                 |
      | 73_text against Local Sanctions Ship IMO                        |
      | 73_text against Local Sanctions Ship MMSI                       |
      | 73_text against Local Sanctions Ship Name                       |
      | 73_text against Location ISO                                    |
      | 73_text against Location Name                                   |
      | 73_text_bic6 against Global Sanctions Entity BIC6               |
      | 73_text_bic6 against Local Sanctions Entity BIC6                |
      | 73_text_iso2 against Location ISO                               |
      | 74_text against Global Sanctions Aircraft MSN                   |
      | 74_text against Global Sanctions Aircraft Name                  |
      | 74_text against Global Sanctions Entity Name                    |
      | 74_text against Global Sanctions Individual Name                |
      | 74_text against Global Sanctions Ship IMO                       |
      | 74_text against Global Sanctions Ship MMSI                      |
      | 74_text against Global Sanctions Ship Name                      |
      | 74_text against Local Sanctions Aircraft MSN                    |
      | 74_text against Local Sanctions Aircraft Name                   |
      | 74_text against Local Sanctions Entity Name                     |
      | 74_text against Local Sanctions Individual Name                 |
      | 74_text against Local Sanctions Ship IMO                        |
      | 74_text against Local Sanctions Ship MMSI                       |
      | 74_text against Local Sanctions Ship Name                       |
      | 74_text against Location ISO                                    |
      | 74_text against Location Name                                   |
      | 74_text_bic6 against Global Sanctions Entity BIC6               |
      | 74_text_bic6 against Local Sanctions Entity BIC6                |
      | 74_text_iso2 against Location ISO                               |
      | 75_text against Global Sanctions Aircraft MSN                   |
      | 75_text against Global Sanctions Aircraft Name                  |
      | 75_text against Global Sanctions Entity Name                    |
      | 75_text against Global Sanctions Individual Name                |
      | 75_text against Global Sanctions Ship IMO                       |
      | 75_text against Global Sanctions Ship MMSI                      |
      | 75_text against Global Sanctions Ship Name                      |
      | 75_text against Local Sanctions Aircraft MSN                    |
      | 75_text against Local Sanctions Aircraft Name                   |
      | 75_text against Local Sanctions Entity Name                     |
      | 75_text against Local Sanctions Individual Name                 |
      | 75_text against Local Sanctions Ship IMO                        |
      | 75_text against Local Sanctions Ship MMSI                       |
      | 75_text against Local Sanctions Ship Name                       |
      | 75_text against Location ISO                                    |
      | 75_text against Location Name                                   |
      | 75_text_bic6 against Global Sanctions Entity BIC6               |
      | 75_text_bic6 against Local Sanctions Entity BIC6                |
      | 75_text_iso2 against Location ISO                               |
      | 76_text against Global Sanctions Aircraft MSN                   |
      | 76_text against Global Sanctions Aircraft Name                  |
      | 76_text against Global Sanctions Entity Name                    |
      | 76_text against Global Sanctions Individual Name                |
      | 76_text against Global Sanctions Ship IMO                       |
      | 76_text against Global Sanctions Ship MMSI                      |
      | 76_text against Global Sanctions Ship Name                      |
      | 76_text against Local Sanctions Aircraft MSN                    |
      | 76_text against Local Sanctions Aircraft Name                   |
      | 76_text against Local Sanctions Entity Name                     |
      | 76_text against Local Sanctions Individual Name                 |
      | 76_text against Local Sanctions Ship IMO                        |
      | 76_text against Local Sanctions Ship MMSI                       |
      | 76_text against Local Sanctions Ship Name                       |
      | 76_text against Location ISO                                    |
      | 76_text against Location Name                                   |
      | 76_text_bic6 against Global Sanctions Entity BIC6               |
      | 76_text_bic6 against Local Sanctions Entity BIC6                |
      | 76_text_iso2 against Location ISO                               |
      | 77_country against Location ISO                                 |
      | 77_text against Global Sanctions Aircraft MSN                   |
      | 77_text against Global Sanctions Aircraft Name                  |
      | 77_text against Global Sanctions Entity ISIN                    |
      | 77_text against Global Sanctions Entity Name                    |
      | 77_text against Global Sanctions Individual Name                |
      | 77_text against Global Sanctions Ship IMO                       |
      | 77_text against Global Sanctions Ship MMSI                      |
      | 77_text against Global Sanctions Ship Name                      |
      | 77_text against Local Sanctions Aircraft MSN                    |
      | 77_text against Local Sanctions Aircraft Name                   |
      | 77_text against Local Sanctions Entity ISIN                     |
      | 77_text against Local Sanctions Entity Name                     |
      | 77_text against Local Sanctions Individual Name                 |
      | 77_text against Local Sanctions Ship IMO                        |
      | 77_text against Local Sanctions Ship MMSI                       |
      | 77_text against Local Sanctions Ship Name                       |
      | 77_text against Location ISO                                    |
      | 77_text against Location Name                                   |
      | 77_text_bic6 against Global Sanctions Entity BIC6               |
      | 77_text_bic6 against Local Sanctions Entity BIC6                |
      | 77_text_iso2 against Location ISO                               |
      | 78_text against Global Sanctions Aircraft MSN                   |
      | 78_text against Global Sanctions Aircraft Name                  |
      | 78_text against Global Sanctions Entity Name                    |
      | 78_text against Global Sanctions Individual Name                |
      | 78_text against Global Sanctions Ship IMO                       |
      | 78_text against Global Sanctions Ship MMSI                      |
      | 78_text against Global Sanctions Ship Name                      |
      | 78_text against Local Sanctions Aircraft MSN                    |
      | 78_text against Local Sanctions Aircraft Name                   |
      | 78_text against Local Sanctions Entity Name                     |
      | 78_text against Local Sanctions Individual Name                 |
      | 78_text against Local Sanctions Ship IMO                        |
      | 78_text against Local Sanctions Ship MMSI                       |
      | 78_text against Local Sanctions Ship Name                       |
      | 78_text against Location ISO                                    |
      | 78_text against Location Name                                   |
      | 78_text_bic6 against Global Sanctions Entity BIC6               |
      | 78_text_bic6 against Local Sanctions Entity BIC6                |
      | 78_text_iso2 against Location ISO                               |
      | 79_text against Global Sanctions Aircraft MSN                   |
      | 79_text against Global Sanctions Aircraft Name                  |
      | 79_text against Global Sanctions Entity Name                    |
      | 79_text against Global Sanctions Individual Name                |
      | 79_text against Global Sanctions Ship IMO                       |
      | 79_text against Global Sanctions Ship MMSI                      |
      | 79_text against Global Sanctions Ship Name                      |
      | 79_text against Local Sanctions Aircraft MSN                    |
      | 79_text against Local Sanctions Aircraft Name                   |
      | 79_text against Local Sanctions Entity Name                     |
      | 79_text against Local Sanctions Individual Name                 |
      | 79_text against Local Sanctions Ship IMO                        |
      | 79_text against Local Sanctions Ship MMSI                       |
      | 79_text against Local Sanctions Ship Name                       |
      | 79_text against Location ISO                                    |
      | 79_text against Location Name                                   |
      | 79_text_bic6 against Global Sanctions Entity BIC6               |
      | 79_text_bic6 against Local Sanctions Entity BIC6                |
      | 79_text_iso2 against Location ISO                               |
      | 94_bic6 against Global Sanctions Entity BIC6                    |
      | 94_bic6 against Local Sanctions Entity BIC6                     |
      | 94_iso2 against Location ISO                                    |
      | 94_text against Location ISO                                    |
      | 94_text against Location Name                                   |
      | 94_text_bic6 against Global Sanctions Entity BIC6               |
      | 94_text_bic6 against Local Sanctions Entity BIC6                |
      | 94_text_iso2 against Location ISO                               |
      | 95_bic6 against Global Sanctions Entity BIC6                    |
      | 95_bic6 against Local Sanctions Entity BIC6                     |
      | 95_iso2 against Location ISO                                    |
      | 95_text against Global Sanctions Entity Name                    |
      | 95_text against Global Sanctions Individual Name                |
      | 95_text against Local Sanctions Entity Name                     |
      | 95_text against Local Sanctions Individual Name                 |
      | 95_text against Location Name                                   |
      | 97_acc against Global Fraud BBAN                                |
      | 97_acc against Global Fraud IBAN                                |
      | 97_acc against Global Sanctions Entity BBAN                     |
      | 97_acc against Global Sanctions Entity IBAN                     |
      | 97_acc against Global Sanctions Individual BBAN                 |
      | 97_acc against Global Sanctions Individual IBAN                 |
      | 97_acc against Local Fraud BBAN                                 |
      | 97_acc against Local Fraud IBAN                                 |
      | 97_acc against Local Sanctions Entity BBAN                      |
      | 97_acc against Local Sanctions Entity IBAN                      |
      | 97_acc against Local Sanctions Individual BBAN                  |
      | 97_acc against Local Sanctions Individual IBAN                  |
      | CPL A Debtor Account and Creditor Account                       |
      | CPL A Debtor Party Identifier and Creditor Account              |
      | CPL B Debtor Name and Creditor Name                             |
      | CPL C Debtor Name and Amount range 0.5                          |
      | CPL C Debtor Name and Amount range 2.5                          |
      | CPL D Creditor Name and Amount range 0.5                        |
      | CPL D Creditor Name and Amount range 2.5                        |
      | CPL E Debtor Account and Amount range 0.5                       |
      | CPL E Debtor Account and Amount range 2.5                       |
      | CPL E Debtor Party Identifier and Amount range 0.5              |
      | CPL E Debtor Party Identifier and Amount range 2.5              |
      | CPL F Creditor Account and Amount range 0.5                     |
      | CPL F Creditor Account and Amount range 2.5                     |
      | CPL G Debtor Address Line and Creditor Address Line             |
      | CPL H-1 Debtor Account and Creditor Address Line                |
      | CPL H-1 Debtor Account and Creditor City                        |
      | CPL H-1 Debtor Party Identifier and Creditor Address Line		|
      | CPL H-1 Debtor Party Identifier and Creditor City               |
      | CPL H-2 Debtor Name and Creditor Address Line                   |
      | CPL H-2 Debtor Name and Creditor City                           |
      | CPL I-1 Debtor Address Line and Creditor Account                |
      | CPL I-1 Debtor City and Creditor Account                        |
      | CPL I-2 Debtor Address Line and Creditor Name                   |
      | CPL I-2 Debtor City and Creditor Name                           |
      | receiverbic_bic6 against Global Sanctions Entity BIC6           |
      | receiverbic_bic6 against Local Sanctions Entity BIC6            |
      | receiverbic_iso2 against Location ISO                           |
      | senderbic_bic6 against Global Sanctions Entity BIC6             |
      | senderbic_bic6 against Local Sanctions Entity BIC6              |
      | senderbic_iso2 against Location ISO							    |
    And I am on Main Menu
    And I log out

  @ignore
    @21-26
    @WLM
    @Screens
    @Positive
    @Functional
    @NetReveal
    @WLM
    @P2
    @EBE000320-1277
    @SwiftScreens
    @21SwiftScreens
    @SWIFT
  Scenario Outline: Copy of 21-21 for SWIFT data. Verify that alert can be found with <Check> detection check on My Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2000        |
      | Data Source            | SWIFT             |
      | Active/Inactive        | <Active/Inactive> |
      | Check                  | <Check Name>      |
      | Status                 | <Status>          |

    And I select Assign to me option for an unlocked alert on All Alerts screen
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I provide and submit a search criteria on My Alerts screen:
      | field                  | value             |
      | Check                  | <Check Name>      |
    Then I assert that I see at least one alert in Matching Alerts section on My Alerts screen
    And I am on Main Menu
    And I log out
    Examples:
      | Check Name                                        | Active/Inactive |  Status  |
      | 22_text against Global Sanctions Individual Name  | Active          |  L1 New  |