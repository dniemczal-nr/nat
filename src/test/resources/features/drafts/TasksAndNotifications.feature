#mvn clean verify -Dtags="@TasksAndNotifications" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TasksAndNotifications" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23

@TasksAndNotifications

Feature: Tasks and notifications new features

  Background:
    Given I open NetReveal Environment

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

  @helperjarek
  Scenario Outline: As a "<User>" I want to see only 5 tasks delegated to me in status "To Do" on my Home Page (My Work -> Home)
  in tab with label "Earliest Tasks due today"
    When I log into NetReveal as "<User>"
    Then I assert that screen ID of the page contains: "HomePage"
    When I click on tab with label: "Earliest Tasks due today"
    Then I assert that amount of listed tasks is equal to five on Home Page screen
    And I am on Main Menu
    And I log out
    Examples:
      | User          |
      | admin         |
#      | L2 Supervisor |
#      | L3 Supervisor |