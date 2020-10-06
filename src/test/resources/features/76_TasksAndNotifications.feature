#mvn clean verify -Dtags="@76-15-h-negative" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0732 -Dheadless=true -Dresolution=1920x1080
#mvn clean verify -Dtags="@YY-6" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247 -Dheadless=true -Dthreads=2
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@XX-11" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@TasksAndNotifications
@AlertDetailsScreen
@EBE000320-1953
@EBE000320-1625
@ignore
@NetReveal
@P2

Feature: 76 Tasks and notifications new features

  Background:
    Given I open NetReveal Environment

  @76-1
  @Tasks
  @Positive
  @Sepa
  Scenario Outline: As a <User> I want to be able to create task connected to alert by clicking on 'New Task' button on SEPA Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Organization Unit      | Nordea Bank Poland     |
    And I save first alert ID on All Alerts screen
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I click button with label New Task in All Matches section on Alert Details screen
    Then I assert that screen ID of the page contains: "Alert_CreateNewTask"
    When I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | new task connected to alert test |
      | Due Date Time | Today 23:59:00                   |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    Then I assert that task with description "new task connected to alert test" is present on My Tasks screen
    When I open details of first task with description "new task connected to alert test" on My Tasks screen
    And I click on tab with label: "Linked To Alert(s)"
    Then I assert that column Alert Identifier contains saved alert ID on Task Details screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                                | Status     |
      | qa_tasks_l2_investigator_1          | L2 Pending |
      | qa_tasks_l2_supervisor_1            | L2 Pending |
      | qa_tasks_l2_trainee_1               | L2 Pending |
      | qa_tasks_l3_sanction_investigator_1 | L3 Pending |
      | qa_tasks_l3_fraud_investigator_1    | L3 Pending |
      | qa_tasks_l3_supervisor_1            | L3 Pending |
      | qa_tasks_l3_sanction_trainee_1      | L3 Pending |
      | qa_tasks_l3_fraud_trainee_1         | L3 Pending |

  @76-2
  @Tasks
  @Negative
  @Sepa
  Scenario Outline: As a <User> I should not see 'New Task' button on SEPA Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Active/Inactive        | Active                 |
      | Organization Unit      | Nordea Bank Poland     |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    Then I assert that button with label "New Task" is not present on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                       |
      | qa_tasks_l1_investigator_2 |
      | qa_tasks_l1_supervisor_2   |
      | qa_tasks_l1_trainee_2      |

  @76-3-h
  @Tasks
  @helper
  Scenario Outline: As a "<User>" I create a task on alert in status <Status> and delegate it to <Credentials>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Active/Inactive        | Active                 |
      | Organization Unit      | <Org Unit>             |
      | Status                 | <Status>               |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I click button with label New Task in All Matches section on Alert Details screen
    Then I assert that screen ID of the page contains: "Alert_CreateNewTask"
    When I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | <Description>   |
      | Due Date Time | <Date and time> |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I open details of first task with description "<Description>" on My Tasks screen
    And I click button with label: "Delegate To"
    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I select "<Credentials 2>" from search results list in Matching Users section on EIM Search User screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                        | Status                  | Date and time  | Credentials                      | Credentials 2                       | Description                                 | Org Unit              |
      | qa_tasks_l2_supervisor_3_pl | L2 Pending              | Today 23:59:00 | qa_tasks_l2 investigator_3_pl    | qa_tasks_l2 investigator_3_pl       | Delegated task 1 PL L2 Pending              | Nordea Bank Poland    |
      | qa_tasks_l2_supervisor_3_pl | L2 Awaiting Information | Today 23:59:00 | qa_ta%l2 investigator_3_pl       | qa_tasks_l2 investigator_3_pl       | Delegated task 2 PL L2 Awaiting Information | Nordea Bank Poland    |
      | qa_tasks_l2_supervisor_3_pl | L2 Information Received | Today 23:59:00 | qa_ta%l2 investigator_3_pl       | qa_tasks_l2 investigator_3_pl       | Delegated task 3 PL L2 Information Received | Nordea Bank Poland    |
      | qa_tasks_l2_supervisor_3_pl | L2 Review Requested     | Today 23:59:00 | qa_ta%l2 investigator_3_pl       | qa_tasks_l2 investigator_3_pl       | Delegated task 4 PL L2 Review Requested     | Nordea Bank Poland    |
      | qa_tasks_l3_supervisor_3_pl | L3 Pending              | Today 23:59:00 | qa_ta%l3 fraud_investigator_3_pl | qa_tasks_l3 fraud_investigator_3_pl | Delegated task 5 PL L3 Pending              | Nordea Bank Poland    |
      | qa_tasks_l3_supervisor_3_pl | L3 Awaiting Information | Today 23:59:00 | qa_ta%l3 fraud_investigator_3_pl | qa_tasks_l3 fraud_investigator_3_pl | Delegated task 6 PL L3 Awaiting Information | Nordea Bank Poland    |
      | qa_tasks_l3_supervisor_3_pl | L3 Information Received | Today 23:59:00 | qa_ta%l3 fraud_investigator_3_pl | qa_tasks_l3 fraud_investigator_3_pl | Delegated task 7 PL L3 Information Received | Nordea Bank Poland    |
      | qa_tasks_l3_supervisor_3_pl | L3 Awaiting Advice      | Today 23:59:00 | qa_ta%l3 fraud_investigator_3_pl | qa_tasks_l3 fraud_investigator_3_pl | Delegated task 8 PL L3 Awaiting Advice      | Nordea Bank Poland    |
      | qa_tasks_l3_supervisor_3_pl | L3 Advice Received      | Today 23:59:00 | qa_ta%l3 fraud_investigator_3_pl | qa_tasks_l3 fraud_investigator_3_pl | Delegated task 9 PL L3 Advice Received      | Nordea Bank Poland    |
      | qa_tasks_l3_supervisor_3_pl | L3 Review Requested     | Today 23:59:00 | qa_ta%l3 fraud_investigator_3_pl | qa_tasks_l3 fraud_investigator_3_pl | Delegated task 10 PL L3 Review Requested    | Nordea Bank Poland    |
      | qa_tasks_l2_supervisor_3_se | L2 Pending              | Today 23:59:00 | qa_ta%l2 investigator_3_se       | qa_tasks_l2 investigator_3_se       | Delegated task 1 DE L2 Pending              | Nordea Bank Frankfurt |
      | qa_tasks_l2_supervisor_3_se | L2 Awaiting Information | Today 23:59:00 | qa_ta%l2 investigator_3_se       | qa_tasks_l2 investigator_3_se       | Delegated task 2 DE L2 Awaiting Information | Nordea Bank Frankfurt |
      | qa_tasks_l2_supervisor_3_se | L2 Information Received | Today 23:59:00 | qa_ta%l2 investigator_3_se       | qa_tasks_l2 investigator_3_se       | Delegated task 3 DE L2 Information Received | Nordea Bank Frankfurt |
      | qa_tasks_l2_supervisor_3_se | L2 Review Requested     | Today 23:59:00 | qa_ta%l2 investigator_3_se       | qa_tasks_l2 investigator_3_se       | Delegated task 4 DE L2 Review Requested     | Nordea Bank Frankfurt |
      | qa_tasks_l3_supervisor_3_se | L3 Pending              | Today 23:59:00 | qa_ta%l3 fraud_investigator_3_se | qa_tasks_l3 fraud_investigator_3_se | Delegated task 5 DE L3 Pending              | Nordea Bank Frankfurt |
      | qa_tasks_l3_supervisor_3_se | L3 Awaiting Information | Today 23:59:00 | qa_ta%l3 fraud_investigator_3_se | qa_tasks_l3 fraud_investigator_3_se | Delegated task 6 DE L3 Awaiting Information | Nordea Bank Frankfurt |
      | qa_tasks_l3_supervisor_3_se | L3 Information Received | Today 23:59:00 | qa_ta%l3 fraud_investigator_3_se | qa_tasks_l3 fraud_investigator_3_se | Delegated task 7 DE L3 Information Received | Nordea Bank Frankfurt |
      | qa_tasks_l3_supervisor_3_se | L3 Awaiting Advice      | Today 23:59:00 | qa_ta%l3 fraud_investigator_3_se | qa_tasks_l3 fraud_investigator_3_se | Delegated task 8 DE L3 Awaiting Advice      | Nordea Bank Frankfurt |
      | qa_tasks_l3_supervisor_3_se | L3 Advice Received      | Today 23:59:00 | qa_ta%l3 fraud_investigator_3_se | qa_tasks_l3 fraud_investigator_3_se | Delegated task 9 DE L3 Advice Received      | Nordea Bank Frankfurt |
      | qa_tasks_l3_supervisor_3_se | L3 Review Requested     | Today 23:59:00 | qa_ta%l3 fraud_investigator_3_se | qa_tasks_l3 fraud_investigator_3_se | Delegated task 10 DE L3 Review Requested    | Nordea Bank Frankfurt |

  @76-3
  @Tasks
  @Positive
  @Sepa
  @HomePage
  Scenario Outline: As a <User> I want to see tasks in status "To Do" created on alerts in status <Status> delegated to user in the same org unit on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that tasks with description "<Description PL>" are present on My Home Page screen
    Then I assert that tasks with description "<Description DE>" are not present on My Home Page screen
    When I open details of first task with description "<Description PL>" on My Home Page screen
    And I click on tab with label: "Linked To Alert(s)"
    Then I assert that column Alert Identifier contains at least one linked alert on Tasks Details screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                        | Label    | Description PL                              | Description DE                              |
      | qa_tasks_l2_supervisor_3_pl | L2 Tasks | Delegated task 1 PL L2 Pending              | Delegated task 1 DE L2 Pending              |
      | qa_tasks_l2_supervisor_3_pl | L2 Tasks | Delegated task 2 PL L2 Awaiting Information | Delegated task 2 DE L2 Awaiting Information |
      | qa_tasks_l2_supervisor_3_pl | L2 Tasks | Delegated task 3 PL L2 Information Received | Delegated task 3 DE L2 Information Received |
      | qa_tasks_l2_supervisor_3_pl | L2 Tasks | Delegated task 4 PL L2 Review Requested     | Delegated task 4 DE L2 Review Requested     |
      | qa_tasks_l3_supervisor_3_pl | L3 Tasks | Delegated task 5 PL L3 Pending              | Delegated task 5 DE L3 Pending              |
      | qa_tasks_l3_supervisor_3_pl | L3 Tasks | Delegated task 6 PL L3 Awaiting Information | Delegated task 6 DE L3 Awaiting Information |
      | qa_tasks_l3_supervisor_3_pl | L3 Tasks | Delegated task 7 PL L3 Information Received | Delegated task 7 DE L3 Information Received |
      | qa_tasks_l3_supervisor_3_pl | L3 Tasks | Delegated task 8 PL L3 Awaiting Advice      | Delegated task 8 DE L3 Awaiting Advice      |
      | qa_tasks_l3_supervisor_3_pl | L3 Tasks | Delegated task 9 PL L3 Advice Received      | Delegated task 9 DE L3 Advice Received      |
      | qa_tasks_l3_supervisor_3_pl | L3 Tasks | Delegated task 10 PL L3 Review Requested    | Delegated task 10 DE L3 Review Requested    |

  @76-4-h
  @Tasks
  @helper
  Scenario Outline: As a <User> I change status of a task from To Do to Done
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click button with label: "My Tasks"
    And I set status of all listed tasks from To Do to Done on My Tasks screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                                |
      | qa_tasks_l2_investigator_3_pl       |
      | qa_tasks_l3_fraud_investigator_3_pl |

  @76-4
  @Tasks
  @negative
  @HomePage
  @Sepa
  Scenario Outline: As a <User> I don't want to see tasks from different org unit in status other than "To Do" created on alerts in status <Status> delegated by user from different org unit on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that tasks with description "<Description>" are not present on My Home Page screen
    And I go to details of each listed task and I assert that it has status To Do on My Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                        | Label    | Description    |
      | qa_tasks_l2_supervisor_3_pl | L2 Tasks | Delegated task |
      | qa_tasks_l3_supervisor_3_pl | L3 Tasks | Delegated task |

  @76-5-h
  @Tasks
  @helper
  Scenario Outline: As a "<User>" I create a task
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on "My Tasks" button from toolbar on Home Page screen
    Then I assert that screen ID of the page contains: "Task_DailyView"
    When I click on New Task button on My Tasks Daily View screen
    And I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | <Description>   |
      | Due Date Time | <Date and time> |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                     | Date and time  | Description |
      | qa_tasks_l2_supervisor_4 | Today 23:59:00 | Task L2_1   |
      | qa_tasks_l2_supervisor_4 | Today 23:59:00 | Task L2_2   |
      | qa_tasks_l2_supervisor_4 | Today 23:59:00 | Task L2_3   |
      | qa_tasks_l2_supervisor_4 | Today 23:59:00 | Task L2_4   |
      | qa_tasks_l2_supervisor_4 | Today 23:59:00 | Task L2_5   |
      | qa_tasks_l2_supervisor_4 | Today 23:59:00 | Task L2_6   |
      | qa_tasks_l3_supervisor_4 | Today 23:59:00 | Task L3_1   |
      | qa_tasks_l3_supervisor_4 | Today 23:59:00 | Task L3_2   |
      | qa_tasks_l3_supervisor_4 | Today 23:59:00 | Task L3_3   |
      | qa_tasks_l3_supervisor_4 | Today 23:59:00 | Task L3_4   |
      | qa_tasks_l3_supervisor_4 | Today 23:59:00 | Task L3_5   |
      | qa_tasks_l3_supervisor_4 | Today 23:59:00 | Task L3_6   |

  @76-5
  @Tasks
  @HomePage
  @Positive
  Scenario Outline: As a <User> I want to see only 5 tasks in status "To Do" on my Home Page (My Work -> Home) in tab with label "Earliest Tasks due today"
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "Earliest Tasks due today"
    Then I assert that amount of listed tasks is equal to "5" on Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                     |
      | qa_tasks_l2_supervisor_4 |
      | qa_tasks_l3_supervisor_4 |

  @76-6
  @Tasks
  @Negative
  Scenario Outline: As a <User> I should not be able to see My Tasks button on toolbar on Group Work -> All Alerts page and I should not see menu item
    When I log into NetReveal as "<User>"
    Then I assert that toolbar does not contain My Tasks button on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that toolbar does not contain My Tasks button on Common NetReveal screen
    When I am on Main Menu
    Then I assert that I cannot open menu item: "My Work->My Tasks"
    And I log out
    Examples:
      | User                       |
      | qa_tasks_l1_investigator_5 |
      | qa_tasks_l1_supervisor_5   |
      | qa_tasks_l1_trainee_5      |

  @76-7-h
  @helper
  @Tasks
  Scenario Outline: As a <User> I want to create task not connected to any entities like alerts, cases, etc.
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I click on New Task button on My Tasks Daily View screen
    And I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | <Description>  |
      | Due Date Time | Today 23:59:00 |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I open details of first task with description "<Description>" on My Tasks screen
    And I click button with label: "Delegate To"
    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I select "<Credentials>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                     | Credentials                      | Description                           |
      | qa_tasks_l2_supervisor_6 | qa_tasks_l2 investigator_6       | Task not connected to any entities 1  |
      | qa_tasks_l2_supervisor_6 | qa_tasks_l2 investigator_6       | Task not connected to any entities 2  |
      | qa_tasks_l2_supervisor_6 | qa_tasks_l2 investigator_6       | Task not connected to any entities 3  |
      | qa_tasks_l2_supervisor_6 | qa_tasks_l2 investigator_6       | Task not connected to any entities 4  |
      | qa_tasks_l2_supervisor_6 | qa_tasks_l2 investigator_6       | Task not connected to any entities 5  |
      | qa_tasks_l3_supervisor_6 | qa_tasks_l3 fraud_investigator_6 | Task not connected to any entities 6  |
      | qa_tasks_l3_supervisor_6 | qa_tasks_l3 fraud_investigator_6 | Task not connected to any entities 7  |
      | qa_tasks_l3_supervisor_6 | qa_tasks_l3 fraud_investigator_6 | Task not connected to any entities 8  |
      | qa_tasks_l3_supervisor_6 | qa_tasks_l3 fraud_investigator_6 | Task not connected to any entities 9  |
      | qa_tasks_l3_supervisor_6 | qa_tasks_l3 fraud_investigator_6 | Task not connected to any entities 10 |

  @76-7
  @Tasks
  @HomePage
  @Positive
  Scenario Outline: As a <User> I want to see tasks in status "To Do" not associated with any entity (like alert, case) delegated by me to <User2> (who is in the same org unit) on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that tasks with description "<Description>" are present on My Home Page screen
    And I go to details of each listed task and I assert that it has status To Do on My Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                     | Label    | Description                        |
      | qa_tasks_l2_supervisor_6 | L2 Tasks | Task not connected to any entities |
      | qa_tasks_l3_supervisor_6 | L3 Tasks | Task not connected to any entities |

  @76-8-h
  @helper
  @Tasks
  Scenario Outline: As a <User> I set task from To Do to Done
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click button with label: "My Tasks"
    And I set status of all listed tasks from To Do to Done on My Tasks screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I assert that tasks with status "To Do" are not present on My Tasks screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                             |
      | qa_tasks_l2_investigator_6       |
      | qa_tasks_l3_fraud_investigator_6 |

  @76-8
  @Tasks
  @HomePage
  @negative
  Scenario Outline: As a <User> I don't want to see tasks in status other than "To Do" not associated with any entity (like alert, case) delegated by me to <User2> (who is in the same org unit) on my Home Page (My Work -> Home) in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that tasks with description "<Description>" are not present on My Home Page screen
    And I go to details of each listed task and I assert that it has status To Do on My Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                     | Label    | Description                        |
      | qa_tasks_l2_supervisor_6 | L2 Tasks | Task not connected to any entities |
      | qa_tasks_l3_supervisor_6 | L3 Tasks | Task not connected to any entities |

  @76-9-h
  @helper
  @Tasks
  Scenario Outline: As a <User> I want to create task not connected to any entities like alerts, cases, etc.
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I click on New Task button on My Tasks Daily View screen
    And I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | <Description>  |
      | Due Date Time | Today 23:59:00 |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I open details of first task with description "<Description>" on My Tasks screen
    And I click button with label: "Delegate To"
    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I select "<Credentials>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                     | Credentials                      | Description |
      | qa_tasks_l2_supervisor_7 | qa_tasks_l2 investigator_7       | New Task 1  |
      | qa_tasks_l2_supervisor_7 | qa_tasks_l2 investigator_7       | New Task 2  |
      | qa_tasks_l2_supervisor_7 | qa_tasks_l2 investigator_7       | New Task 3  |
      | qa_tasks_l2_supervisor_7 | qa_tasks_l2 investigator_7       | New Task 4  |
      | qa_tasks_l2_supervisor_7 | qa_tasks_l2 investigator_7       | New Task 5  |
      | qa_tasks_l2_supervisor_7 | qa_tasks_l2 investigator_7       | New Task 6  |
      | qa_tasks_l3_supervisor_7 | qa_tasks_l3 fraud_investigator_7 | New Task 7  |
      | qa_tasks_l3_supervisor_7 | qa_tasks_l3 fraud_investigator_7 | New Task 8  |
      | qa_tasks_l3_supervisor_7 | qa_tasks_l3 fraud_investigator_7 | New Task 9  |
      | qa_tasks_l3_supervisor_7 | qa_tasks_l3 fraud_investigator_7 | New Task 10 |
      | qa_tasks_l3_supervisor_7 | qa_tasks_l3 fraud_investigator_7 | New Task 11 |
      | qa_tasks_l3_supervisor_7 | qa_tasks_l3 fraud_investigator_7 | New Task 12 |

  @76-9
  @Tasks
  @HomePage
  @Positive
  Scenario Outline: As a <User> I want to see more than 5 tasks delegated by me in status "To Do" on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that amount of listed tasks is greater than "5" on Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                     | Label    |
      | qa_tasks_l2_supervisor_7 | L2 Tasks |
      | qa_tasks_l3_supervisor_7 | L3 Tasks |

  @76-10
  @Tasks
  @Positive
  @Reminders
  Scenario: As a L3 Supervisor I want to receive reminder in form of notification sent by system for task I created
    When I log into NetReveal as "qa_tasks_l3_supervisor_8_pl"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I remove notifications with title "Reminder test 15 minutes" if there are any on My Notifications screen
    And I am on Main Menu
    And I open menu item: "Home Page"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on "My Tasks" button from toolbar on Home Page screen
    Then I assert that screen ID of the page contains: "Task_DailyView"
    When I click on New Task button on My Tasks Daily View screen
    And I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | Reminder test 15 minutes |
      | Due Date Time | Today Now+15m05s         |
      | Reminder      | 15 minutes               |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I wait here for until new minute starts on Common NetReveal screen
    And I refresh page
    Then I assert that there is notification with title "Reminder test 15 minutes" on My Notifications screen
    And I am on Main Menu
    And I log out

  @76-11
  @Notifications
  @Reminders
  @Positive
  Scenario Outline: As a <User> I want to be able to receive reminder notification connected to SEPA alert by creating a reminder for task linked to alert
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I remove notifications with title "<Description>" if there are any on My Notifications screen
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Active/Inactive        | Active                 |
      | Organization Unit      | <Org Unit>             |
      | Status                 | <Status>               |
    And I save first alert ID on All Alerts screen
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I click button with label New Task in All Matches section on Alert Details screen
    Then I assert that screen ID of the page contains: "Alert_CreateNewTask"
    When I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | <Description>   |
      | Due Date Time | <Date and time> |
      | Reminder      | 15 minutes      |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I wait here for until new minute starts on Common NetReveal screen
    And I refresh page
    Then I assert that there is notification with title "<Description>" on My Notifications screen
    And I click on notification with text "<Description>" on My Notifications screen
    Then I assert that screen ID of the page contains: "Notification_Details"
    When I click on tab with label: "Linked to Alert(s)"
    Then I assert that column Alert Identifier contains saved alert ID on Notification Details screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                                        | Status     | Date and time    | Description                               | Org Unit           |
      | qa_notifications_l2_investigator_1          | L2 Pending | Today Now+15m10s | Task with reminder - notification test 1b | Nordea Bank Poland |
      | qa_notifications_l2_supervisor_1            | L2 Pending | Today Now+15m10s | Task with reminder - notification test 2b | Nordea Bank Poland |
      | qa_notifications_l2_trainee_1               | L2 Pending | Today Now+15m10s | Task with reminder - notification test 3b | Nordea Bank Poland |
      | qa_notifications_l3_sanction_investigator_1 | L2 Pending | Today Now+15m10s | Task with reminder - notification test 4b | Nordea Bank Poland |
      | qa_notifications_l3_fraud_investigator_1    | L2 Pending | Today Now+15m10s | Task with reminder - notification test 5b | Nordea Bank Poland |
      | qa_notifications_l3_supervisor_1            | L2 Pending | Today Now+15m10s | Task with reminder - notification test 6b | Nordea Bank Poland |
      | qa_notifications_l3_sanction_trainee_1      | L2 Pending | Today Now+15m10s | Task with reminder - notification test 7b | Nordea Bank Poland |
      | qa_notifications_l3_fraud_trainee_1         | L2 Pending | Today Now+15m10s | Task with reminder - notification test 8b | Nordea Bank Poland |

  @76-12
  @Notifications
  @negative
  Scenario Outline: As a <User> I should not be able to send notification connected to SEPA alert by clicking on 'Send notification' mass action button on Group Work->All Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    Then I assert that I don't see "Send Notification" button in Matching Alerts section on All Alerts screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                               |
      | qa_notifications_l1_investigator_2 |
      | qa_notifications_l1_supervisor_2   |
      | qa_notifications_l1_trainee_2      |

  @76-13-h
  @Notifications
  @helper
  Scenario Outline: As a "<User>" I create a notification on alert in status <Alert Status> and send it to <Credentials>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Alert Source           | Real Time              |
      | Status                 | <Alert Status>         |
      | Organization Unit      | Nordea Bank Poland     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I click button with label New Task in All Matches section on Alert Details screen
    Then I assert that screen ID of the page contains: "Alert_CreateNewTask"
    When I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | <Description>    |
      | Due Date Time | Today Now+15m10s |
      | Reminder      | 15 minutes       |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I open details of first task with description "<Description>" on My Tasks screen
    And I click button with label: "Delegate To"
    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I select "<Credentials 2>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "Home Page"
    And I click on tab with label: "<Label>"
    And I wait here for until new minute starts on Common NetReveal screen
    And I refresh page
    Then I assert that notification with text "<Description>" is present on my Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                                | Alert Status            | Credentials                      | Credentials 2                               | Description                          | Label            |
      | qa_notifications_l2_supervisor_3_no | L2 Pending              | %tif% l2_investigator_3_no       | qa_notifications l2_investigator_3_no       | L2 Pending notification              | L2 Notifications |
      | qa_notifications_l2_supervisor_3_no | L2 Awaiting Information | %tif% l2_investigator_3_no       | qa_notifications l2_investigator_3_no       | L2 Awaiting Information notification | L2 Notifications |
      | qa_notifications_l2_supervisor_3_no | L2 Information Received | %tif% l2_investigator_3_no       | qa_notifications l2_investigator_3_no       | L2 Information Received notification | L2 Notifications |
      | qa_notifications_l2_supervisor_3_no | L2 Review Requested     | %tif% l2_investigator_3_no       | qa_notifications l2_investigator_3_no       | L2 Review Requested notification     | L2 Notifications |
      | qa_notifications_l3_supervisor_3_no | L3 Pending              | %tif% l3_fraud_investigator_3_no | qa_notifications l3_fraud_investigator_3_no | L3 Pending notification              | L3 Notifications |
      | qa_notifications_l3_supervisor_3_no | L3 Awaiting Information | %tif% l3_fraud_investigator_3_no | qa_notifications l3_fraud_investigator_3_no | L3 Awaiting Information notification | L3 Notifications |
      | qa_notifications_l3_supervisor_3_no | L3 Information Received | %tif% l3_fraud_investigator_3_no | qa_notifications l3_fraud_investigator_3_no | L3 Information Received notification | L3 Notifications |
      | qa_notifications_l3_supervisor_3_no | L3 Awaiting Advice      | %tif% l3_fraud_investigator_3_no | qa_notifications l3_fraud_investigator_3_no | L3 Awaiting Advice notification      | L3 Notifications |
      | qa_notifications_l3_supervisor_3_no | L3 Advice Received      | %tif% l3_fraud_investigator_3_no | qa_notifications l3_fraud_investigator_3_no | L3 Advice Received notification      | L3 Notifications |
      | qa_notifications_l3_supervisor_3_no | L3 Review Requested     | %tif% l3_fraud_investigator_3_no | qa_notifications l3_fraud_investigator_3_no | L3 Review Requested notification     | L3 Notifications |

  @76-13
  @Notifications
  @HomePage
  @Positive
  Scenario Outline: As a "<User>" I want to see unread notifications created on alerts on my Home Page in tab with label "<Tab>"
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And I click on tab with label: "<Tab>"
    Then I assert that notification with text "<Text>" is present on my Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                                | Tab              | Text                                 |
      | qa_notifications_l2_supervisor_3_no | L2 Notifications | L2 Pending notification              |
      | qa_notifications_l2_supervisor_3_no | L2 Notifications | L2 Awaiting Information notification |
      | qa_notifications_l2_supervisor_3_no | L2 Notifications | L2 Information Received notification |
      | qa_notifications_l2_supervisor_3_no | L2 Notifications | L2 Review Requested notification     |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Pending notification              |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Awaiting Information notification |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Information Received notification |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Awaiting Advice notification      |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Advice Received notification      |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Review Requested notification     |

  @76-14-h
  @helper
  Scenario Outline: As a "<User>" I open my notifications inbox and I read notification with text "<Text>"
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I click on notification with text "<Text>" on My Notifications screen
    Then I assert that status of notification with text "<Text>" is "<Notification Status>" on Notification Details screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                                        | Notification Status | Text                                 |
      | qa_notifications_l2_investigator_3_no       | Read                | L2 Pending notification              |
      | qa_notifications_l2_investigator_3_no       | Read                | L2 Awaiting Information notification |
      | qa_notifications_l2_investigator_3_no       | Read                | L2 Information Received notification |
      | qa_notifications_l2_investigator_3_no       | Read                | L2 Review Requested notification     |
      | qa_notifications_l3_fraud_investigator_3_no | Read                | L3 Pending notification              |
      | qa_notifications_l3_fraud_investigator_3_no | Read                | L3 Awaiting Information notification |
      | qa_notifications_l3_fraud_investigator_3_no | Read                | L3 Information Received notification |
      | qa_notifications_l3_fraud_investigator_3_no | Read                | L3 Awaiting Advice notification      |
      | qa_notifications_l3_fraud_investigator_3_no | Read                | L3 Advice Received notification      |
      | qa_notifications_l3_fraud_investigator_3_no | Read                | L3 Review Requested notification     |

  @76-14
  @Notifications
  @HomePage
  @Positive
  Scenario Outline: As a <User> I want to see read notifications created on alerts in various statuses delegated by me to other users (who are in the same org unit) on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Tab>"
    Then I assert that notification with text "<Text>" is present on my Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                                | Tab              | Text                                 |
      | qa_notifications_l2_supervisor_3_no | L2 Notifications | L2 Pending notification              |
      | qa_notifications_l2_supervisor_3_no | L2 Notifications | L2 Awaiting Information notification |
      | qa_notifications_l2_supervisor_3_no | L2 Notifications | L2 Information Received notification |
      | qa_notifications_l2_supervisor_3_no | L2 Notifications | L2 Review Requested notification     |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Pending notification              |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Awaiting Information notification |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Information Received notification |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Awaiting Advice notification      |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Advice Received notification      |

  @76-15-h-negative
  @helper
  @Notifications
  @HomePage
  Scenario Outline: As a "<User>" I create a notification on alert in status <Alert Status> and send it to <Credentials>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Active/Inactive        | Active                 |
      | Status                 | <Alert Status>         |
      | Organization Unit      | Nordea Bank Frankfurt  |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I click button with label New Task in All Matches section on Alert Details screen
    Then I assert that screen ID of the page contains: "Alert_CreateNewTask"
    When I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | <Description>    |
      | Due Date Time | Today Now+15m10s |
      | Reminder      | 15 minutes       |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I open details of first task with description "<Description>" on My Tasks screen
    And I click button with label: "Delegate To"
    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I select "<Credentials 2>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                        | Alert Status            | Credentials                     | Credentials 2                       | Description                                      |
      | qa_tasks_l2_supervisor_3_se | L2 Pending              | %tas%l2_investigator_3_se       | qa_tasks_l2 investigator_3_se       | L2 Pending notification DE                       |
      | qa_tasks_l2_supervisor_3_se | L2 Awaiting Information | %tas%l2_investigator_3_se       | qa_tasks_l2 investigator_3_se       | L2 Awaiting Information notification DE Negative |
      | qa_tasks_l2_supervisor_3_se | L2 Information Received | %tas%l2_investigator_3_se       | qa_tasks_l2 investigator_3_se       | L2 Information Received notification DE Negative |
      | qa_tasks_l2_supervisor_3_se | L2 Review Requested     | %tas%l2_investigator_3_se       | qa_tasks_l2 investigator_3_se       | L2 Review Requested notification DE Negative     |
      | qa_tasks_l3_supervisor_3_se | L3 Pending              | %tas%l3_fraud_investigator_3_se | qa_tasks_l3 fraud_investigator_3_se | L3 Pending notification DE Negative              |
      | qa_tasks_l3_supervisor_3_se | L3 Awaiting Information | %tas%l3_fraud_investigator_3_se | qa_tasks_l3 fraud_investigator_3_se | L3 Awaiting Information notification DE Negative |
      | qa_tasks_l3_supervisor_3_se | L3 Information Received | %tas%l3_fraud_investigator_3_se | qa_tasks_l3 fraud_investigator_3_se | L3 Information Received notification DE Negative |
      | qa_tasks_l3_supervisor_3_se | L3 Awaiting Advice      | %tas%l3_fraud_investigator_3_se | qa_tasks_l3 fraud_investigator_3_se | L3 Awaiting Advice notification DE Negative      |
      | qa_tasks_l3_supervisor_3_se | L3 Advice Received      | %tas%l3_fraud_investigator_3_se | qa_tasks_l3 fraud_investigator_3_se | L3 Advice Received notification DE Negative      |
      | qa_tasks_l3_supervisor_3_se | L3 Review Requested     | %tas%l3_fraud_investigator_3_se | qa_tasks_l3 fraud_investigator_3_se | L3 Review Requested notification DE Negative     |

  @76-15
  @Negative
  @Notifications
  @HomePage
  Scenario Outline: As a <User> I don't want to see notifications created on alerts delegated by me to user (who is in different org unit) on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Tab>"
    Then I assert that notification with text "<Text>" is not present on my Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                                | Tab              | Text                                             |
      | qa_notifications_l2_supervisor_3_no | L2 Notifications | L2 Pending notification DE Negative              |
      | qa_notifications_l2_supervisor_3_no | L2 Notifications | L2 Awaiting Information notification DE Negative |
      | qa_notifications_l2_supervisor_3_no | L2 Notifications | L2 Information Received notification DE Negative |
      | qa_notifications_l2_supervisor_3_no | L2 Notifications | L2 Review Requested notification DE Negative     |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Pending notification DE Negative              |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Awaiting Information notification DE Negative |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Information Received notification DE Negative |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Awaiting Advice notification DE Negative      |
      | qa_notifications_l3_supervisor_3_no | L3 Notifications | L3 Advice Received notification DE Negative      |

  @76-16
  @Notifications
  @HomePage
  @Positive
  Scenario Outline: As a <User> I do not want to see deleted notifications of <User2> on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User2>"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    Then I assert that screen ID of the page contains: "MyNotifications"
    When I select all notifications and click on Delete button on My Notifications screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that I do not see any notifications displayed on my Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                                | User2                                       | Label            |
      | qa_notifications_l2_supervisor_3_no | qa_notifications_l2_investigator_3_no       | L2 Notifications |
      | qa_notifications_l3_supervisor_3_no | qa_notifications_l3_fraud_investigator_3_no | L3 Notifications |

  @76-17
  @Notifications
  @HomePage
  @Positive
  Scenario Outline: As a <User> I want to see notifications restored from My Work->My Notifications->Deleted Items by <User2>
    When I log into NetReveal as "<User2>"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Deleted Items"
    Then I assert that screen ID of the page contains: "Notification_Deleted"
    When I check all deleted notifications and click on button with label "Undelete" on Deleted Notifications screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that I can see at least one notification on my Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                                | User2                                       | Label            |
      | qa_notifications_l2_supervisor_3_no | qa_notifications_l2_investigator_3_no       | L2 Notifications |
      | qa_notifications_l3_supervisor_3_no | qa_notifications_l3_fraud_investigator_3_no | L3 Notifications |

  @76-18-h
  @Notifications
  @helper
  Scenario Outline: As a "<User>" I create a notification on alert in status <Alert Status> and send it to <Credentials>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Type/Sub-Type          | Filtering Transactions |
      | Alert Source           | Real Time              |
      | Active/Inactive        | Active                 |
      | Status                 | <Alert Status>         |
      | Organization Unit      | Nordea Bank Poland     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I click button with label New Task in All Matches section on Alert Details screen
    Then I assert that screen ID of the page contains: "Alert_CreateNewTask"
    When I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | <Description>    |
      | Due Date Time | Today Now+15m10s |
      | Reminder      | 15 minutes       |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I open details of first task with description "<Description>" on My Tasks screen
    And I click button with label: "Delegate To"
    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I select "<Credentials 2>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "Home Page"
    And I click on tab with label: "<Label>"
    And I wait here for until new minute starts on Common NetReveal screen
    And I refresh page
    Then I assert that notification with text "<Description>" is present on my Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                             | Alert Status | Credentials 2                            | Credentials                   | Description                                | Label            |
      | qa_notifications_l2_supervisor_4 | L2 Pending   | qa_notifications l2_investigator_4       | %not% l2_investigator_4       | L2 Pending notification - more than 5 test | L2 Notifications |
      | qa_notifications_l2_supervisor_4 | L2 Pending   | qa_notifications l2_investigator_4       | %not% l2_investigator_4       | L2 Pending notification - more than 5 test | L2 Notifications |
      | qa_notifications_l2_supervisor_4 | L2 Pending   | qa_notifications l2_investigator_4       | %not% l2_investigator_4       | L2 Pending notification - more than 5 test | L2 Notifications |
      | qa_notifications_l2_supervisor_4 | L2 Pending   | qa_notifications l2_investigator_4       | %not% l2_investigator_4       | L2 Pending notification - more than 5 test | L2 Notifications |
      | qa_notifications_l2_supervisor_4 | L2 Pending   | qa_notifications l2_investigator_4       | %not% l2_investigator_4       | L2 Pending notification - more than 5 test | L2 Notifications |
      | qa_notifications_l2_supervisor_4 | L2 Pending   | qa_notifications l2_investigator_4       | %not% l2_investigator_4       | L2 Pending notification - more than 5 test | L2 Notifications |
      | qa_notifications_l3_supervisor_4 | L3 Pending   | qa_notifications l3_fraud_investigator_4 | %not% l3_fraud_investigator_4 | L3 Pending notification - more than 5 test | L3 Notifications |
      | qa_notifications_l3_supervisor_4 | L3 Pending   | qa_notifications l3_fraud_investigator_4 | %not% l3_fraud_investigator_4 | L3 Pending notification - more than 5 test | L3 Notifications |
      | qa_notifications_l3_supervisor_4 | L3 Pending   | qa_notifications l3_fraud_investigator_4 | %not% l3_fraud_investigator_4 | L3 Pending notification - more than 5 test | L3 Notifications |
      | qa_notifications_l3_supervisor_4 | L3 Pending   | qa_notifications l3_fraud_investigator_4 | %not% l3_fraud_investigator_4 | L3 Pending notification - more than 5 test | L3 Notifications |
      | qa_notifications_l3_supervisor_4 | L3 Pending   | qa_notifications l3_fraud_investigator_4 | %not% l3_fraud_investigator_4 | L3 Pending notification - more than 5 test | L3 Notifications |
      | qa_notifications_l3_supervisor_4 | L3 Pending   | qa_notifications l3_fraud_investigator_4 | %not% l3_fraud_investigator_4 | L3 Pending notification - more than 5 test | L3 Notifications |

  @76-18
  @Notifications
  @HomePage
  @Positive
  Scenario Outline: As a <User> I want to see more than 5 notifications on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that amount of listed notifications is greater than "5" on Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                             | Label            |
      | qa_notifications_l2_supervisor_4 | L2 Notifications |
      | qa_notifications_l3_supervisor_4 | L3 Notifications |

  @76-19
  @Notifications
  @Negative
  @AllAlerts
  Scenario Outline: As a <User> I should not be able to see My Notifications button on toolbar on Group Work -> All Alerts page
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I don't see "My Notifications" button in Toolbar section on All Alerts screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                               |
      | qa_notifications_l1_investigator_2 |
      | qa_notifications_l1_supervisor_2   |
      | qa_notifications_l1_trainee_2      |

  @76-20-h
  @Notifications
  @helper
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
    When I enter "test" in notification field and click Send button on EIM Notifications New screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                             | Credentials                      |
      | qa_notifications_l2_supervisor_5 | qa_notifications l2_supervisor_5 |
      | qa_notifications_l2_supervisor_5 | qa_notifications l2_supervisor_5 |
      | qa_notifications_l2_supervisor_5 | qa_notifications l2_supervisor_5 |
      | qa_notifications_l2_supervisor_5 | qa_notifications l2_supervisor_5 |
      | qa_notifications_l2_supervisor_5 | qa_notifications l2_supervisor_5 |
      | qa_notifications_l2_supervisor_5 | qa_notifications l2_supervisor_5 |
      | qa_notifications_l3_supervisor_5 | qa_notifications l3_supervisor_5 |
      | qa_notifications_l3_supervisor_5 | qa_notifications l3_supervisor_5 |
      | qa_notifications_l3_supervisor_5 | qa_notifications l3_supervisor_5 |
      | qa_notifications_l3_supervisor_5 | qa_notifications l3_supervisor_5 |
      | qa_notifications_l3_supervisor_5 | qa_notifications l3_supervisor_5 |
      | qa_notifications_l3_supervisor_5 | qa_notifications l3_supervisor_5 |

  @76-20
  @Notifications
  @HomePage
  @Positive
  Scenario Outline: As a <User> I should see maximum of 5 notifications on my Home Page in tab with label Latest Notifications
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    And I assert that amount of listed notifications is equal to "5" on Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                             |
      | qa_notifications_l2_supervisor_5 |
      | qa_notifications_l3_supervisor_5 |

  @76-21
  @Notifications
  @Positive
  Scenario: As a L3 Supervisor I want to see asterisk icon on toolbar panel next to My Notifications button on my Home Page when I send notification to myself
    When I log into NetReveal as "qa_notifications_l3_supervisor_6"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on "My Notifications" button from toolbar on Home Page screen
    Then I assert that screen ID of the page contains: "MyNotifications"
    When I click on "Send Notification" button on My Notifications screen
    Then I assert that screen ID of the page contains: "SelectUserGroup"
    When I search for "qa_notifications l3_supervisor_6" Name in Find User section on EIM Search User screen
    And I choose first matched user on EIM Search User screen
    Then I assert that screen ID of the page contains: "Notification_New"
    When I enter "asterisk icon test" in notification field and click Send button on EIM Notifications New screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I assert that I see button with label: "My Notifications *"
    And I am on Main Menu
    And I log out

  @76-22
  @EBE000320-2268
  @Tasks
  @Notifications
  @Positive
  @HomePage
  Scenario Outline: As a <User> I should see tabs with label <Label> and <Label 2> on my Home Page screen
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    And I assert that the page contains "<Label>" tab
    And I assert that the page contains "<Label 2>" tab
    And I am on Main Menu
    And I log out
    Examples:
      | User                                | Label    | Label 2          |
      | qa_tasks_l1_investigator_2          | L1 Tasks | L1 Notifications |
      | qa_tasks_l1_trainee_2               | L1 Tasks | L1 Notifications |
      | qa_tasks_l2_investigator_1          | L2 Tasks | L2 Notifications |
      | qa_tasks_l2_trainee_1               | L2 Tasks | L2 Notifications |
      | qa_tasks_l3_sanction_investigator_1 | L3 Tasks | L3 Notifications |
      | qa_tasks_l3_fraud_investigator_1    | L3 Tasks | L3 Notifications |
      | qa_tasks_l3_sanction_trainee_1      | L3 Tasks | L3 Notifications |
      | qa_tasks_l3_fraud_trainee_1         | L3 Tasks | L3 Notifications |

  @76-23
  @EBE000320-2384
  @Notifications
  @Positive
  @HomePage
  Scenario: Check if received notifications are also displayed on Home Page in 'Latest Notifications' tab
    When I log into NetReveal as "qa_tasks_l2_supervisor_3_se"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on "My Notifications" button from toolbar on Home Page screen
    Then I assert that screen ID of the page contains: "MyNotifications"
    When I click on "Send Notification" button on My Notifications screen
    Then I assert that screen ID of the page contains: "SelectUserGroup"
    When I search for "qa_tasks_l2 supervisor_3_se" Name in Find User section on EIM Search User screen
    And I choose first matched user on EIM Search User screen
    Then I assert that screen ID of the page contains: "Notification_New"
    When I enter "test for displaying notifications" in notification field and click Send button on EIM Notifications New screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "My Work->Home"
    And I click on tab with label: "Latest Notifications"
    Then I assert that notification with text "test for displaying notifications" is present on my Home Page screen
    And I am on Main Menu
    And I log out