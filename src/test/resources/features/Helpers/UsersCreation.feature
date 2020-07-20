#mvn clean verify -Dtags="@CreateUserAndAddGroups" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@UsersCreation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23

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
    When I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I search and open user details for "<Username>" on User List page
    And I go to tab with label "Groups" on User Details page
    And I assign groups to "<Username>" user on User Details page
    And I am on Main Menu
    And I log out
    Examples:
      | Username                                         | Password  | Confirm Password | First Name | Last Name             | Home Page |
#      | admin_AT                                         | Test1234% | Test1234%        | admin_AT   | lastname_AT           | 02        |
      | QA_L1_Investigator_DK_group                      | Wlm1234%  | Wlm1234%         | L1         | Investigator          | 06        |
      | QA_L1_Trainee_DK_group                           | Wlm1234%  | Wlm1234%         | L1         | Trainee               | 06        |
      | QA_L1_Supervisor_DK_group                        | Wlm1234%  | Wlm1234%         | L1         | Supervisor            | 06        |
      | QA_L2_Investigator_DK_group                      | Wlm1234%  | Wlm1234%         | L2         | Investigator          | 06        |
      | QA_L2_Trainee_DK_group                           | Wlm1234%  | Wlm1234%         | L2         | Trainee               | 06        |
      | QA_L2_Supervisor_DK_group                        | Wlm1234%  | Wlm1234%         | L2         | Supervisor            | 06        |
      | QA_Sanctions_Response_Unit_Investigator_DK_group | Wlm1234%  | Wlm1234%         | L3         | SanctionsInvestigator | 06        |
      | QA_Fraud_Investigations_Investigator_DK_group    | Wlm1234%  | Wlm1234%         | L3         | FraudInvestigator     | 06        |
      | QA_L3_Sanction_Trainee_DK_group                  | Wlm1234%  | Wlm1234%         | L3         | SanctionsTrainee      | 06        |
      | QA_L3_Fraud_Trainee_DK_group                     | Wlm1234%  | Wlm1234%         | L3         | FraudTrainee          | 06        |
      | QA_L3_Supervisor_DK_group                        | Wlm1234%  | Wlm1234%         | L3         | Supervisor            | 06        |
      | QA_International_Units_Investigator_CN_group     | Wlm1234%  | Wlm1234%         | L3         | InternationalUnitCN   | 06        |
      | QA_International_Units_Investigator_GB_group     | Wlm1234%  | Wlm1234%         | L3         | InternationalUnitGB   | 06        |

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