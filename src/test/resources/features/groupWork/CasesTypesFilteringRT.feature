#mvn clean verify -Dtags="@TESTAUTOAI-366-tabs_switching" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.247
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TESTAUTOAI-366-tabs_switching" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.247

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@TestCaseId:TESTAUTOAI-441
@AXAGC-702

Feature: Check if Case Type filtering have defined variables

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  Scenario: Case Types filtering RT
    When I open menu item: "Group Work->WLM Cases"
    Then I assert that the screen ID of the page contains: "AXAGC_Case_Search"
    When I provide and submit a search criteria on Wlm Cases page:
      | field           | value      |
      | Case Identifier | %1%        |
      | Case Type       | PEP        |
      | Source Type     | WLM RT     |
    And I provide and submit a search criteria on Wlm Cases page:
      | field           | value      |
      | Case Identifier | %1%        |
      | Case Type       | Other      |
      | Source Type     | WLM BATCH  |
    And I provide and submit a search criteria on Wlm Cases page:
      | field           | value      |
      | Case Identifier | %1%        |
      | Case Type       | Sanctions  |
      | Source Type     | WLM BATCH  |
    And I sort Case Age column table on Wlm Cases page
    And I open first available case on Wlm Cases page
#    Then I assert that the screen ID of the page contains: "AXA_GC__WLM_iCaseDetails"
    Then I assert that there is no error message on Common NetReveal page
    And I log out