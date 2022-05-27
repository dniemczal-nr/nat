#mvn clean verify -Dtags="@80" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0732 -Dheadless=true
#mvn clean verify -Dtags="@80-3a" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247 -Dheadless=false
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@80-3a" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@LostEmailsManagerScreen
@EBE000320-2299
@ignore
@NetReveal
@P2
@80

Feature: Tests for Lost Emails Manager - new feature

  Background:
    Given I open NetReveal Environment

  @80-1
  @Positive
  Scenario: Verifying if user with correct permission can access Group Work -> Lost Email Manager screen
    When I log into NetReveal as "qa_lost_emails_manager_1"
    And I am on Main Menu
    Then I assert that I can open menu item: "Group Work->Lost Email Manager"
    When I am on Main Menu
    Then I assert that I can open menu item: "Help->About"
    When I click button with label: "OK"
    And I wait here for: "2" seconds
    And I am on Main Menu
    Then I assert that I cannot open menu item: "My Work"
    And I assert that I cannot open menu item: "Back Office"
    And I assert that I cannot open menu item: "Dashboards"
    And I assert that I cannot open menu item: "Administration"
    And I assert that I cannot open menu item: "Application Builder"
    And I assert that I cannot open menu item: "Workflow Configurator"
    And I assert that I cannot open menu item: "Watchlist Manager"
    And I assert that I cannot open menu item: "Scenario Manager"
    And I assert that I cannot open menu item: "Scenario Manager - AML Suspicious Activity"
    And I assert that I cannot open menu item: "Scenario Manager - CDD"
    And I assert that I cannot open menu item: "Scenario Manager - Correspondent Banking"
    And I assert that I cannot open menu item: "Services Manager"
    And I assert that I cannot open menu item: "Command And Control"
    And I assert that I cannot open menu item: "Optimization"
    And I assert that I cannot open menu item: "Performance procedures"
    When I open menu item: "Group Work->Lost Email Manager"
    Then I assert that screen ID of the page contains: "NORD_Email_Manager"
    And I am on Main Menu
    And I log out

  @80-2
  @Negative
  Scenario: Verifying if user with incorrect permission cannot access Group Work -> Lost Email Manager screen
    When I log into NetReveal as "qa_lost_emails_l2_investigator_1"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "Group Work->Lost Email Manager"
    And I log out