#mvn clean verify -Dtags="@YY-2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0732 -Dheadless=true -Dthreads=2
#mvn clean verify -Dtags="@YY-2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247 -Dheadless=true -Dthreads=2
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@XX-11" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@TasksAndNotifications
@EBE000320-1953
@EBE000320-1625

Feature: Tasks and notifications new features

  Background:
    Given I open NetReveal Environment

  @XX-1
  @Tasks
  Scenario Outline: As a <User> I want to be able to create task connected to alert by clicking on 'New Task' button on SEPA Alert Details screen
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
      | Organization Unit      | Nordea Bank Poland     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I click button with label New Task in All Matches section on Alert Details screen
    Then I assert that screen ID of the page contains: "Alert_CreateNewTask"
    When I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | New Task test  |
      | Due Date Time | Today 20:00:00 |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                                |
      | qa_tasks_l2_investigator_1          |
      | qa_tasks_l2_supervisor_1            |
      | qa_tasks_l2_trainee_1               |
      | qa_tasks_l3_sanction_investigator_1 |
      | qa_tasks_l3_fraud_investigator_1    |
      | qa_tasks_l3_supervisor_1            |
      | qa_tasks_l3_sanction_trainee_1      |
      | qa_tasks_l3_fraud_trainee_1         |

  @XX-2
  @Tasks
  @negative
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
      | Active/Inactive        | Active                 |
      | Organization Unit      | Nordea Bank Poland     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    Then I assert that button with label "New Task" is not present on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                       |
      | qa_tasks_l1_investigator_2 |
      | qa_tasks_l1_supervisor_2   |
      | qa_tasks_l1_trainee_2      |

  @XX-3-h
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
      | Active/Inactive        | Active                 |
      | Organization Unit      | <Org Unit>             |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list on All Alerts screen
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
    And I select "<Credentials>" from search results list in Matching Users section on EIM Search User screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                        | Status                  | Date and time  | Credentials                         | Description                                 | Org Unit              |
      | qa_tasks_l2_supervisor_3_pl | L2 Pending              | Today 20:00:00 | qa_tasks_l2 investigator_3_pl       | Delegated task 1 PL L2 Pending              | Nordea Bank Poland    |
      | qa_tasks_l2_supervisor_3_pl | L2 Awaiting Information | Today 20:00:00 | qa_tasks_l2 investigator_3_pl       | Delegated task 2 PL L2 Awaiting Information | Nordea Bank Poland    |
      | qa_tasks_l2_supervisor_3_pl | L2 Information Received | Today 20:00:00 | qa_tasks_l2 investigator_3_pl       | Delegated task 3 PL L2 Information Received | Nordea Bank Poland    |
      | qa_tasks_l2_supervisor_3_pl | L2 Review Requested     | Today 20:00:00 | qa_tasks_l2 investigator_3_pl       | Delegated task 4 PL L2 Review Requested     | Nordea Bank Poland    |
      | qa_tasks_l3_supervisor_3_pl | L3 Pending              | Today 20:00:00 | qa_tasks_l3 fraud_investigator_3_pl | Delegated task 5 PL L3 Pending              | Nordea Bank Poland    |
      | qa_tasks_l3_supervisor_3_pl | L3 Awaiting Information | Today 20:00:00 | qa_tasks_l3 fraud_investigator_3_pl | Delegated task 6 PL L3 Awaiting Information | Nordea Bank Poland    |
      | qa_tasks_l3_supervisor_3_pl | L3 Information Received | Today 20:00:00 | qa_tasks_l3 fraud_investigator_3_pl | Delegated task 7 PL L3 Information Received | Nordea Bank Poland    |
      | qa_tasks_l3_supervisor_3_pl | L3 Awaiting Advice      | Today 20:00:00 | qa_tasks_l3 fraud_investigator_3_pl | Delegated task 8 PL L3 Awaiting Advice      | Nordea Bank Poland    |
      | qa_tasks_l3_supervisor_3_pl | L3 Advice Received      | Today 20:00:00 | qa_tasks_l3 fraud_investigator_3_pl | Delegated task 9 PL L3 Advice Received      | Nordea Bank Poland    |
      | qa_tasks_l3_supervisor_3_pl | L3 Review Requested     | Today 20:00:00 | qa_tasks_l3 fraud_investigator_3_pl | Delegated task 10 PL L3 Review Requested    | Nordea Bank Poland    |
      | qa_tasks_l2_supervisor_3_de | L2 Pending              | Today 20:00:00 | qa_tasks_l2 investigator_3_de       | Delegated task 1 DE L2 Pending              | Nordea Bank Frankfurt |
      | qa_tasks_l2_supervisor_3_de | L2 Awaiting Information | Today 20:00:00 | qa_tasks_l2 investigator_3_de       | Delegated task 2 DE L2 Awaiting Information | Nordea Bank Frankfurt |
      | qa_tasks_l2_supervisor_3_de | L2 Information Received | Today 20:00:00 | qa_tasks_l2 investigator_3_de       | Delegated task 3 DE L2 Information Received | Nordea Bank Frankfurt |
      | qa_tasks_l2_supervisor_3_de | L2 Review Requested     | Today 20:00:00 | qa_tasks_l2 investigator_3_de       | Delegated task 4 DE L2 Review Requested     | Nordea Bank Frankfurt |
      | qa_tasks_l3_supervisor_3_de | L3 Pending              | Today 20:00:00 | qa_tasks_l3 fraud_investigator_3_de | Delegated task 5 DE L3 Pending              | Nordea Bank Frankfurt |
      | qa_tasks_l3_supervisor_3_de | L3 Awaiting Information | Today 20:00:00 | qa_tasks_l3 fraud_investigator_3_de | Delegated task 6 DE L3 Awaiting Information | Nordea Bank Frankfurt |
      | qa_tasks_l3_supervisor_3_de | L3 Information Received | Today 20:00:00 | qa_tasks_l3 fraud_investigator_3_de | Delegated task 7 DE L3 Information Received | Nordea Bank Frankfurt |
      | qa_tasks_l3_supervisor_3_de | L3 Awaiting Advice      | Today 20:00:00 | qa_tasks_l3 fraud_investigator_3_de | Delegated task 8 DE L3 Awaiting Advice      | Nordea Bank Frankfurt |
      | qa_tasks_l3_supervisor_3_de | L3 Advice Received      | Today 20:00:00 | qa_tasks_l3 fraud_investigator_3_de | Delegated task 9 DE L3 Advice Received      | Nordea Bank Frankfurt |
      | qa_tasks_l3_supervisor_3_de | L3 Review Requested     | Today 20:00:00 | qa_tasks_l3 fraud_investigator_3_de | Delegated task 10 DE L3 Review Requested    | Nordea Bank Frankfurt |

  @XX-3
  @Tasks
  @HomePage
  @draft
  Scenario Outline: As a <User> I want to see tasks in status "To Do" created on alerts in status <Status> delegated to user in the same org unit on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that tasks with description "<Description PL>" are present on My Home Page screen
    Then I assert that tasks with description "<Description DE>" are not present on My Home Page screen
    #opcjonalnie dodac krok wchodzacy do kazdego taska i sprawdzajacy status podpietego alertu czy rowna sie L2 Pending itp.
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
#
  @XX-4-h
  @helper
  @draft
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

  @XX-4
  @Tasks
  @negative
  @HomePage
  @draft
  Scenario Outline: As a <User> I don't want to see tasks in status other than "To Do" created on alerts in status <Status> delegated by me to <User2> on my Home Page in tab with label <Label>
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

  @XX-6-h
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
      | qa_tasks_l2_supervisor_4 | Today 20:00:00 | Task L2_1   |
      | qa_tasks_l2_supervisor_4 | Today 20:00:00 | Task L2_2   |
      | qa_tasks_l2_supervisor_4 | Today 20:00:00 | Task L2_3   |
      | qa_tasks_l2_supervisor_4 | Today 20:00:00 | Task L2_4   |
      | qa_tasks_l2_supervisor_4 | Today 20:00:00 | Task L2_5   |
      | qa_tasks_l2_supervisor_4 | Today 20:00:00 | Task L2_6   |
      | qa_tasks_l3_supervisor_4 | Today 20:00:00 | Task L3_1   |
      | qa_tasks_l3_supervisor_4 | Today 20:00:00 | Task L3_2   |
      | qa_tasks_l3_supervisor_4 | Today 20:00:00 | Task L3_3   |
      | qa_tasks_l3_supervisor_4 | Today 20:00:00 | Task L3_4   |
      | qa_tasks_l3_supervisor_4 | Today 20:00:00 | Task L3_5   |
      | qa_tasks_l3_supervisor_4 | Today 20:00:00 | Task L3_6   |

  @XX-6
  @Tasks
  @HomePage
  Scenario Outline: As a "<User>" I want to see only 5 tasks in status "To Do" on my Home Page (My Work -> Home) in tab with label "Earliest Tasks due today"
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "Earliest Tasks due today"
    Then I assert that amount of listed tasks is equal to five on Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                     |
      | qa_tasks_l2_supervisor_4 |
      | qa_tasks_l3_supervisor_4 |

  @XX-7
  @Tasks
  @negative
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

  @XX-8-h
  @helper
  @Tasks
  Scenario Outline: As a <User> I want to create task not connected to any entities like alerts, cases, etc.
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I click on New Task button on My Tasks Daily View screen
    And I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | <Description>  |
      | Due Date Time | Today 20:00:00 |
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

  @XX-8
  @Tasks
  @HomePage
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

  @XX-9-h
  @helper
  @Tasks
  Scenario Outline: As a <User> I set task from To Do to Done
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click button with label: "My Tasks"
    And I set status of all listed tasks from To Do to Done on My Tasks screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I assert that tasks with status To Do are not present on My Tasks screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                             |
      | qa_tasks_l2_investigator_6       |
      | qa_tasks_l3_fraud_investigator_6 |

  @XX-9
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

  @XX-10-h
  @helper
  @Tasks
  Scenario Outline: As a <User> I want to create task not connected to any entities like alerts, cases, etc.
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I click on New Task button on My Tasks Daily View screen
    And I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | <Description>  |
      | Due Date Time | Today 20:00:00 |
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
      | qa_tasks_l3_supervisor_7 | qa_tasks_l3 fraud_investigator_7 | New Task 1  |
      | qa_tasks_l3_supervisor_7 | qa_tasks_l3 fraud_investigator_7 | New Task 2  |
      | qa_tasks_l3_supervisor_7 | qa_tasks_l3 fraud_investigator_7 | New Task 3  |
      | qa_tasks_l3_supervisor_7 | qa_tasks_l3 fraud_investigator_7 | New Task 4  |
      | qa_tasks_l3_supervisor_7 | qa_tasks_l3 fraud_investigator_7 | New Task 5  |
      | qa_tasks_l3_supervisor_7 | qa_tasks_l3 fraud_investigator_7 | New Task 6  |

  @XX-10
  @Tasks
  @HomePage
  Scenario Outline: As a <User> I want to see more than 5 tasks delegated by me in status "To Do" on my Home Page in tab with label <Label>
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "<Label>"
    Then I assert that amount of listed tasks is greater than five on Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                     | Label    |
      | qa_tasks_l2_supervisor_7 | L2 Tasks |
      | qa_tasks_l3_supervisor_7 | L3 Tasks |

#                          ########       T A S K S  R E G E R S S I O N        ##########

  @XX-11
  @Tasks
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
      | Description   | Reminder test 15 minutes Test1 |
      | Due Date Time | Today Now+15m05s               |
      | Reminder      | 15 minutes                     |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I wait here for until new minute starts on Common NetReveal screen
    And I refresh page
    Then I assert that there is notification with title "Reminder test 15 minutes Test1" on My Notifications screen
    And I am on Main Menu
    And I log out


#    ############# NOTIFICATIONS ###############

  #TODO: update - trzeba przerobic test - użytkownicy nie będą korzystać z mass action button
  #nowe steps to reproduce:
#  tak, że jak mam task na alercie z reminderem, to jak przyjdzie notyfikacja ze względu na reminder to do niej powinien być zalinkowany alert którego dotyczył task

  @YY-1
  @Notifications
  @draft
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
      | Active/Inactive        | Active                 |
      | Organization Unit      | <Org Unit>             |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list on All Alerts screen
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
#    When I go to details of first notification with title "<Description>" on My Notifications screen
#    Then I assert that it is connected to alert with saved alert id on XXXXXX screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                                        | Status     | Date and time    | Description                              | Org Unit           |
      | qa_notifications_l2_investigator_1          | L2 Pending | Today Now+15m05s | Task with reminder - notification test 1 | Nordea Bank Poland |
      | qa_notifications_l2_supervisor_1            | L2 Pending | Today Now+15m05s | Task with reminder - notification test 2 | Nordea Bank Poland |
      | qa_notifications_l2_trainee_1               | L2 Pending | Today Now+15m05s | Task with reminder - notification test 3 | Nordea Bank Poland |
      | qa_notifications_l3_sanction_investigator_1 | L2 Pending | Today Now+15m05s | Task with reminder - notification test 4 | Nordea Bank Poland |
      | qa_notifications_l3_fraud_investigator_1    | L2 Pending | Today Now+15m05s | Task with reminder - notification test 5 | Nordea Bank Poland |
      | qa_notifications_l3_supervisor_1            | L2 Pending | Today Now+15m05s | Task with reminder - notification test 6 | Nordea Bank Poland |
      | qa_notifications_l3_sanction_trainee_1      | L2 Pending | Today Now+15m05s | Task with reminder - notification test 7 | Nordea Bank Poland |
      | qa_notifications_l3_fraud_trainee_1         | L2 Pending | Today Now+15m05s | Task with reminder - notification test 8 | Nordea Bank Poland |

  @YY-2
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

  @YY-3-h
  @helper
  @draft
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
      | Status                 | <Alert Status>         |
      | Organization Unit      | Nordea Bank Poland     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I click button with label New Task in All Matches section on Alert Details screen
    Then I assert that screen ID of the page contains: "Alert_CreateNewTask"
    When I enter Description, Due Date Time and I set Reminder and submit on Create New Task screen:
      | Description   | <Description>   |
      | Due Date Time | <Date and time> |
      | Reminder      | 15 minutes      |
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I open details of first task with description "<Description>" on My Tasks screen
    And I click button with label: "Delegate To"
    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I select "<Credentials>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen

    And I am on Main Menu
    And I log out
    Examples:
      | User                             | Alert Status | Credentials                                          | Text                    |
#      | admin | L2 Pending   | admin_at lastname_at | L2 Pending notification |
      | qa_notifications_l2_supervisor_3 | L2 Pending   | qa_notifications_l2 investigator_3 Credentials       | L2 Pending notification |
#      | qa_notifications_l2_supervisor_3 | L2 Awaiting Information | qa_notifications_l2 investigator_3 Credentials       | L2 Awaiting Information notification |
#      | qa_notifications_l2_supervisor_3 | L2 Information Received | qa_notifications_l2 investigator_3 Credentials       | L2 Information Received notification |
#      | qa_notifications_l2_supervisor_3 | L2 Review Requested     | qa_notifications_l2 investigator_3 Credentials       | L2 Review Requested notification     |
      | qa_notifications_l3_supervisor_3 | L3 Pending   | qa_notifications_l3 fraud_investigator_3 Credentials | L3 Pending notification |
#      | qa_notifications_l3_supervisor_3 | L3 Awaiting Information | qa_notifications_l3 fraud_investigator_3 Credentials | L3 Awaiting Information notification |
#      | qa_notifications_l3_supervisor_3 | L3 Information Received | qa_notifications_l3 fraud_investigator_3 Credentials | L3 Information Received notification |
#      | qa_notifications_l3_supervisor_3 | L3 Awaiting Advice      | qa_notifications_l3 fraud_investigator_3 Credentials | L3 Awaiting Advice notification      |
#      | qa_notifications_l3_supervisor_3 | L3 Advice Received      | qa_notifications_l3 fraud_investigator_3 Credentials | L3 Advice Received notification      |
#      | qa_notifications_l3_supervisor_3 | L3 Review Requested     | qa_notifications_l3 fraud_investigator_3 Credentials | L3 Review Requested notification     |

  @YY-3-h-deprecated
  @helper
  @draft-deprecated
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
      | Status                 | <Alert Status>         |
      | Organization Unit      | Nordea Bank Poland     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I click button with label: "Send Notification"
    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
    And I select "<Credentials>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that screen ID of the page contains: "Notification_New"
    When I enter "<Text>" in notification field and click Send button on EIM Notifications New screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                             | Alert Status | Credentials                                          | Text                    |
#      | admin | L2 Pending   | admin_at lastname_at | L2 Pending notification |
      | qa_notifications_l2_supervisor_3 | L2 Pending   | qa_notifications_l2 investigator_3 Credentials       | L2 Pending notification |
#      | qa_notifications_l2_supervisor_3 | L2 Awaiting Information | qa_notifications_l2 investigator_3 Credentials       | L2 Awaiting Information notification |
#      | qa_notifications_l2_supervisor_3 | L2 Information Received | qa_notifications_l2 investigator_3 Credentials       | L2 Information Received notification |
#      | qa_notifications_l2_supervisor_3 | L2 Review Requested     | qa_notifications_l2 investigator_3 Credentials       | L2 Review Requested notification     |
      | qa_notifications_l3_supervisor_3 | L3 Pending   | qa_notifications_l3 fraud_investigator_3 Credentials | L3 Pending notification |
#      | qa_notifications_l3_supervisor_3 | L3 Awaiting Information | qa_notifications_l3 fraud_investigator_3 Credentials | L3 Awaiting Information notification |
#      | qa_notifications_l3_supervisor_3 | L3 Information Received | qa_notifications_l3 fraud_investigator_3 Credentials | L3 Information Received notification |
#      | qa_notifications_l3_supervisor_3 | L3 Awaiting Advice      | qa_notifications_l3 fraud_investigator_3 Credentials | L3 Awaiting Advice notification      |
#      | qa_notifications_l3_supervisor_3 | L3 Advice Received      | qa_notifications_l3 fraud_investigator_3 Credentials | L3 Advice Received notification      |
#      | qa_notifications_l3_supervisor_3 | L3 Review Requested     | qa_notifications_l3 fraud_investigator_3 Credentials | L3 Review Requested notification     |

##  @Notifications
##  @HomePage
##  @draft
##  Scenario Outline: As a "<User>" I want to see unread notifications created on alerts on my Home Page in tab with label "<Tab>"
##    When I log into NetReveal as "<User>"
##    And I open menu item: "My Work->Home"
##    And I click on tab with label: "<Tab>"
###    Then I assert that content of tab "<Tab>" contains notification with text "<Text>" in status <Notification Status> on my Home Page screen
##    And I am on Main Menu
##    Examples:
##      | User                             | Tab              | Notification Status | Text                                 |
##      | qa_notifications_l2_supervisor_3 | L2 Notifications | Unread              | L2 Pending notification              |
##      | qa_notifications_l2_supervisor_3 | L2 Notifications | Unread              | L2 Awaiting Information notification |
##      | qa_notifications_l2_supervisor_3 | L2 Notifications | Unread              | L2 Information Received notification |
##      | qa_notifications_l2_supervisor_3 | L2 Notifications | Unread              | L2 Review Requested notification     |
##      | qa_notifications_l3_supervisor_3 | L3 Notifications | Unread              | L3 Pending notification              |
##      | qa_notifications_l3_supervisor_3 | L3 Notifications | Unread              | L3 Awaiting Information notification |
##      | qa_notifications_l3_supervisor_3 | L3 Notifications | Unread              | L3 Information Received notification |
##      | qa_notifications_l3_supervisor_3 | L3 Notifications | Unread              | L3 Awaiting Advice notification      |
##      | qa_notifications_l3_supervisor_3 | L3 Notifications | Unread              | L3 Advice Received notification      |
##      | qa_notifications_l3_supervisor_3 | L3 Notifications | Unread              | L3 Review Requested notification     |
#
##  @helper
##  @draft
##  Scenario Outline: As a "<User>" I open my notifications inbox and I read notification with text "<Text>"
##    When I log into NetReveal as "<User>"
##    And I open menu item: "My Work->My Notifications->Inbox"
###    And I click on notification with text "<Text>" on My Notifications screen
###    Then I assert that status of notification with text "<Text>" is "<Notification Status>"
##    And I am on Main Menu
##    And I log out
##    Examples:
##      | User                                     | Notification Status | Text                                 |
##      | qa_notifications_l2_investigator_3       | Read                | L2 Pending notification              |
##      | qa_notifications_l2_investigator_3       | Read                | L2 Awaiting Information notification |
##      | qa_notifications_l2_investigator_3       | Read                | L2 Information Received notification |
##      | qa_notifications_l2_investigator_3       | Read                | L2 Review Requested notification     |
##      | qa_notifications_l3_fraud_investigator_3 | Read                | L3 Pending notification              |
##      | qa_notifications_l3_fraud_investigator_3 | Read                | L3 Awaiting Information notification |
##      | qa_notifications_l3_fraud_investigator_3 | Read                | L3 Information Received notification |
##      | qa_notifications_l3_fraud_investigator_3 | Read                | L3 Awaiting Advice notification      |
##      | qa_notifications_l3_fraud_investigator_3 | Read                | L3 Advice Received notification      |
##      | qa_notifications_l3_fraud_investigator_3 | Read                | L3 Review Requested notification     |
#
#
#    # może trzeba będzie połączyć powyższego helpera z tym scenariuszem,
#    # aby uniknąć błędów na raporcie spowodowanych wykonywaniem się testów na wielu instancjach na raz
##  @Notifications
##  @HomePage
##  @draft
##  Scenario Outline: As a <User> I want to see read notifications created on alerts in status <Status> delegated by me to <User2> (who is in the same org unit) on my Home Page in tab with label <Label>
##    When I log into NetReveal as "<User>"
##    Then I assert that the title of the page contains: "HomePage"
##    When I click on tab with label: "<Tab>"
###    Then I assert that content of tab "<Tab>" contains notification with text "<Text>" in status <Notification Status> on my Home Page screen
##    And I am on Main Menu
##    And I log out
##    Examples:
##      | User                             | Tab              | Notification Status | Text                                 |
##      | qa_notifications_l2_supervisor_3 | L2 Notifications | Read                | L2 Pending notification              |
##      | qa_notifications_l2_supervisor_3 | L2 Notifications | Read                | L2 Awaiting Information notification |
##      | qa_notifications_l2_supervisor_3 | L2 Notifications | Read                | L2 Information Received notification |
##      | qa_notifications_l2_supervisor_3 | L2 Notifications | Read                | L2 Review Requested notification     |
##      | qa_notifications_l3_supervisor_3 | L3 Notifications | Read                | L3 Pending notification              |
##      | qa_notifications_l3_supervisor_3 | L3 Notifications | Read                | L3 Awaiting Information notification |
##      | qa_notifications_l3_supervisor_3 | L3 Notifications | Read                | L3 Information Received notification |
##      | qa_notifications_l3_supervisor_3 | L3 Notifications | Read                | L3 Awaiting Advice notification      |
##      | qa_notifications_l3_supervisor_3 | L3 Notifications | Read                | L3 Advice Received notification      |
##
##
#    #sprawdzic jeszcze czy Supervisor moze tworzyc notyfikacje na alercie i czy beda one przenoszone do zakladki z kolumny Label
#    #po delegowaniu taska - manualnie na razie i/lub dopytać czy tak ma to wyglądać
#
#  @Notifications
#  @HomePage
#  @draft
#  Scenario Outline: As a <User> I do not want to see deleted notifications created on alerts with status <Alert Status> that were sent to <User2> on my Home Page in tab with label <Label>
#    When I log into NetReveal as "<User2>"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Notifications->Inbox"
#    Then I assert that the title of the page contains: "MyNotifications"
##    When I select all notifications and click on "Delete" mass action button on My Notifications screen
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    When I log out
#    And I log into NetReveal as "<User>"
#    Then I assert that the title of the page contains: "HomePage"
#    When I click on tab with label: "<Label>"
##    Then I assert that I do not see any notifications displayed on tab with label "<Label>" on my Home Page screen
#    And I am on Main Menu
#    And I log out
#    Examples:
#      | User                             | User2                                    | Label            |
#      | qa_notifications_l2_supervisor_3 | qa_notifications_l2_investigator_3       | L2 Notifications |
#      | qa_notifications_l3_supervisor_3 | qa_notifications_l3_fraud_investigator_3 | L3 Notifications |
#
#
#  @Notifications
#  @HomePage
#  @draft
#  Scenario Outline: As a <User> I want to see notifications restored from My Work->My Notifications->Deleted Items by <User2>
#    When I log into NetReveal as "<User>"
#    Then I assert that the title of the page contains: "HomePage"
#    When I click on tab with label: "<Label>"
##    Then I assert that I do not see any notifications displayed on tab with label "<Label>" on my Home Page screen
#    When I am on Main Menu
#    And I log out
#    And I log into NetReveal as "<User2>"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Notifications->Deleted Items"
#    Then I assert that the title of the page contains: "Notification_Deleted"
##    When I select all deleted notifications and click on button with label "Undelete" on Deleted Notifications screen
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    When I log out
#    And I log into NetReveal as "<User>"
#    Then I assert that the title of the page contains: "HomePage"
#    When I click on tab with label: "<Label>"
##    Then I assert that I can see at least one notification in tab with label "<Label>" on my Home Page screen
#    And I am on Main Menu
#    And I log out
#    Examples:
#      | User                             | User2                                    | Label            |
#      | qa_notifications_l2_supervisor_3 | qa_notifications_l2_investigator_3       | L2 Notifications |
#      | qa_notifications_l3_supervisor_3 | qa_notifications_l3_fraud_investigator_3 | L3 Notifications |
#
#
#  @helper
#  @draft
#  Scenario Outline: As a "<User>" I create a notification on alert in status <Alert Status> and send it to <Credentials>
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
  #    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | Created Between (From) | 01/01/2000     |
##      | Type/Sub-Type          | SEPA       |
#      | Data Source            | SWIFT_MX               |
#      | Type/Sub-Type          | Filtering Transactions|
#      | Active/Inactive        | Active         |
#      | Status                 | <Alert Status> |
#    And I open the first not locked alert from the search results list on All Alerts screen
##    Then I assert that screen ID of the page contains: "XXX"
#    When I click button with label: "Send Notification"
#    And I search for "<Credentials>" Name in Find User section on EIM Search User screen
#    And I select "<Credentials>" from search results list in Matching Users section on EIM Search User screen
#    Then I assert that screen ID of the page contains: "Notification_New"
#    When I enter "<Text>" in notification field and click Send button on EIM Notifications New screen
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    And I am on Main Menu
#    And I log out
#    Examples:
#      | User                             | Alert Status | Credentials                                          | Text                    |
#      | qa_notifications_l2_supervisor_4 | L2 Pending   | qa_notifications_l2_investigator_4 Credentials       | L2 Pending notification |
#      | qa_notifications_l2_supervisor_4 | L2 Pending   | qa_notifications_l2_investigator_4 Credentials       | L2 Pending notification |
#      | qa_notifications_l2_supervisor_4 | L2 Pending   | qa_notifications_l2_investigator_4 Credentials       | L2 Pending notification |
#      | qa_notifications_l2_supervisor_4 | L2 Pending   | qa_notifications_l2_investigator_4 Credentials       | L2 Pending notification |
#      | qa_notifications_l2_supervisor_4 | L2 Pending   | qa_notifications_l2_investigator_4 Credentials       | L2 Pending notification |
#      | qa_notifications_l2_supervisor_4 | L2 Pending   | qa_notifications_l2_investigator_4 Credentials       | L2 Pending notification |
#      | qa_notifications_l3_supervisor_4 | L3 Pending   | qa_notifications_l3_fraud_investigator_4 Credentials | L3 Pending notification |
#      | qa_notifications_l3_supervisor_4 | L3 Pending   | qa_notifications_l3_fraud_investigator_4 Credentials | L3 Pending notification |
#      | qa_notifications_l3_supervisor_4 | L3 Pending   | qa_notifications_l3_fraud_investigator_4 Credentials | L3 Pending notification |
#      | qa_notifications_l3_supervisor_4 | L3 Pending   | qa_notifications_l3_fraud_investigator_4 Credentials | L3 Pending notification |
#      | qa_notifications_l3_supervisor_4 | L3 Pending   | qa_notifications_l3_fraud_investigator_4 Credentials | L3 Pending notification |
#      | qa_notifications_l3_supervisor_4 | L3 Pending   | qa_notifications_l3_fraud_investigator_4 Credentials | L3 Pending notification |
#
#  @Notifications
#  @HomePage
#  @draft
#  Scenario Outline: As a <User> I want to see more than 5 (final number of max rows displayed is not set yet) notifications on my Home Page in tab with label <Label>
#    When I log into NetReveal as "<User>"
#    Then I assert that the title of the page contains: "HomePage"
#    When I click on tab with label: "<Label>"
#    Then I assert that amount of listed notifications is greater than five on Home Page screen
#    And I am on Main Menu
#    And I log out
#    Examples:
#      | User                             | Label            |
#      | qa_notifications_l2_supervisor_4 | L2 Notifications |
#      | qa_notifications_l3_supervisor_4 | L3 Notifications |
#
#  @Notifications
#  @draft
#  @negative
#  Scenario Outline: As a <User> I should not be able to see My Notifications button on toolbar on Group Work -> All Alerts page
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    Then I assert that I don't see "My Notifications" button in Toolbar section on All Alerts screen
#    And I am on Main Menu
#    And I log out
#    Examples:
#      | User                               |
#      | qa_notifications_l1_investigator_2 |
#      | qa_notifications_l1_supervisor_2   |
#      | qa_notifications_l1_trainee_2      |
#
#   ############ NOTIFICATIONS REGRESSION TESTS #################################
#  @Notifications
#  @helper
#  @draft
#  Scenario Outline: As a "<User>" I send notifications to myself
#    When I log into NetReveal as "<User>"
#    Then I assert that screen ID of the page contains: "HomePage"
#    When I click on "My Notifications" button from toolbar on Home Page screen
#    Then I assert that screen ID of the page contains: "MyNotifications"
#    When I click on "Send Notification" button on My Notifications screen
#    Then I assert that screen ID of the page contains: "SelectUserGroup"
#    When I search for "<Credentials>" Name in Find User section on EIM Search User screen
#    And I choose first matched user on EIM Search User screen
#    Then I assert that screen ID of the page contains: "Notification_New"
#    When I enter "text" in notification field and click Send button on EIM Notifications New screen
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    And I am on Main Menu
#    And I log out
#    Examples:
#      | User  | Credentials    |
#      | admin | admin lastname |
##      | qa_notifications_l2_supervisor_5 |
##      | qa_notifications_l2_supervisor_5 |
##      | qa_notifications_l2_supervisor_5 |
##      | qa_notifications_l2_supervisor_5 |
##      | qa_notifications_l2_supervisor_5 |
##      | qa_notifications_l2_supervisor_5 |
##      | qa_notifications_l3_supervisor_5 |
##      | qa_notifications_l3_supervisor_5 |
##      | qa_notifications_l3_supervisor_5 |
##      | qa_notifications_l3_supervisor_5 |
##      | qa_notifications_l3_supervisor_5 |
##      | qa_notifications_l3_supervisor_5 |
#
#  @Notifications
#  @HomePage
#  @draft
#  Scenario Outline: As a <User> I should see maximum of 5 notifications on my Home Page in tab with label Latest Notifications
#    When I log into NetReveal as "<User>"
#    Then I assert that screen ID of the page contains: "HomePage"
#    And I assert that amount of listed notifications is equal to five on Home Page screen
#    And I am on Main Menu
#    And I log out
#    Examples:
#      | User                             |
#      | qa_notifications_l2_supervisor_5 |
#      | qa_notifications_l3_supervisor_5 |
#
#  @Notifications
#  @HomePage
#  @draft
#  Scenario: As a L3 Supervisor I want to see asterisk icon on toolbar panel next to My Notifications button on my Home Page when I send notification to myself
##    When I log into NetReveal as "qa_notifications_l3_supervisor_6"
#    When I log into NetReveal as "admin"
#    Then I assert that screen ID of the page contains: "HomePage"
#    When I click on "My Notifications" button from toolbar on Home Page screen
#    Then I assert that screen ID of the page contains: "MyNotifications"
#    When I click on "Send Notification" button on My Notifications screen
#    Then I assert that screen ID of the page contains: "SelectUserGroup"
##    When I search for "L3 Supervisor Credentials" Name in Find User section on EIM Search User screen
#    When I search for "admin lastname" Name in Find User section on EIM Search User screen
#    And I choose first matched user on EIM Search User screen
#    Then I assert that screen ID of the page contains: "Notification_New"
#    When I enter "text" in notification field and click Send button on EIM Notifications New screen
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    And I assert that I see button with label: "My Notifications *"
#    And I am on Main Menu
#    And I log out
