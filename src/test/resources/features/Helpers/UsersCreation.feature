#mvn clean verify -Dtags="@CreateUserAndAddGroups" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0732 -Dheadless=true -Dthreads=2
#mvn clean verify -Dtags="@CreateUserAndAddGroups" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247 -Dheadless=true -Dthreads=2

@UsersCreation

Feature: Creates users and assign to them groups and queues

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @CreateUserAndAddGroups
  Scenario Outline: Create "<Username>" user and assign appropriate groups for that user
    When I open menu item: "Administration->Authentication->Create User"
    And I fill and submit fields on Create User page:
      | field            | value              |
      | Username         | <Username>         |
      | Password         | <Password>         |
      | Confirm Password | <Confirm Password> |
      | First Name       | <First Name>       |
      | Last Name        | <Last Name>        |
      | Home Page        | <Home Page>        |
      | Time Zone        | <Time Zone>        |
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I search and open user details for "<Username>" on User List page
    And I go to tab with label "Groups" on User Details page
    And I assign groups to "<Username>" user on User Details page
    And I am on Main Menu
    And I log out
    Examples:
      | Username                            | Password     | Confirm Password | First Name       | Last Name          | Home Page | Time Zone       |
      | admin_AT                            | Test1234%    | Test1234%        | admin_AT         | lastname_AT        | 02        | Poland, 1:0 GMT |
#      ### ITERATION 24 users ###
#      | qa_tasks_l2_supervisor_3_pl                      | Password123! | Password123!     | qa_tasks_l2         | supervisor_3_pl         | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l2_investigator_3_pl                    | Password123! | Password123!     | qa_tasks_l2         | investigator_3_pl       | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l3_supervisor_3_pl                      | Password123! | Password123!     | qa_tasks_l3         | supervisor_3_pl         | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l3_fraud_investigator_3_pl              | Password123! | Password123!     | qa_tasks_l3         | fraud_investigator_3_pl | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l2_supervisor_3_de                      | Password123! | Password123!     | qa_tasks_l2         | supervisor_3_de         | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l2_investigator_3_de                    | Password123! | Password123!     | qa_tasks_l2         | investigator_3_de       | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l3_supervisor_3_de                      | Password123! | Password123!     | qa_tasks_l3         | supervisor_3_de         | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l3_fraud_investigator_3_de              | Password123! | Password123!     | qa_tasks_l3         | fraud_investigator_3_de | 06        | Poland, 1:0 GMT |
#      | qa_4eyesrules_l1_investigator_1                  | Password123! | Password123!     | qa_4eyesrules_l1    | investigator_1          | 06        | Poland, 1:0 GMT |
#      | qa_4eyesrules_l2_investigator_1                  | Password123! | Password123!     | qa_4eyesrules_l2    | investigator_1          | 06        | Poland, 1:0 GMT |
#      | qa_4eyesrules_l3_fraud_investigator_1            | Password123! | Password123!     | qa_4eyesrules_l3    | fraud_investigator_1    | 06        | Poland, 1:0 GMT |
#      | qa_4eyesrules_l3_sanction_investigator_1         | Password123! | Password123!     | qa_4eyesrules_l3    | sanction_investigator_1 | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l3_supervisor_8_pl                      | Password123! | Password123!     | qa_tasks_l3         | supervisor_8_pl         | 06        | Poland, 1:0 GMT |
#      | qa_notifications_l2_supervisor_3_pl              | Password123! | Password123!     | qa_notifications_l2 | supervisor_3_pl         | 06        | Poland, 1:0 GMT |
#      | qa_notifications_l3_supervisor_3_pl              | Password123! | Password123!     | qa_notifications_l3 | supervisor_3_pl         | 06        | Poland, 1:0 GMT |
#      | QA_L1_Investigator_DK_group                      | Wlm1234%     | Wlm1234%         | L1                  | Investigator            | 06        |                 |
#      | QA_L1_Trainee_DK_group                           | Wlm1234%     | Wlm1234%         | L1                  | Trainee                 | 06        |                 |
#      | QA_L1_Supervisor_DK_group                        | Wlm1234%     | Wlm1234%         | L1                  | Supervisor              | 06        |                 |
#      | QA_L2_Investigator_DK_group                      | Wlm1234%     | Wlm1234%         | L2                  | Investigator            | 06        |                 |
#      | QA_L2_Trainee_DK_group                           | Wlm1234%     | Wlm1234%         | L2                  | Trainee                 | 06        |                 |
#      | QA_L2_Supervisor_DK_group                        | Wlm1234%     | Wlm1234%         | L2                  | Supervisor              | 06        |                 |
#      | QA_Sanctions_Response_Unit_Investigator_DK_group | Wlm1234%     | Wlm1234%         | L3                  | SanctionsInvestigator   | 06        |                 |
#      | QA_Fraud_Investigations_Investigator_DK_group    | Wlm1234%     | Wlm1234%         | L3                  | FraudInvestigator       | 06        |                 |
#      | QA_L3_Sanction_Trainee_DK_group                  | Wlm1234%     | Wlm1234%         | L3                  | SanctionsTrainee        | 06        |                 |
#      | QA_L3_Fraud_Trainee_DK_group                     | Wlm1234%     | Wlm1234%         | L3                  | FraudTrainee            | 06        |                 |
#      | QA_L3_Supervisor_DK_group                        | Wlm1234%     | Wlm1234%         | L3                  | Supervisor              | 06        |                 |
#      | QA_International_Units_Investigator_CN_group     | Wlm1234%     | Wlm1234%         | L3                  | InternationalUnitCN     | 06        |                 |
#      | QA_International_Units_Investigator_GB_group     | Wlm1234%     | Wlm1234%         | L3                  | InternationalUnitGB     | 06        |                 |
      ### ITERATION 26 users ###
      | qa_queue_size_l1_supervisor_1_all   | Password123! | Password123!     | qa_queue_size_l1 | supervisor_1_all   | 06        | Poland, 1:0 GMT |
      | qa_queue_size_l2_supervisor_1_all   | Password123! | Password123!     | qa_queue_size_l2 | supervisor_1_all   | 06        | Poland, 1:0 GMT |
      | qa_queue_size_l1_investigator_2_all | Password123! | Password123!     | qa_queue_size_l1 | investigator_2_all | 06        | Poland, 1:0 GMT |

  @SubscribeForQueuesAndSetPriorities
  Scenario Outline: Assign appropriate queues for "<Username>" user
    When I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I set user using fields:
      | field      | value        |
      | Username   | <Username>   |
      | First Name | <First Name> |
      | Last Name  | <Last Name>  |
    And I search for user and click search button on Manage Subscribers page
    And I subscribe queues for "<Username>" user on Manage Subscribers page
    Then I assert that "<Username>" user is subscribed to correct queues on Manage Subscribers page
    When I set priorities for queues on Manage Subscribers page
    Then I assert that priorities are set correctly on Manage Subscribers page
    When I reload queuing and routing configuration from Main Menu
    And I am on Main Menu
    And I log out
    Examples:
      | Username | First Name | Last Name   |
      | admin_AT | admin_AT   | lastname_AT |

  @CreateUserWithRole
  Scenario Outline: Create User with <Role> role
    When I open menu item: "Administration->Authentication->Create User"
    And I provide following values on Create User screen:
      | field            | value              |
      | Login            | <Login>            |
      | Password         | <Password>         |
      | Confirm Password | <Confirm Password> |
      | First Name       | <First Name>       |
      | Last Name        | <Last Name>        |
      | Home Page        | <Home Page>        |
      | Time Zone        | <Time Zone>        |
    And I save user details
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I search and open user details for "<Login>" on User List page
    And I open the Roles tab
    And I add user role with values - Role: "<Role>", Domain: "<Domain>", Organization Unit: "<Org_Unit>"
    And I am on Main Menu
    And I log out
    Examples:
      | Login                                       | Password     | Confirm Password | First Name         | Last Name                  | Role                                  | Domain                 | Org_Unit     | Home Page | Time Zone       |
      ### ITERATION 24 users ###
      | qa_tasks_l1_investigator_2                  | Password123! | Password123!     | qa_tasks_l1        | investigator_2             | L1 Investigator                       | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l1_supervisor_2                    | Password123! | Password123!     | qa_tasks_l1        | supervisor_2               | L1 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l1_trainee_2                       | Password123! | Password123!     | qa_tasks_l1        | trainee_2                  | L1 Trainee                            | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l2_investigator_1                  | Password123! | Password123!     | qa_tasks_l2        | investigator_1             | L2 Investigator                       | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l2_supervisor_1                    | Password123! | Password123!     | qa_tasks_l2        | supervisor_1               | L2 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l2_trainee_1                       | Password123! | Password123!     | qa_tasks_l2        | trainee_1                  | L2 Trainee                            | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l3_sanction_investigator_1         | Password123! | Password123!     | qa_tasks_l3        | sanction_investigator_1    | L3 Sanction Investigator              | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l3_fraud_investigator_1            | Password123! | Password123!     | qa_tasks_l3        | fraud_investigator_1       | L3 Fraud Investigator                 | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l3_supervisor_1                    | Password123! | Password123!     | qa_tasks_l3        | supervisor_1               | L3 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l3_sanction_trainee_1              | Password123! | Password123!     | qa_tasks_l3        | sanction_trainee_1         | L3 Sanction Trainee                   | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l3_fraud_trainee_1                 | Password123! | Password123!     | qa_tasks_l3        | fraud_trainee_1            | L3 Fraud Trainee                      | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l2_supervisor_4                    | Password123! | Password123!     | qa_tasks_l2        | supervisor_4               | L2 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l3_supervisor_4                    | Password123! | Password123!     | qa_tasks_l3        | supervisor_4               | L3 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l1_investigator_5                  | Password123! | Password123!     | qa_tasks_l1        | investigator_5             | L1 Investigator                       | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l1_supervisor_5                    | Password123! | Password123!     | qa_tasks_l1        | supervisor_5               | L1 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l1_trainee_5                       | Password123! | Password123!     | qa_tasks_l1        | trainee_5                  | L1 Trainee                            | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l2_supervisor_6                    | Password123! | Password123!     | qa_tasks_l2        | supervisor_6               | L2 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l3_supervisor_6                    | Password123! | Password123!     | qa_tasks_l3        | supervisor_6               | L3 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l2_investigator_6                  | Password123! | Password123!     | qa_tasks_l2        | investigator_6             | L2 Investigator                       | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l3_fraud_investigator_6            | Password123! | Password123!     | qa_tasks_l3        | fraud_investigator_6       | L3 Fraud Investigator                 | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l2_supervisor_7                    | Password123! | Password123!     | qa_tasks_l2        | supervisor_7               | L2 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l3_supervisor_7                    | Password123! | Password123!     | qa_tasks_l3        | supervisor_7               | L3 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l2_investigator_7                  | Password123! | Password123!     | qa_tasks_l2        | investigator_7             | L2 Investigator                       | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l3_fraud_investigator_7            | Password123! | Password123!     | qa_tasks_l3        | fraud_investigator_7       | L3 Fraud Investigator                 | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tasks_l3_supervisor_8                    | Password123! | Password123!     | qa_tasks_l3        | supervisor_8               | L3 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l2_investigator_1          | Password123! | Password123!     | qa_notifications   | l2_investigator_1          | L2 Investigator                       | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l2_supervisor_1            | Password123! | Password123!     | qa_notifications   | l2_supervisor_1            | L2 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l2_trainee_1               | Password123! | Password123!     | qa_notifications   | l2_trainee_1               | L2 Trainee                            | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l3_sanction_investigator_1 | Password123! | Password123!     | qa_notifications   | l3_sanction_investigator_1 | L3 Sanction Investigator              | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l3_fraud_investigator_1    | Password123! | Password123!     | qa_notifications   | l3_fraud_investigator_1    | L3 Fraud Investigator                 | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l3_supervisor_1            | Password123! | Password123!     | qa_notifications   | l3_supervisor_1            | L3 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l3_sanction_trainee_1      | Password123! | Password123!     | qa_notifications   | l3_sanction_trainee_1      | L3 Sanction Trainee                   | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l3_fraud_trainee_1         | Password123! | Password123!     | qa_notifications   | l3_fraud_trainee_1         | L3 Fraud Trainee                      | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l1_investigator_2          | Password123! | Password123!     | qa_notifications   | l1_investigator_2          | L1 Investigator                       | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l1_supervisor_2            | Password123! | Password123!     | qa_notifications   | l1_supervisor_2            | L1 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l1_trainee_2               | Password123! | Password123!     | qa_notifications   | l1_trainee_2               | L1 Trainee                            | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l2_supervisor_3            | Password123! | Password123!     | qa_notifications   | l2_supervisor_3            | L2 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l3_supervisor_3            | Password123! | Password123!     | qa_notifications   | l3_supervisor_3            | L3 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l2_investigator_3          | Password123! | Password123!     | qa_notifications   | l2_investigator_3          | L2 Investigator                       | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l3_fraud_investigator_3    | Password123! | Password123!     | qa_notifications   | l3_fraud_investigator_3    | L3 Fraud Investigator                 | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l2_supervisor_4            | Password123! | Password123!     | qa_notifications   | l2_supervisor_4            | L2 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l3_supervisor_4            | Password123! | Password123!     | qa_notifications   | l3_supervisor_4            | L3 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l2_investigator_4          | Password123! | Password123!     | qa_notifications   | l2_investigator_4          | L2 Investigator                       | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l3_fraud_investigator_4    | Password123! | Password123!     | qa_notifications   | l3_fraud_investigator_4    | L3 Fraud Investigator                 | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l2_supervisor_5            | Password123! | Password123!     | qa_notifications   | l2_supervisor_5            | L2 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l3_supervisor_5            | Password123! | Password123!     | qa_notifications   | l3_supervisor_5            | L3 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_notifications_l3_supervisor_6            | Password123! | Password123!     | qa_notifications   | l3_supervisor_6            | L3 Supervisor                         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_tw_l2_investigator_1                     | Password123! | Password123!     | qa_tw_l2           | investigator_1             | L2 Investigator                       | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | QA_TSS_L1_Investigator                      | Wlm1234%     | Wlm1234%         | L1                 | Investigator               | L1 Investigator                       | Filtering Transactions | Nordea Group | 06        |                 |
      | QA_TSS_L1_Trainee                           | Wlm1234%     | Wlm1234%         | L1                 | Trainee                    | L1 Trainee                            | Filtering Transactions | Nordea Group | 06        |                 |
      | QA_TSS_L1_Supervisor                        | Wlm1234%     | Wlm1234%         | L1                 | Supervisor                 | L1 Supervisor                         | Filtering Transactions | Nordea Group | 06        |                 |
      | QA_TSS_L2_Investigator                      | Wlm1234%     | Wlm1234%         | L2                 | Investigator               | L2 Investigator                       | Filtering Transactions | Nordea Group | 06        |                 |
      | QA_TSS_L2_Trainee                           | Wlm1234%     | Wlm1234%         | L2                 | Trainee                    | L2 Trainee                            | Filtering Transactions | Nordea Group | 06        |                 |
      | QA_TSS_L2_Supervisor                        | Wlm1234%     | Wlm1234%         | L2                 | Supervisor                 | L2 Supervisor                         | Filtering Transactions | Nordea Group | 06        |                 |
      | QA_TSS_L3_Sanctions_Investigator            | Wlm1234%     | Wlm1234%         | L3                 | SanctionsInvestigator      | L3 Sanction Investigator              | Filtering Transactions | Nordea Group | 06        |                 |
      | QA_TSS_L3_Fraud_Investigator                | Wlm1234%     | Wlm1234%         | L3                 | FraudInvestigator          | L3 Fraud Investigator                 | Filtering Transactions | Nordea Group | 06        |                 |
      | QA_TSS_L3_Sanction_Trainee                  | Wlm1234%     | Wlm1234%         | L3                 | SanctionsTrainee           | L3 Sanction Trainee                   | Filtering Transactions | Nordea Group | 06        |                 |
      | QA_TSS_L3_Fraud_Trainee                     | Wlm1234%     | Wlm1234%         | L3                 | FraudTrainee               | L3 Fraud Trainee                      | Filtering Transactions | Nordea Group | 06        |                 |
      | QA_TSS_L3_Supervisor                        | Wlm1234%     | Wlm1234%         | L3                 | Supervisor                 | L3 Supervisor                         | Filtering Transactions | Nordea Group | 06        |                 |
      | QA_WLM_Manual_Screening_Role                | Wlm1234%     | Wlm1234%         | ManualScreening    | WLM                        | WLM Manual Screening Role             | WLM                    | Nordea Group |           |                 |
      | QA_Watchlist_Administrator                  | Wlm1234%     | Wlm1234%         | Watchlist          | Administrator              | Watchlist Administrator               | WLM                    | Nordea Group |           |                 |
      | QA_Match_Exclusion_Administrator            | Wlm1234%     | Wlm1234%         | Match Exclusion    | Administrator              | Match Exclusion Administrator         | WLM                    | Nordea Group |           |                 |
      | QA_WLM_Screening_Administrator              | Wlm1234%     | Wlm1234%         | Screening          | Administrator              | WLM Screening Administrator           | WLM                    | Nordea Group |           |                 |
      | QA_WLM_Alert_Investigation_Administrator    | Wlm1234%     | Wlm1234%         | AlertInvestigation | Administrator              | WLM Alert Investigation Administrator | WLM                    | Nordea Group |           |                 |
    ### ITERATION 25 users ###
      | qa_lost_emails_l2_investigator_1            | Password123! | Password123!     | qa_lost_emails     | l2_investigator_1          | L2 Investigator                       | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_lost_emails_l3_investigator_1            | Password123! | Password123!     | qa_lost_emails     | l3_investigator_1          | L3 Fraud Investigator                 | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |
      | qa_lost_emails_manager_1                    | Password123! | Password123!     | qa_lost_emails     | manager_1                  | Lost_Email_Manager                    | Top Level              | Nordea Group |           | Poland, 1:0 GMT |
      | qa_match_exclusion_administrator_2          | Password123! | Password123!     | qa_match_exclusion | administrator_2            | Match Exclusion Administrator         | Filtering Transactions | Nordea Group | 06        | Poland, 1:0 GMT |


  # only adding roles when users are already created
  @AddRolesToUsers
  Scenario Outline: Create User with <Role> role
    When I open menu item: "Administration->Authentication->Users"
    And I search and open user details for "<Login>" on User List page
    And I open the Roles tab
    And I add user role with values - Role: "<Role>", Domain: "<Domain>", Organization Unit: "<Org_Unit>"
    And I am on Main Menu
    And I log out
    Examples:
      | Login                                          | Role                     | Domain                 | Org_Unit     |
      ### ITERATION 24 users ###
      | qa_notifications_l2_investigator_1_pl          | L2 Investigator          | Filtering Transactions | Nordea Group |
      | qa_notifications_l2_supervisor_1_pl            | L2 Supervisor            | Filtering Transactions | Nordea Group |
      | qa_notifications_l2_trainee_1_pl               | L2 Trainee               | Filtering Transactions | Nordea Group |
      | qa_notifications_l3_sanction_investigator_1_pl | L3 Sanction Investigator | Filtering Transactions | Nordea Group |
      | qa_notifications_l3_fraud_investigator_1_pl    | L3 Fraud Investigator    | Filtering Transactions | Nordea Group |
      | qa_notifications_l3_supervisor_1_pl            | L3 Supervisor            | Filtering Transactions | Nordea Group |
      | qa_notifications_l3_sanction_trainee_1_pl      | L3 Sanction Trainee      | Filtering Transactions | Nordea Group |
      | qa_notifications_l3_fraud_trainee_1_pl         | L3 Fraud Trainee         | Filtering Transactions | Nordea Group |
      | qa_notifications_l1_investigator_2_pl          | L1 Investigator          | Filtering Transactions | Nordea Group |
      | qa_notifications_l1_supervisor_2_pl            | L1 Supervisor            | Filtering Transactions | Nordea Group |
      | qa_notifications_l1_trainee_2_pl               | L1 Trainee               | Filtering Transactions | Nordea Group |
      | qa_notifications_l2_supervisor_3_pl            | L2 Supervisor            | Filtering Transactions | Nordea Group |
      | qa_notifications_l3_supervisor_3_pl            | L3 Supervisor            | Filtering Transactions | Nordea Group |
      | qa_notifications_l2_investigator_3_pl          | L2 Investigator          | Filtering Transactions | Nordea Group |
      | qa_notifications_l3_fraud_investigator_3_pl    | L3 Fraud Investigator    | Filtering Transactions | Nordea Group |
      | qa_notifications_l2_supervisor_4_pl            | L2 Supervisor            | Filtering Transactions | Nordea Group |
      | qa_notifications_l3_supervisor_4_pl            | L3 Supervisor            | Filtering Transactions | Nordea Group |
      | qa_notifications_l2_investigator_4_pl          | L2 Investigator          | Filtering Transactions | Nordea Group |
      | qa_notifications_l3_fraud_investigator_4_pl    | L3 Fraud Investigator    | Filtering Transactions | Nordea Group |
      | qa_notifications_l2_supervisor_5_pl            | L2 Supervisor            | Filtering Transactions | Nordea Group |
      | qa_notifications_l3_supervisor_5_pl            | L3 Supervisor            | Filtering Transactions | Nordea Group |
      | qa_notifications_l3_supervisor_6_pl            | L3 Supervisor            | Filtering Transactions | Nordea Group |
