#mvn clean verify -Dtags="@UsersCreation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@UsersCreation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159

@NetRevealAxaUsers

Feature: Creates users and assign to them groups and queues

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin_core"
    And I am on Main Menu

  @UsersCreation
    @TestCaseId:TESTAUTOAI-373
    @AXAGC-653
  Scenario Outline: Create "<Username>" user and assign appropriate groups for that user
    When I open menu item: "Administration->Authentication->Create User"
    And I fill and submit fields "<Username>", "<Password>", "<Confirm Password>", "<First Name>", "<Last Name>", "<Home Page>" on Create User page
#    Then I assert that action is completed successfully or that user has been already created on User Details page
    When I am on Main Menu
    And I open menu item: "Administration->Authentication->User"
    And I search and open user details for "<Username>" on User List page
    And I go to tab with label "Groups" on User Details page
    And I assign groups to "<Username>" user on User Details page
    And I log out
    Examples:
      | Username                            | Password  | Confirm Password | First Name | Last Name            | Home Page |
      | admin_AT                            | Test1234% | Test1234%        | admin_AT   | lastname_AT          | 02        |
      | qatestuser_AT                       | Test1234% | Test1234%        | Qa         | Testuser_AT          | 02        |
      | test_coe_analyst_AT                 | Test1234% | Test1234%        | Coe        | Analyst_AT           | 06        |
      | test_coe_analyst2_AT                | Test1234% | Test1234%        | Coe        | Analyst2_AT          | 06        |
      | test_coe_investigator_AT            | Test1234% | Test1234%        | Coe        | Investigator_AT      | 02        |
      | test_coe_investigator2_AT           | Test1234% | Test1234%        | Coe        | Investigator2_AT     | 02        |
      | test_coe_supervisor_l2_AT           | Test1234% | Test1234%        | Coe        | Supervisor_l2_AT     | 02        |
      | test_coe_qa_analyst_AT              | Test1234% | Test1234%        | Coe        | QA_Analyst_AT        | 06        |
      | test_entity_alert_supervisor_AT     | Test1234% | Test1234%        | WLM        | Entity Supervisor_AT | 02        |
      | test_cdd_supervisor_WP_AT           | Test1234% | Test1234%        | Cdd        | Supervisor_WP_AT     | 02        |
      | test_cdd_entity_alert_supervisor_AT | Test1234% | Test1234%        | Cdd        | Supervisor_AT        | 02        |
      | test_cdd_investigator_AT            | Test1234% | Test1234%        | Cdd        | Investigator_AT      | 02        |
      | test_cdd_amlo_AT                    | Test1234% | Test1234%        | Cdd        | Amlo_AT              | 02        |
      | test_cdd_investigator_cdd_queues_AT | Test1234% | Test1234%        | Cdd Queues | Investigator_AT      | 02        |
      | test_cdd_investigator_odd_queues_AT | Test1234% | Test1234%        | Odd Queues | Investigator_AT      | 02        |
      | test_aml_alert_analyst_AT           | Test1234% | Test1234%        | AML        | Analyst_AT           | 06        |
      | test_aml_entity_investigator_AT     | Test1234% | Test1234%        | AML        | Investigator_AT      | 02        |
      | test_aml_entity_alert_supervisor_AT | Test1234% | Test1234%        | AML        | Supervisor_AT        | 02        |
      | test_aml_alert_supervisor_AT        | Test1234% | Test1234%        | AML Coe    | Alert Supervisor_AT  | 06        |
      | test_it_admin_AT                    | Test1234% | Test1234%        | IT         | Admin_AT             | 02        |
      | test_group_compliance_AT            | Test1234% | Test1234%        | Group      | Compliance_AT        | 02        |
      | test_entity_qa_analyst_AT           | Test1234% | Test1234%        | WLM        | Entity_QA_Analyst_AT | 02        |
      | test_aml_entity_qa_analyst_AT       | Test1234% | Test1234%        | AML        | Entity_QA_Analyst_AT | 02        |
      | test_cdd_entity_qa_analyst_AT       | Test1234% | Test1234%        | Cdd        | Entity_QA_Analyst_AT | 02        |
      | test_aml_coe_qa_analyst_AT          | Test1234% | Test1234%        | AML Coe    | QA_Analyst_AT        | 06        |

  @UsersCreation
  Scenario Outline: Assign appropriate queues for "<Username>" user
    When I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I set user using "<Username>", "<First Name>", "<Last Name>" fields
    And I search for user and click search button on Manage Subscribers page
    And I subscribe queues for "<Username>" user on Manage Subscribers page
    Then I assert that "<Username>" user is subscribed to correct queues on Manage Subscribers page
    When I set priorities for queues on Manage Subscribers page
    Then I assert that priorities are set correctly on Manage Subscribers page
    When I reload queuing and routing configuration from Main Menu
    And I log out
    Examples:
      | Username                            | First Name | Last Name        |
      | admin_AT                            | admin_AT   | lastname_AT      |
      | test_coe_analyst_AT                 | Coe        | Analyst_AT       |
      | test_coe_analyst2_AT                | Coe        | Analyst2_AT      |
      | test_coe_investigator_AT            | Coe        | Investigator_AT  |
      | test_coe_investigator2_AT           | Coe        | Investigator2_AT |
      | test_cdd_investigator_AT            | Cdd        | Investigator_AT  |
      | test_cdd_investigator_cdd_queues_AT | Cdd Queues | Investigator_AT  |
      | test_cdd_investigator_odd_queues_AT | Odd Queues | Investigator_AT  |
      | test_aml_alert_analyst_AT           | AML        | Analyst_AT       |