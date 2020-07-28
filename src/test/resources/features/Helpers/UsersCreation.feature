#mvn clean verify -Dtags="@CreateUserAndAddGroups" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0732 -Dheadless=true -Dthreads=2
#mvn clean verify -Dtags="@CreateUserAndAddGroups" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247 -Dheadless=true -Dthreads=2
  #mvn clean verify -Dcucumber.tags=@3-1 -Dapplication.hostname=IEDC1NKMDEVV0732 -Dapplication.port=9090 -Dbrowser=firefox -Dmaximise=true -Dresolution=1920x1080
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
      | Time Zone        | <Time Zone>        |
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I search and open user details for "<Username>" on User List page
    And I go to tab with label "Groups" on User Details page
    And I assign groups to "<Username>" user on User Details page
    And I am on Main Menu
    And I log out
    Examples:
      | Username                                 | Password     | Confirm Password | First Name       | Last Name               | Home Page | Time Zone       |
#      | admin_AT                            | Test1234%    | Test1234%        | admin_AT         | lastname_AT             | 02        | Poland, 1:0 GMT |
#      | qa_tasks_l2_supervisor_3_pl         | Password123! | Password123!     | qa_tasks_l2      | supervisor_3_pl         | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l2_investigator_3_pl       | Password123! | Password123!     | qa_tasks_l2      | investigator_3_pl       | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l3_supervisor_3_pl         | Password123! | Password123!     | qa_tasks_l3      | supervisor_3_pl         | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l3_fraud_investigator_3_pl | Password123! | Password123!     | qa_tasks_l3      | fraud_investigator_3_pl | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l2_supervisor_3_de         | Password123! | Password123!     | qa_tasks_l2      | supervisor_3_de         | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l2_investigator_3_de       | Password123! | Password123!     | qa_tasks_l2      | investigator_3_de       | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l3_supervisor_3_de         | Password123! | Password123!     | qa_tasks_l3      | supervisor_3_de         | 06        | Poland, 1:0 GMT |
#      | qa_tasks_l3_fraud_investigator_3_de | Password123! | Password123!     | qa_tasks_l3      | fraud_investigator_3_de | 06        | Poland, 1:0 GMT |
#      | qa_4eyesrules_l1_investigator_1          | Password123! | Password123!     | qa_4eyesrules_l1 | investigator_1          | 06        | Poland, 1:0 GMT |
#      | qa_4eyesrules_l2_investigator_1          | Password123! | Password123!     | qa_4eyesrules_l2 | investigator_1          | 06        | Poland, 1:0 GMT |
#      | qa_4eyesrules_l3_fraud_investigator_1    | Password123! | Password123!     | qa_4eyesrules_l3 | fraud_investigator_1    | 06        | Poland, 1:0 GMT |
#      | qa_4eyesrules_l3_sanction_investigator_1 | Password123! | Password123!     | qa_4eyesrules_l3 | sanction_investigator_1 | 06        | Poland, 1:0 GMT |
      | qa_tasks_l3_supervisor_8_pl              | Password123! | Password123!     | qa_tasks_l3      | supervisor_8_pl          | 06        | Poland, 1:0 GMT |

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