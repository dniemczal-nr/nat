#mvn clean verify -Dtags="@UsersCreation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TESTAUTOAI-373" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@NetRevealAxaUsers

Feature: Creates users and assign to them groups and queues

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @UsersCreation
  @TestCaseId:TESTAUTOAI-373
  @AXAGC-653
  Scenario Outline: Create "<Username>" user and add appropriate groups/queues assignment for that user
    When I open menu item: "Administration->Authentication->Create User"
    And I fill and submit fields "<Username>", "<Password>", "<Confirm Password>", "<First Name>", "<Last Name>", "<Home Page>" on Create User page
    Then I assert that action is completed successfully on User Details page
    When I go to tab with label "Groups" on User Details page
    And I assign groups to "<Username>" user on User Details page
    And I am on Main Menu and I open menu item "Administration->Queuing and Routing->Manage Subscribers" if "<Username>" subscribe to queues
    And I search for "<Username>" and click search button on Manage Subscribers page
    And I subscribe queues for "<Username>" user on Manage Subscribers page
    Then I assert that "<Username>" user is subscribed to correct queues on Manage Subscribers page
    When I reload queuing and routing configuration from Main Menu
    And I log out
    Examples:
      | Username                        | Password  | Confirm Password | First Name   | Last Name        | Home Page |
      | admin_AT                        | Test1234% | Test1234%        | admin_AT     | lastname_AT      | 02        |
      | qatestuser_AT                   | Test1234% | Test1234%        | Qa           | Testuser_AT      | 02        |
      | test_coe_analyst_AT             | Test1234% | Test1234%        | Coe          | Analyst_AT       | 02        |
      | test_coe_analyst2_AT            | Test1234% | Test1234%        | Coe          | Analyst2_AT      | 02        |
      | test_coe_investigator_AT        | Test1234% | Test1234%        | Coe          | Investigator_AT  | 02        |
      | test_coe_investigator2_AT       | Test1234% | Test1234%        | Coe          | Investigator2_AT | 02        |
      | test_coe_supervisor_l2_AT       | Test1234% | Test1234%        | Coe          | Supervisor_l2_AT | 02        |
      | test_entity_alert_supervisor_AT | Test1234% | Test1234%        | Entity Alert | Supervisor_AT    | 02        |
      | test_cdd_supervisor_AT          | Test1234% | Test1234%        | CDD          | Supervisor_AT    | 02        |
      | test_coe_qa_analyst_AT          | Test1234% | Test1234%        | Coe          | QA_Analyst_AT    | 02        |


#  scenario below is used for feature testing purposes
#  Scenario Outline: Adding groups/queues for already created users:
#    When I open menu item: "Administration->Authentication->Users"
#    And I set user using "<Username>", "<First Name>", "<Last Name>" fields
#    And I search and select "<Username>" on Users page
#    When I go to tab with label "Groups" on User Details page
#    And I assign groups to "<Username>" user on User Details page
#    And I am on Main Menu and I open menu item "Administration->Queuing and Routing->Manage Subscribers" if "<Username>" subscribe to queues
#    And I search for "<Username>" and click search button on Manage Subscribers page
#    And I subscribe queues for "<Username>" user on Manage Subscribers page
#    Then I assert that "<Username>" user is subscribed to correct queues on Manage Subscribers page
#    When I reload queuing and routing configuration from Main Menu
#    And I log out
#
#    Examples:
#      | Username                        | First Name   | Last Name        |
#      | admin_AT                        | admin_AT     | lastname_AT      |
#      | qatestuser_AT                   | Qa           | Testuser_AT      |
#      | test_coe_analyst_AT             | Coe          | Analyst_AT       |
#      | test_coe_analyst2_AT            | Coe          | Analyst2_AT      |
#      | test_coe_investigator_AT        | Coe          | Investigator_AT  |
#      | test_coe_investigator2_AT       | Coe          | Investigator2_AT |
#      | test_coe_supervisor_l2_AT       | Coe          | Supervisor_l2_AT |
#      | test_entity_alert_supervisor_AT | Entity Alert | Supervisor_AT    |
#      | test_cdd_supervisor_AT          | CDD          | Supervisor_AT    |
#      | test_coe_qa_analyst_AT          | Coe          | QA_Analyst_AT    |