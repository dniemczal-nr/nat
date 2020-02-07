#mvn clean verify -Dtags="@testy123" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true


@Administration
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P3

Feature: Creates users and assign to them groups and queues

  Background:
    Scenario Outline: Create "<Login>" user and
    Given I open NetReveal Environment
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Create User"
    And I fill and submit fields on Create User page:
      | Login            | qatestuser |
      | Password         | Test1234%  |
      | Confirm Password | Test1234%  |
      | First Name       | QA         |
      | Last Name        | testuser   |
    And I fill and submit
      Examples:

