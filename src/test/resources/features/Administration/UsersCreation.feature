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
  Scenario Outline: Create "<Login>" user and add appropriate groups/queues assignment for that user
    When I open menu item: "Administration->Authentication->Create User"
    And I fill and submit fields "<Login>" and "<Password>" and "<Confirm Password>" and "<First Name>" and "<Last Name>" on Create User page
    Then I assert that action is completed successfully on User Details page
    When I go to tab with label "Groups" on User Details page
    And I assign groups to "<Login>" user on User Details page
    And I am on Main Menu
    And I am logging out
    Examples:
      | Login              | Password  | Confirm Password | First Name | Last Name |
      #| qatestuserX       | Test1234% | Test1234%        | QaX        | TestuserX |
      | test_coe_analystX9 | Test1234% | Test1234%        | CoeX       | AnalystX  |

  @TESTAUTOAI-373-helper
  Scenario: To add groups/queues to the user
    When I open menu item: "Administration->Authentication->User"
    When I go to tab with label "Groups" on User Details page
    And I assign groups to "test_coe_analystX8" user on User Details page
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    And I search for "test_coe_analystX8" user and click search button on Manage Subscribers page
    And I subscribe queues for "test_coe_analystX8" user on Manage Subscribers page
