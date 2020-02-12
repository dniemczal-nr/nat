#mvn clean verify -Dtags="@TESTAUTOAI-373" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TESTAUTOAI-373" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226


@Administration
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P3

Feature: Creates users and assign to them groups and queues

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @TESTAUTOAI-373
  @AXAGC-653
  Scenario Outline: Create "<Username>" user and add appropriate groups/queues assignment for that user
    When I open menu item: "Administration->Authentication->Create User"
    And I fill and submit fields "<Username>" and "<Password>" and "<Confirm Password>" and "<First Name>" and "<Last Name>" on Create User page
    Then I assert that action is completed successfully on User Details page
    When I go to tab with label "Groups" on User Details page
    And I assign groups to "<Username>" user on User Details page
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I search for "<Username>" user and click search button on Manage Subscribers page
    And I subscribe queues for "<Username>" user on Manage Subscribers page
    Then I assert that "<Username>" user is subscribed to correct queues on Manage Subscribers page
    When I set priority for subscribed queues on Manage Subscribers page
    Then I assert that priority is set correctly for "<Username>" user on Manage Subscribers page
    When I am on Main Menu
    And I am logging out
    Examples:
      | Username                      | Password  | Confirm Password | First Name   | Last Name        |
      | qatestuserY                    | Test1234% | Test1234%        | Qa           | Testuser_ATY      |
      | test_coe_analystY              | Test1234% | Test1234%        | Coe          | Analyst_ATY       |
      | test_coe_analyst2Y             | Test1234% | Test1234%        | Coe          | Analyst2_ATY      |
      | test_coe_analyst3Y             | Test1234% | Test1234%        | Coe          | Analyst3_ATY      |
      | test_coe_analyst4Y             | Test1234% | Test1234%        | Coe          | Analyst4_ATY      |
      | test_coe_investigatorY         | Test1234% | Test1234%        | Coe          | Investigator_ATY  |
      | test_coe_supervisor_l2Y        | Test1234% | Test1234%        | Coe          | Supervisor_l2_ATY |
      | test_entity_alert_supervisorY  | Test1234% | Test1234%        | Entity Alert | Supervisor_ATY    |

  @TESTAUTOAI-373-helper
  Scenario: To add groups/queues to the user
    When I open menu item: "Administration->Authentication->User"
    When I go to tab with label "Groups" on User Details page
    And I assign groups to "test_coe_analystX8" user on User Details page
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I search for "test_coe_analystX8" user and click search button on Manage Subscribers page
    And I subscribe queues for "test_coe_analystX8" user on Manage Subscribers page
    And I assert that "test_coe_analystX8" user is subscribed to correct queues on Manage Subscribers page