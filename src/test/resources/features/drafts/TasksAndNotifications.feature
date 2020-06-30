#mvn clean verify -Dtags="@TasksAndNotifications" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TasksAndNotifications" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23

@TasksAndNotifications
@EBE000320-1953
@EBE000320-1625

Feature: Tasks and notifications new features

  Background:
    Given I open NetReveal Environment

  @Tasks
  @draft
  Scenario Outline: As a <User> I want to be able to create task connected to alert by clicking on 'New Task' button on SEPA Alert Details screen
    When I log into NetReveal as "<User>"
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | SEPA       |
    And I open the first not locked alert from the search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "XXX"
    When I click button with label: "<any>"
    And I am on Main Menu
    And I log out
    #TODO: dokonczyc
    Examples:
      | User                     |
      | L2 Investigator          |
      | L2 Supervisor            |
      | L2 Trainee               |
      | L3 Sanction Investigator |
      | L3 Fraud Investigator    |
      | L3 Supervisor            |
      | L3 Sanction Trainee      |
      | L3 Fraud Trainee         |

  @Tasks
  @draft
  @negative
    #TODO: doprecyzowac tytul scenario outline
  Scenario Outline: As a <User> I should not be able to create task connected to alert by clicking on/I should not see 'New Task' button on SEPA Alert Details screen
    When I log into NetReveal as "<User>"
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | SEPA       |
    And I open the first not locked alert from the search results list on All Alerts screen
    #TODO: dokonczyc
#    Then I assert that screen ID of the page contains: "XXX"
#    Then I assert that I should not see button with label "XXX" on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User            |
      | L1 Investigator |
      | L1 Supervisor   |
      | L1 Trainee      |

  @Tasks
  @helper
  @draft
  Scenario Outline: As a "<User>" I create a task on alert in status <Status> and delegate it to <User2>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | Created Between (From) | 01/01/2000 |
#      | Type/Sub-Type          | SEPA       |
      | Type/Sub-Type          | WML        |
      | Active/Inactive        | Active     |
      | Status                 | <Status>   |
    And I open the first not locked alert from the search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "XXX"
#    When I click button with label: "New Task"
    And I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | Delegated task  |
      | Due Date Time | <Date and time> |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I open details of first task with description "Delegated task" on My Tasks screen
    And I click button with label: "Delegate To"
    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I select "<Credentials>" from search results list in Matching Users section on EIM Search User screen
    And I am on Main Menu
    And I log out
    Examples:
      | User  | User2 | Status     | Date and time  | Credentials          |
      | admin | admin | L2 Pending | Today 20:00:00 | admin_at lastname_at |
#      | L2 Supervisor | L2 Investigator       | L2 Pending              | Today 20:00:00 |                      |
#      | L2 Supervisor | L2 Investigator       | L2 Awaiting Information | Today 20:00:00 |                      |
#      | L2 Supervisor | L2 Investigator       | L2 Information Received | Today 20:00:00 |                      |
#      | L2 Supervisor | L2 Investigator       | L2 Review Requested     | Today 20:00:00 |                      |
#      | L2 Supervisor | L3 Fraud Investigator | L3 Pending              | Today 20:00:00 |                      |
#      | L2 Supervisor | L3 Fraud Investigator | L3 Awaiting Information | Today 20:00:00 |                      |
#      | L3 Supervisor | L3 Fraud Investigator | L3 Information Received | Today 20:00:00 |                      |
#      | L3 Supervisor | L3 Fraud Investigator | L3 Awaiting Advice      | Today 20:00:00 |                      |
#      | L3 Supervisor | L3 Fraud Investigator | L3 Advice Received      | Today 20:00:00 |                      |
#      | L3 Supervisor | L3 Fraud Investigator | L3 Review Requested     | Today 20:00:00 |                      |

  @Tasks
  @HomePage
  @draft
    #jak sprawdzic czy user jest w tej samej org unit?
  Scenario Outline: As a <User> I want to see tasks in status "To Do" created on alerts in status <Status> delegated by me to <User2> (who is in the same org unit) on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that I can see task with description "Delegated Task" assigned to <User2> in alert status <Status> and task status To Do on Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User          | User2                 | Status                  | Label    |
      | L2 Supervisor | L2 Investigator       | L2 Pending              | L2 Tasks |
      | L2 Supervisor | L2 Investigator       | L2 Awaiting Information | L2 Tasks |
      | L2 Supervisor | L2 Investigator       | L2 Information Received | L2 Tasks |
      | L2 Supervisor | L2 Investigator       | L2 Review Requested     | L2 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Pending              | L3 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Awaiting Information | L3 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Information Received | L3 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Awaiting Advice      | L3 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Advice Received      | L3 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Review Requested     | L3 Tasks |

  @helper
  Scenario Outline: As a <User> I change status of a task from To Do to Done
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click button with label: "My Tasks"
    And I set status of all listed tasks from To Do to Done on My Tasks screen
    And I am on Main Menu
    And I log out
    Examples:                 # column below might be not needed
      | User                  | Status                  |
      | L2 Investigator       | L2 Pending              |
      | L2 Investigator       | L2 Awaiting Information |
      | L2 Investigator       | L2 Information Received |
      | L2 Investigator       | L2 Review Requested     |
      | L3 Fraud Investigator | L3 Pending              |
      | L3 Fraud Investigator | L3 Awaiting Information |
      | L3 Fraud Investigator | L3 Information Received |
      | L3 Fraud Investigator | L3 Awaiting Advice      |
      | L3 Fraud Investigator | L3 Advice Received      |
      | L3 Fraud Investigator | L3 Review Requested     |

  @Tasks
  @negative
  @HomePage
  Scenario Outline: As a <User> I don't want to see tasks in status other than "To Do" created on alerts in status <Status> delegated by me to <User2> on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that I cannot see task with description "Delegated Task" assigned to <User2> in alert status <Status> and task status other than To Do on Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User          | User2                 | Status                  | Label    |
      | L2 Supervisor | L2 Investigator       | L2 Pending              | L2 Tasks |
      | L2 Supervisor | L2 Investigator       | L2 Awaiting Information | L2 Tasks |
      | L2 Supervisor | L2 Investigator       | L2 Information Received | L2 Tasks |
      | L2 Supervisor | L2 Investigator       | L2 Review Requested     | L2 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Pending              | L3 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Awaiting Information | L3 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Information Received | L3 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Awaiting Advice      | L3 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Advice Received      | L3 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Review Requested     | L3 Tasks |

  @Tasks
  @helper
  @draft
  Scenario Outline: As a "<User>" I create a task
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on "My Tasks" button from toolbar on Home Page screen
    Then I assert that screen ID of the page contains: "Task_DailyView"
    When I click on New Task button on My Tasks Daily View screen
    And I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | Task            |
      | Due Date Time | <Date and time> |
      | Reminder      | <Reminder time> |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User  | Date and time  | Reminder time |
      | admin | Today 20:00:00 | 15 minutes    |
#      | L2 Supervisor | Today 20:00:00 | 15 minutes    |
#      | L2 Supervisor | Today 20:00:00 | 15 minutes    |
#      | L2 Supervisor | Today 20:00:00 | 15 minutes    |
#      | L2 Supervisor | Today 20:00:00 | 15 minutes    |
#      | L2 Supervisor | Today 20:00:00 | 15 minutes    |
#      | L2 Supervisor | Today 20:00:00 | 15 minutes    |
#      | L3 Supervisor | Today 20:00:00 | 15 minutes    |
#      | L3 Supervisor | Today 20:00:00 | 15 minutes    |
#      | L3 Supervisor | Today 20:00:00 | 15 minutes    |
#      | L3 Supervisor | Today 20:00:00 | 15 minutes    |
#      | L3 Supervisor | Today 20:00:00 | 15 minutes    |
#      | L3 Supervisor | Today 20:00:00 | 15 minutes    |

  @Tasks
  @HomePage
  @draft
  Scenario Outline: As a "<User>" I want to see only 5 tasks delegated to me in status "To Do" on my Home Page (My Work -> Home) in tab with label "Earliest Tasks due today"
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "Earliest Tasks due today"
    Then I assert that amount of listed tasks is equal to five on Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User  |
      | admin |
#      | L2 Supervisor |
#      | L3 Supervisor |

  @Tasks
  @negative
  @draft
  Scenario Outline: As a <User> I should not be able to see My Tasks button on toolbar on Group Work -> All Alerts page
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that toolbar does not contain My Tasks button on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User            |
      | L1 Investigator |
      | L1 Supervisor   |
      | L1 Trainee      |

  @helper
  @Tasks
  @draft
  Scenario Outline: As a <User> I want to create task not connected to any entities like alerts, cases, etc.
    When I log into NetReveal as "<User>"
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | SEPA       |
    And I open the first not locked alert from the search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "XXX"
    When I click button with label: "<any>"
    And I am on Main Menu
    And I log out
    Examples:
      | User          |
      | L2 Supervisor |
      | L2 Supervisor |
      | L2 Supervisor |
      | L2 Supervisor |
      | L2 Supervisor |
      | L3 Supervisor |
      | L3 Supervisor |
      | L3 Supervisor |
      | L3 Supervisor |
      | L3 Supervisor |

  @Tasks
  @HomePage
  @draft
  Scenario Outline: As a <User> I want to see tasks in status "To Do" not associated with any entity (like alert, case) delegated by me to <User2> (who is in the same org unit) on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that tasks in status To Do delegated to "<User2>" are present in tab with label "<Label>" on My Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User          | User2                 | Label    |
      | L2 Supervisor | L2 Investigator       | L2 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Tasks |

  @helper
  @Tasks
  @draft
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click button with label: "My Tasks"
    And I set status of all listed tasks from To Do to Done on My Tasks screen
    And I am on Main Menu
    And I log out

  @Tasks
  @HomePage
  @negative
  @draft
  Scenario Outline: As a <User> I don't want to see tasks in status other than "To Do" not associated with any entity (like alert, case) delegated by me to <User2> (who is in the same org unit) on my Home Page (My Work -> Home) in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that tasks in status other than To Do delegated to "<User2>" are not present in tab with label "<Label>" on My Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User          | User2                 | Label    |
      | L2 Supervisor | L2 Investigator       | L2 Tasks |
      | L3 Supervisor | L3 Fraud Investigator | L3 Tasks |

  @helper
  @Tasks
  @draft
  Scenario Outline: As a "<User>" I create a task on alert in status <Status> and delegate it to <User2>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | Created Between (From) | 01/01/2000 |
#      | Type/Sub-Type          | SEPA       |
      | Type/Sub-Type          | WML        |
      | Active/Inactive        | Active     |
      | Status                 | <Status>   |
    And I open the first not locked alert from the search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "XXX"
#    When I click button with label: "New Task"
    And I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | Delegated task  |
      | Due Date Time | <Date and time> |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I open details of first task with description "Delegated task" on My Tasks screen
    And I click button with label: "Delegate To"
    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I select "<Credentials>" from search results list in Matching Users section on EIM Search User screen
    And I am on Main Menu
    And I log out
    Examples:
      | User  | User2 | Status     | Date and time  | Credentials          |
      | admin | admin | L2 Pending | Today 20:00:00 | admin_at lastname_at |
#      | L2 Supervisor | L2 Investigator       | L2 Pending              | Today 20:00:00 |                      |
#      | L2 Supervisor | L2 Investigator       | L2 Pending              | Today 20:00:00 |                      |
#      | L2 Supervisor | L2 Investigator       | L2 Pending              | Today 20:00:00 |                      |
#      | L2 Supervisor | L2 Investigator       | L2 Pending              | Today 20:00:00 |                      |
#      | L2 Supervisor | L2 Investigator       | L2 Pending              | Today 20:00:00 |                      |
#      | L2 Supervisor | L2 Investigator       | L2 Pending              | Today 20:00:00 |                      |
#      | L2 Supervisor | L3 Fraud Investigator | L3 Pending              | Today 20:00:00 |                      |
#      | L2 Supervisor | L3 Fraud Investigator | L3 Pending              | Today 20:00:00 |                      |
#      | L2 Supervisor | L3 Fraud Investigator | L3 Pending              | Today 20:00:00 |                      |
#      | L2 Supervisor | L3 Fraud Investigator | L3 Pending              | Today 20:00:00 |                      |
#      | L2 Supervisor | L3 Fraud Investigator | L3 Pending              | Today 20:00:00 |                      |
#      | L2 Supervisor | L3 Fraud Investigator | L3 Pending              | Today 20:00:00 |                      |

  @Tasks
  @HomePage
  Scenario Outline: As a <User> I want to see more than 5 (final number of max rows displayed is not set yet) tasks delegated by me in status "To Do" on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that the title of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that amount of listed tasks is greater than five on Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User          | Label    |
      | L2 Supervisor | L2 Tasks |
      | L3 Supervisor | L3 Tasks |

    ############# NOTIFICATIONS ###############

  @Notifications
  @draft
  Scenario Outline: As a <User> I want to be able to send notification connected to SEPA alert by clicking on 'Send notification' mass action button on Group Work->All Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Active     |
      | Type/Sub-Type          | SEPA       |
      | Status                 | L2 Pending |
    And I select "1" unlocked alerts on All Alerts screen
    And I click on "Send notification" mass action button on All Alerts screen
    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I select "<Credentials>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that screen ID of the page contains: "Notification_New"
    When I enter "test for sending notifications using mass action button" in notification field and click Send button on EIM Notifications New screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "My Work->My Notifications->Sent Items"
    Then I assert that sent notification contains "test for sending notifications using mass action button" text on Sent Notifications screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                     | Credentials          |
      | L2 Investigator          | admin_at lastname_at |
      | L2 Supervisor            | admin_at lastname_at |
      | L2 Trainee               | admin_at lastname_at |
      | L3 Sanction Investigator | admin_at lastname_at |
      | L3 Fraud Investigator    | admin_at lastname_at |
      | L3 Supervisor            | admin_at lastname_at |
      | L3 Sanction Trainee      | admin_at lastname_at |
      | L3 Fraud Trainee         | admin_at lastname_at |

  @Notifications
  @negative
  @draft
  Scenario Outline: As a <User> I should not be able to send notification connected to SEPA alert by clicking on 'Send notification' mass action button on Group Work->All Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Active     |
      | Type/Sub-Type          | SEPA       |
      | Status                 | L2 Pending |
    And I select "1" unlocked alerts on All Alerts screen
    And I click on "Send notification" mass action button on All Alerts screen
    Then I assert that workflow action is not completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User            |
      | L1 Investigator |
      | L1 Supervisor   |
      | L1 Trainee      |


  @helper
  @draft
  Scenario Outline: As a "<User>" I create a notification on alert in status <Alert Status> and send it to <Credentials>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | Created Between (From) | 01/01/2000     |
#      | Type/Sub-Type          | SEPA       |
      | Type/Sub-Type          | WML            |
      | Active/Inactive        | Active         |
      | Status                 | <Alert Status> |
    And I open the first not locked alert from the search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "XXX"
    When I click button with label: "Send Notification"
    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I select "<Credentials>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that screen ID of the page contains: "Notification_New"
    When I enter "<Text>" in notification field and click Send button on EIM Notifications New screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User          | Alert Status            | Credentials                       | Text                                 |
      | admin         | L2 Pending              | admin_at lastname_at              | L2 Pending notification              |
      | L2 Supervisor | L2 Pending              | L2 Investigator Credentials       | L2 Pending notification              |
      | L2 Supervisor | L2 Awaiting Information | L2 Investigator Credentials       | L2 Awaiting Information notification |
      | L2 Supervisor | L2 Information Received | L2 Investigator Credentials       | L2 Information Received notification |
      | L2 Supervisor | L2 Review Requested     | L2 Investigator Credentials       | L2 Review Requested notification     |
      | L3 Supervisor | L3 Pending              | L3 Fraud Investigator Credentials | L3 Pending notification              |
      | L3 Supervisor | L3 Awaiting Information | L3 Fraud Investigator Credentials | L3 Awaiting Information notification |
      | L3 Supervisor | L3 Information Received | L3 Fraud Investigator Credentials | L3 Information Received notification |
      | L3 Supervisor | L3 Awaiting Advice      | L3 Fraud Investigator Credentials | L3 Awaiting Advice notification      |
      | L3 Supervisor | L3 Advice Received      | L3 Fraud Investigator Credentials | L3 Advice Received notification      |
      | L3 Supervisor | L3 Review Requested     | L3 Fraud Investigator Credentials | L3 Review Requested notification     |

  @Notifications
  @HomePage
  @draft
  Scenario Outline: As a "<User>" I want to see unread notifications created on alerts on my Home Page in tab with label "<Tab>"
    When I log into NetReveal as "<User>"
    And I open menu item: "My Work->Home"
    And I click on tab with label: "<Tab>"
    Then I assert that content of tab "<Tab>" contains notification with text "<Text>" in status <Notification Status> on my Home Page screen
    And I am on Main Menu
    Examples:
      | User          | Tab              | Notification Status | Text                                 |
      | L2 Supervisor | L2 Notifications | Unread              | L2 Pending notification              |
      | L2 Supervisor | L2 Notifications | Unread              | L2 Awaiting Information notification |
      | L2 Supervisor | L2 Notifications | Unread              | L2 Information Received notification |
      | L2 Supervisor | L2 Notifications | Unread              | L2 Review Requested notification     |
      | L3 Supervisor | L3 Notifications | Unread              | L3 Pending notification              |
      | L3 Supervisor | L3 Notifications | Unread              | L3 Awaiting Information notification |
      | L3 Supervisor | L3 Notifications | Unread              | L3 Information Received notification |
      | L3 Supervisor | L3 Notifications | Unread              | L3 Awaiting Advice notification      |
      | L3 Supervisor | L3 Notifications | Unread              | L3 Advice Received notification      |
      | L3 Supervisor | L3 Notifications | Unread              | L3 Review Requested notification     |

  @helper
  @draft
  Scenario Outline: As a "<User>" I open my notifications inbox and I read notification with text "<Text>"
    When I log into NetReveal as "<User>"
    And I open menu item: "My Work->My Notifications->Inbox"
    And I click on notification with text "<Text>" on My Notifications screen
    Then I assert that status of notification with text "<Text>" is "<Notification Status>"
    And I am on Main Menu
    And I log out
    Examples:
      | User                  | Notification Status | Text                                 |
      | L2 Investigator       | Read                | L2 Pending notification              |
      | L2 Investigator       | Read                | L2 Awaiting Information notification |
      | L2 Investigator       | Read                | L2 Information Received notification |
      | L2 Investigator       | Read                | L2 Review Requested notification     |
      | L3 Fraud Investigator | Read                | L3 Pending notification              |
      | L3 Fraud Investigator | Read                | L3 Awaiting Information notification |
      | L3 Fraud Investigator | Read                | L3 Information Received notification |
      | L3 Fraud Investigator | Read                | L3 Awaiting Advice notification      |
      | L3 Fraud Investigator | Read                | L3 Advice Received notification      |
      | L3 Fraud Investigator | Read                | L3 Review Requested notification     |


    # może trzeba będzie połączyć powyższego helpera z tym scenariuszem,
    # aby uniknąć błędów na raporcie spowodowanych wykonywaniem się testów na wielu instancjach na raz
  @Notifications
  @HomePage
  @draft
  Scenario Outline: As a <User> I want to see read notifications created on alerts in status <Status> delegated by me to <User2> (who is in the same org unit) on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that the title of the page contains: "HomePage"
    When I click on tab with label: "<Tab>"
    Then I assert that content of tab "<Tab>" contains notification with text "<Text>" in status <Notification Status> on my Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User          | Tab              | Notification Status | Text                                 |
      | L2 Supervisor | L2 Notifications | Read                | L2 Pending notification              |
      | L2 Supervisor | L2 Notifications | Read                | L2 Awaiting Information notification |
      | L2 Supervisor | L2 Notifications | Read                | L2 Information Received notification |
      | L2 Supervisor | L2 Notifications | Read                | L2 Review Requested notification     |
      | L3 Supervisor | L3 Notifications | Read                | L3 Pending notification              |
      | L3 Supervisor | L3 Notifications | Read                | L3 Awaiting Information notification |
      | L3 Supervisor | L3 Notifications | Read                | L3 Information Received notification |
      | L3 Supervisor | L3 Notifications | Read                | L3 Awaiting Advice notification      |
      | L3 Supervisor | L3 Notifications | Read                | L3 Advice Received notification      |
  
    
    #sprawdzic jeszcze czy Supervisor moze tworzyc notyfikacje na alercie i czy beda one przenoszone do zakladki z kolumny Label
    #po delegowaniu taska - manualnie na razie i/lub dopytać czy tak ma to wyglądać

  @Notifications
  @HomePage
  @draft
  Scenario Outline: As a <User> I do not want to see deleted notifications created on alerts with status <Alert Status> that were sent to <User2> on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User2>"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    Then I assert that the title of the page contains: "MyNotifications"
    When I select all notifications and click on "Delete" mass action button on My Notifications screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I log out
    And I log into NetReveal as "<User>"
    Then I assert that the title of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that I do not see any notifications displayed on tab with label "<Label>" on my Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User          | User2                 | Label            |
      | L2 Supervisor | L2 Investigator       | L2 Notifications |
      | L3 Supervisor | L3 Fraud Investigator | L3 Notifications |


  @Notifications
  @HomePage
  @draft
  Scenario Outline: As a <User> I want to see notifications restored from My Work->My Notifications->Deleted Items by <User2>
    When I log into NetReveal as "<User>"
    Then I assert that the title of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that I do not see any notifications displayed on tab with label "<Label>" on my Home Page screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "<User2>"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Deleted Items"
    Then I assert that the title of the page contains: "Notification_Deleted"
    When I select all deleted notifications and click on button with label "Undelete" on Deleted Notifications screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I log out
    And I log into NetReveal as "<User>"
    Then I assert that the title of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that I can see at least one notification in tab with label "<Label>" on my Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User          | User2                 | Label            |
      | L2 Supervisor | L2 Investigator       | L2 Notifications |
      | L3 Supervisor | L3 Fraud Investigator | L3 Notifications |


  @helper
  @draft
  Scenario Outline: As a "<User>" I create a notification on alert in status <Alert Status> and send it to <Credentials>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | Created Between (From) | 01/01/2000     |
#      | Type/Sub-Type          | SEPA       |
      | Type/Sub-Type          | WML            |
      | Active/Inactive        | Active         |
      | Status                 | <Alert Status> |
    And I open the first not locked alert from the search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "XXX"
    When I click button with label: "Send Notification"
    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I select "<Credentials>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that screen ID of the page contains: "Notification_New"
    When I enter "<Text>" in notification field and click Send button on EIM Notifications New screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User          | Alert Status | Credentials                       | Text                    |
      | L2 Supervisor | L2 Pending   | L2 Investigator Credentials       | L2 Pending notification |
      | L2 Supervisor | L2 Pending   | L2 Investigator Credentials       | L2 Pending notification |
      | L2 Supervisor | L2 Pending   | L2 Investigator Credentials       | L2 Pending notification |
      | L2 Supervisor | L2 Pending   | L2 Investigator Credentials       | L2 Pending notification |
      | L2 Supervisor | L2 Pending   | L2 Investigator Credentials       | L2 Pending notification |
      | L2 Supervisor | L2 Pending   | L2 Investigator Credentials       | L2 Pending notification |
      | L3 Supervisor | L3 Pending   | L3 Fraud Investigator Credentials | L3 Pending notification |
      | L3 Supervisor | L3 Pending   | L3 Fraud Investigator Credentials | L3 Pending notification |
      | L3 Supervisor | L3 Pending   | L3 Fraud Investigator Credentials | L3 Pending notification |
      | L3 Supervisor | L3 Pending   | L3 Fraud Investigator Credentials | L3 Pending notification |
      | L3 Supervisor | L3 Pending   | L3 Fraud Investigator Credentials | L3 Pending notification |
      | L3 Supervisor | L3 Pending   | L3 Fraud Investigator Credentials | L3 Pending notification |

  @Notifications
  @HomePage
  @draft
  Scenario Outline: As a <User> I want to see more than 5 (final number of max rows displayed is not set yet) notifications on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that the title of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that amount of listed notifications is greater than five on Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User          | Label            |
      | L2 Supervisor | L2 Notifications |
      | L3 Supervisor | L3 Notifications |

  @Notifications
  @draft
  @negative
  Scenario Outline: As a <User> I should not be able to see My Notifications button on toolbar on Group Work -> All Alerts page
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I don't see "My Notifications" button in Toolbar section on All Alerts screen
    And I am on Main Menu
    And I log out
    Examples:
      | User            |
      | L1 Investigator |
      | L1 Supervisor   |
      | L1 Trainee      |

   ############ NOTIFICATIONS REGRESSION TESTS #################################
  @Notifications
  @helper
  @draft
  Scenario Outline: As a "<User>" I send notifications to myself
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on "My Notifications" button from toolbar on Home Page screen
    Then I assert that screen ID of the page contains: "MyNotifications"
    When I click on "Send Notification" button on My Notifications screen
    Then I assert that screen ID of the page contains: "SelectUserGroup"
    When I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I choose first matched user on EIM Search User screen
    Then I assert that screen ID of the page contains: "Notification_New"
    When I enter "text" in notification field and click Send button on EIM Notifications New screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User  | Credentials    |
      | admin | admin lastname |
#      | L2 Supervisor |
#      | L2 Supervisor |
#      | L2 Supervisor |
#      | L2 Supervisor |
#      | L2 Supervisor |
#      | L2 Supervisor |
#      | L3 Supervisor |
#      | L3 Supervisor |
#      | L3 Supervisor |
#      | L3 Supervisor |
#      | L3 Supervisor |
#      | L3 Supervisor |

  @Notifications
  @HomePage
  @draft
  Scenario Outline: As a <User> I should see maximum of 5 notifications on my Home Page in tab with label Latest Notifications
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    And I assert that amount of listed notifications is equal to five on Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User          |
      | L2 Supervisor |
      | L3 Supervisor |

  @Notifications
  @HomePage
  @draft
  Scenario: As a L3 Supervisor I want to see asterisk icon on toolbar panel next to My Notifications button on my Home Page when I send notification to myself
#    When I log into NetReveal as "L3 Supervisor"
    When I log into NetReveal as "admin"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on "My Notifications" button from toolbar on Home Page screen
    Then I assert that screen ID of the page contains: "MyNotifications"
    When I click on "Send Notification" button on My Notifications screen
    Then I assert that screen ID of the page contains: "SelectUserGroup"
#    When I search for "L3 Supervisor Credentials" Name in Find User section on EIM Search User screen
    When I search for "admin lastname" Name in Find User section on EIM Search User screen
    And I choose first matched user on EIM Search User screen
    Then I assert that screen ID of the page contains: "Notification_New"
    When I enter "text" in notification field and click Send button on EIM Notifications New screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I assert that I see button with label: "My Notifications *"
    And I am on Main Menu
    And I log out

  @Notifications
  @draft
  Scenario: As a L3 Supervisor I want to receive reminder in form of notification sent by system for task I created
    #    When I log into NetReveal as "L3 Supervisor"
    When I log into NetReveal as "admin"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on "My Tasks" button from toolbar on Home Page screen
    Then I assert that screen ID of the page contains: "Task_DailyView"
    When I click on New Task button on My Tasks Daily View screen
    #User should have timezone set to Poland, 1:0 GMT
    And I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | Reminder test 15 minutes |
      | Due Date Time | Today 14:15:00           |
      | Reminder      | 15 minutes               |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I remove notifications with title "Reminder test 15 minutes" if there are any on My Notifications screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    When I wait here for: "120" seconds
#    And I refresh page
#    Then I assert that there is notification with title "Reminder test 15 minutes" on My Notifications screen
    And I am on Main Menu
    And I log out
    