#mvn clean verify -Dtags="@115" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@115" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64

@EBE000320-3811
@ignore
@NetReveal
@P2
@115
@EBE000320-3834

Feature: Check that user have mass rebuild index button available on FACTIVAPFA and CPL Lists

  Background:
    Given I open NetReveal Environment

  @115-1
    @positive
  Scenario: Check that Watchlist Manager user have mass rebuild index button available on FACTIVAPFA list
    When I log into NetReveal as "qa_watchlist_administrator_2"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->DowJones PFA"
    Then I assert that screen ID of the page contains: "sys_wlm_screen_SelectList"
    When I click on link with text: "FACTIVA PFA"
    Then I assert that screen ID of the page contains: "sys_wlm_screen_CommonList"
    And I assert that Rebuild Indexes button is present on DowJones PFA screen
    And I am on Main Menu
    And I log out

  @115-2
    @positive
  Scenario: Check that Watchlist Manager user have mass rebuild index button available on Cancelled Payment List
    When I log into NetReveal as "qa_watchlist_administrator_2"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    Then I assert that screen ID of the page contains: "sys_wlm_screen_SelectList"
    When I click on link with text: "Cancelled Payments list"
    Then I assert that screen ID of the page contains: "sys_wlm_screen_CommonList"
    And I assert that Rebuild Indexes button is present on Standard Lists screen
    And I am on Main Menu
    And I log out