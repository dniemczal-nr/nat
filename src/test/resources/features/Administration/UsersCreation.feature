#mvn clean verify -Dtags="@testy123" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true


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
    And I am on Main Menu
    And I am logging out
    Examples:
      | Login           | Password  | Confirm Password | First Name | Last Name     |
      | qatestuser1test | Test1234% | Test1234%        | QA1test    | testuser1test |
