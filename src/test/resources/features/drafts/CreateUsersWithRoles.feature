#mvn clean verify -Dtags="@CreateUserWithRole" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0732
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TasksAndNotifications" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23

@TasksAndNotifications

Feature: Tasks and notifications new features

  Background:
    Given I open NetReveal Environment

  @CreateUserWithRole
  Scenario Outline: Create User with <Role> role
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create User"
    And I provide following values on Create User screen:
      | field            | value              |
      | Login            | <Login>            |
      | Password         | <Password>         |
      | Confirm Password | <Confirm Password> |
      | First Name       | <First Name>       |
      | Last Name        | <Last Name>        |
    And I save user details
    And I open the Roles tab
    And I add user role with values - Role: "<Role>", Domain: "<Domain>", Organization Unit: "<Org_Unit>"
    And I am on Main Menu
    And I log out
    Examples:
      | Login                      | Password  | Confirm Password | First Name  | Last Name      | Role            | Domain                 | Org_Unit     |
      | qa_tasks_l1_investigator_2 | Password1 | Password1        | qa_tasks_l1 | investigator_2 | L1 Investigator | Filtering Transactions | Nordea Group |
      | qa_tasks_l1_supervisor_2   | Password1 | Password1        | qa_tasks_l1 | supervisor_2   | L1 Supervisor   | Filtering Transactions | Nordea Group |
      | qa_tasks_l1_trainee_2      | Password1 | Password1        | qa_tasks_l1 | trainee_2      | L1 Trainee      | Filtering Transactions | Nordea Group |
