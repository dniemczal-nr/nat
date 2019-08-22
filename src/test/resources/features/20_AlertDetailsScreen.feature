#mvn clean verify -Dtags="@20" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean verify -Dtags="@20-11" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0623

@20
@WLM
@Workflows
@Permissions
@AlertDetailsScreen

Feature: 20 Alert Details Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @20-11
  @NetReveal
  @P2
  @TssLevel1
  @WorkflowLevel1
  @Positive
  @ActionEscalate
  @ChangingStatus
  @EBE000320-622
  Scenario Outline: 20-11 Verify that logged user with <User> role can Escalate an alert (<Status Before> -> <Status After>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list
    Then On Alert Details screen I see "Escalate" button in Key Actions section
    When I go to EIM: screen by clicking on "Escalate" button
    And I select Get next alert Action on Save and save changes
    Then The alert I've changed the status for is in status "<Status After>"

    Examples:
      | User                                          | Status Before    | Status After |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Pending 2    |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Pending 2    |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Pending 2    |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Pending 2    |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Pending 2    |

  @ignore
  @20-12
  @NetReveal
  @P2
  @TssLevel1
  @WorkflowLevel1
  @Positive
  @ActionAssign
  @NonChangingStatus
  @EBE000320-623
  Scenario Outline: 20-12 Verify that logged user with <User> role can Assign an alert to another user (<Status> -> <Status>, Assigned)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list
    Then On Alert Details screen I see "Assign" button in Key Actions section
    When I go to Search EIM User screen by clicking on Assign button
    And I search for "%admin%" Name in Find User section
    And I select "admin lastname" from search results list in Matching Users section
    And I go back to Alert Details screen by clicking on Save on Action Comment Section
    And I go to Alert Details tab
    Then I see that "admin lastname" is displayed in Assigned To field
    And The alert is still in status "<Status>"

    Examples:
      | User                        | Status           |
      | WLM Real-Time L1 Supervisor | New              |
      | WLM Real-Time L1 Supervisor | Review Requested |

  @ignore
  @20-13
  @NetReveal
  @P2
  @TssLevel1
  @WorkflowLevel1
  @Positive
  @ActionRelease
  @ChangingStatus
  @EBE000320-622
  Scenario Outline: 20-13 Verify that logged user with <User> role can Release an alert (<Status Before> -> <Status After>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list
    Then On Alert Details screen I see "Release" button in Key Actions section
    When I go to EIM: screen by clicking on "Release" button
    And I select Get next alert Action on Save and save changes
    And The alert I've changed the status for is in status "<Status After>"

    Examples:
      | User                                          | Status Before    | Status After     |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Review Requested |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Released         |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Released         |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Released         |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Review Requested |

  @ignore
  @20-14
  @NetReveal
  @P2
  @TssLevel1
  @WorkflowLevel1
  @Negative
  @ActionRequestBlock
  @ActionRequestTransactionInformation
  @ActionBlock
  @ActionRelease
  @ActionEscalate
  @ActionAssign
  @ChangingStatus
  @NonChangingStatus
  @EBE000320-622
  Scenario Outline: 20-14 Verify that logged user with <User> role cannot <Button> an alert in status <Status>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list
    Then On Alert Details screen I don't see "<Button>" button in Key Actions section

    Examples:
      | User                                          | Status           | Button                          |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Request Block                   |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Request Transaction Information |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Block                           |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | New              | Assign                          |
      | WLM Real-Time L1 Investigator (4-eyes ON)     | Review Requested | Assign                          |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Request Block                   |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Request Transaction Information |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Block                           |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | New              | Assign                          |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    | Review Requested | Assign                          |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Request Block                   |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Request Transaction Information |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Block                           |
      | WLM Real-Time L1 Investigator 4-eyes Required | New              | Assign                          |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Assign                          |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Escalate                        |
      | WLM Real-Time L1 Investigator 4-eyes Required | Review Requested | Release                         |

  @ignore
  @20-15
  @NetReveal
  @P2
  @TssLevel1
  @WorkflowLevel1
  @Positive
  @ActionAddNote
  @NonChangingStatus
  @EBE000320-623
  Scenario Outline: 20-15 Verify that logged user with <User> role can Add Note to an alert
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field                  | value                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2018             |
      | Active/Inactive        | Active                 |
      | Status                 | New                    |
    And I open the first not locked alert from the search results list
    And I go to Notes tab
    Then I can see the "Add Note" icon
    When I click on Add a note to alert icon, populate the text field on Add Note pop-up and save changes
    Then A record is added in the Notes tab

    Examples:
      | User                                          |
      | WLM Real-Time L1 Investigator (4-eyes ON)     |
      | WLM Real-Time L1 Investigator (4-eyes OFF)    |
      | WLM Real-Time L1 Investigator 4-eyes Required |