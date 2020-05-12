#mvn clean verify -Dtags="@BusinessAreaProcessing" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TESTAUTOAI-373" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@NetRevealAxa
@NetReveal
@P2
@WatchlistManager
@GoldenGoal
@AXAGC-1248
@TestCaseId:TESTAUTO-487

Feature: To check if button caption for importing Standard Lists is missing

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  Scenario: To check if button caption for importing Standard Lists is missing
    When I open menu item: "Watchlist Manager->List->Standard List"
    Then I assert that the screen ID of the page contains: "sys_wlm_screen_SelectList"
    When I click on first list from List section on Standard List Manager page
    Then I assert that the screen ID of the page contains: "sys_wlm_screen_CommonList"
    When I click on Import List button on Common List page
    Then I assert that the screen ID of the page contains: "sys_wlm_screen_stdlistimport_transformertype"
    When I click on Next button on Import Transformer Type page
    Then I assert that the screen ID of the page contains: "sys_wlm_screen_stdlistimport_filedetails"
    And I assert that Entire File Path contains "Choose file" caption on Import Transformer Type page
    And I log out