#mvn clean verify -Dtags="@87" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0732 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@87" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@EBE000320-2658
@ignore
@NetReveal
@P2
@87
@EBE000320-2856

Feature: Queues definition page is accessible from Manage Subscribers option for L1/L2 supervisors

  Background:
    Given I open NetReveal Environment

  @87-1
  @Positive
  Scenario Outline: Check if access to queues definition is not possible through Manage Queues screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Queues"
    Then I assert that screen ID of the page contains: "wqr_manage_queues_screen"
    When I select "WL_Trx_Alert" from Entity dropdown on Manage Queues screen
    And I click button with label: "Search"
    Then I assert that listed queues in Matching Queues section do not contain hyperlinks on Manage Queues screen
    And I am on Main Menu
    And I log out
    Examples:
      | User                     |
      | qa_tasks_l1_supervisor_2 |
      | qa_tasks_l2_supervisor_7 |

  @87-2
  @Positive
  Scenario Outline: Check if access to queues definition is not possible through Manage Subscribers screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Subscribers"
    Then I assert that screen ID of the page contains: "wqr_manage_subscribers_screen"
    When I search for user "<Search User>" on Manage Subscribers screen
#    And I click on first hyperlink from Candidate Queues section on Manage Subscribers screen
    Then I assert that hyperlinks in subscribed or candidate queues are not present on Manage Subscribers screen
    And I assert that I see an error or warning message
    And I am on Main Menu
    And I log out
    Examples:
      | User                     | Search User              |
      | qa_tasks_l1_supervisor_2 | qa_tasks_l2 supervisor_7 |
      | qa_tasks_l2_supervisor_7 | qa_tasks_l1 supervisor_2 |