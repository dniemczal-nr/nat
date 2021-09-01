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
  @SWIFT
  Scenario: Copy of 21-20 for SWIFT data Verify that SWIFT data source and related checks are available on My Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I switch My Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on My Alerts screen:
      | field       | value    |
      | Data Source | SWIFT    |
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
  #    | Original Debtor Account against Global Fraud BBAN       |