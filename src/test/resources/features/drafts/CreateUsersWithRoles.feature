#mvn clean verify -Dtags="@CreateUserWithRole" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247 -Dheadless=true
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
      | Home Page        | <Home Page>        |
    And I save user details
    And I open the Roles tab
    And I add user role with values - Role: "<Role>", Domain: "<Domain>", Organization Unit: "<Org_Unit>"
    And I am on Main Menu
    And I log out
    Examples:
      | Login                                       | Password     | Confirm Password | First Name       | Last Name                  | Role                     | Domain                 | Org_Unit     | Home Page |
      | qa_tasks_l1_investigator_2                  | Password123! | Password123!     | qa_tasks_l1      | investigator_2             | L1 Investigator          | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l1_supervisor_2                    | Password123! | Password123!     | qa_tasks_l1      | supervisor_2               | L1 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l1_trainee_2                       | Password123! | Password123!     | qa_tasks_l1      | trainee_2                  | L1 Trainee               | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l2_investigator_1                  | Password123! | Password123!     | qa_tasks_l2      | investigator_1             | L2 Investigator          | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l2_supervisor_1                    | Password123! | Password123!     | qa_tasks_l2      | supervisor_1               | L2 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l2_trainee_1                       | Password123! | Password123!     | qa_tasks_l2      | trainee_1                  | L2 Trainee               | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_sanction_investigator_1         | Password123! | Password123!     | qa_tasks_l3      | sanction_investigator_1    | L3 Sanction Investigator | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_fraud_investigator_1            | Password123! | Password123!     | qa_tasks_l3      | fraud_investigator_1       | L3 Fraud Investigator    | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_supervisor_1                    | Password123! | Password123!     | qa_tasks_l3      | supervisor_1               | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_sanction_trainee_1              | Password123! | Password123!     | qa_tasks_l3      | sanction_trainee_1         | L3 Sanction Trainee      | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_fraud_trainee_1                 | Password123! | Password123!     | qa_tasks_l3      | fraud_trainee_1            | L3 Fraud Trainee         | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l2_supervisor_3_pl                 | Password123! | Password123!     | qa_tasks_l2      | supervisor_3_pl            | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l2_investigator_3_pl               | Password123! | Password123!     | qa_tasks_l2      | investigator_3_pl          | L2 Investigator          | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_supervisor_3_pl                 | Password123! | Password123!     | qa_tasks_l3      | supervisor_3_pl            | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_fraud_investigator_3_pl         | Password123! | Password123!     | qa_tasks_l3      | fraud_investigator_3_pl    | L3 Fraud Investigator    | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l2_supervisor_3_de                 | Password123! | Password123!     | qa_tasks_l2      | supervisor_3_de            | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l2_investigator_3_de               | Password123! | Password123!     | qa_tasks_l2      | investigator_3_de          | L2 Investigator          | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_supervisor_3_de                 | Password123! | Password123!     | qa_tasks_l3      | supervisor_3_de            | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_fraud_investigator_3_de         | Password123! | Password123!     | qa_tasks_l3      | fraud_investigator_3_de    | L3 Fraud Investigator    | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l2_supervisor_4                    | Password123! | Password123!     | qa_tasks_l2      | supervisor_4               | L2 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_supervisor_4                    | Password123! | Password123!     | qa_tasks_l3      | supervisor_4               | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l1_investigator_5                  | Password123! | Password123!     | qa_tasks_l1      | investigator_5             | L1 Investigator          | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l1_supervisor_5                    | Password123! | Password123!     | qa_tasks_l1      | supervisor_5               | L1 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l1_trainee_5                       | Password123! | Password123!     | qa_tasks_l1      | trainee_5                  | L1 Trainee               | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l2_supervisor_6                    | Password123! | Password123!     | qa_tasks_l2      | supervisor_6               | L2 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_supervisor_6                    | Password123! | Password123!     | qa_tasks_l3      | supervisor_6               | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l2_investigator_6                  | Password123! | Password123!     | qa_tasks_l2      | investigator_6             | L2 Investigator          | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_fraud_investigator_6            | Password123! | Password123!     | qa_tasks_l3      | fraud_investigator_6       | L3 Fraud Investigator    | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l2_supervisor_7                    | Password123! | Password123!     | qa_tasks_l2      | supervisor_7               | L2 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_supervisor_7                    | Password123! | Password123!     | qa_tasks_l3      | supervisor_7               | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l2_investigator_7                  | Password123! | Password123!     | qa_tasks_l2      | investigator_7             | L2 Investigator          | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_fraud_investigator_7            | Password123! | Password123!     | qa_tasks_l3      | fraud_investigator_7       | L3 Fraud Investigator    | Filtering Transactions | Nordea Group | 06        |
      | qa_tasks_l3_supervisor_8                    | Password123! | Password123!     | qa_tasks_l3      | supervisor_8               | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l2_investigator_1          | Password123! | Password123!     | qa_notifications | l2_investigator_1          | L2 Investigator          | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l2_supervisor_1            | Password123! | Password123!     | qa_notifications | l2_supervisor_1            | L2 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l2_trainee_1               | Password123! | Password123!     | qa_notifications | l2_trainee_1               | L2 Trainee               | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l3_sanction_investigator_1 | Password123! | Password123!     | qa_notifications | l3_sanction_investigator_1 | L3 Sanction Investigator | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l3_fraud_investigator_1    | Password123! | Password123!     | qa_notifications | l3_fraud_investigator_1    | L3 Fraud Investigator    | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l3_supervisor_1            | Password123! | Password123!     | qa_notifications | l3_supervisor_1            | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l3_sanction_trainee_1      | Password123! | Password123!     | qa_notifications | l3_sanction_trainee_1      | L3 Sanction Trainee      | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l3_fraud_trainee_1         | Password123! | Password123!     | qa_notifications | l3_fraud_trainee_1         | L3 Fraud Trainee         | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l1_investigator_2          | Password123! | Password123!     | qa_notifications | l1_investigator_2          | L1 Investigator          | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l1_supervisor_2            | Password123! | Password123!     | qa_notifications | l1_supervisor_2            | L1 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l1_trainee_2               | Password123! | Password123!     | qa_notifications | l1_trainee_2               | L1 Trainee               | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l2_supervisor_3            | Password123! | Password123!     | qa_notifications | l2_supervisor_3            | L2 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l3_supervisor_3            | Password123! | Password123!     | qa_notifications | l3_supervisor_3            | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l2_investigator_3          | Password123! | Password123!     | qa_notifications | l2_investigator_3          | L2 Investigator          | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l3_fraud_investigator_3    | Password123! | Password123!     | qa_notifications | l3_fraud_investigator_3    | L3 Fraud Investigator    | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l2_supervisor_4            | Password123! | Password123!     | qa_notifications | l2_supervisor_4            | L2 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l3_supervisor_4            | Password123! | Password123!     | qa_notifications | l3_supervisor_4            | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l2_investigator_4          | Password123! | Password123!     | qa_notifications | l2_investigator_4          | L2 Investigator          | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l3_fraud_investigator_4    | Password123! | Password123!     | qa_notifications | l3_fraud_investigator_4    | L3 Fraud Investigator    | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l2_supervisor_5            | Password123! | Password123!     | qa_notifications | l2_supervisor_5            | L2 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l3_supervisor_5            | Password123! | Password123!     | qa_notifications | l3_supervisor_5            | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
      | qa_notifications_l3_supervisor_6            | Password123! | Password123!     | qa_notifications | l3_supervisor_6            | L3 Supervisor            | Filtering Transactions | Nordea Group | 06        |
