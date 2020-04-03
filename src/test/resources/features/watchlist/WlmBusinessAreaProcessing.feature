#mvn clean verify -Dtags="@BusinessAreaProcessing" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TESTAUTOAI-373" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@NetRevealAxaBAP
@BusinessAreaProcessing

Feature: To process WLM alerts by Business Area Processing

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  Scenario Outline: To process WLM alerts by Business Area Processing
    When I open menu item: "Watchlist Manager->Processing->Business Area Processing"
    And I check if batch processing is not currently running on database
    And I select "<BUSINESS AREA DROPDOWN>" from Business Area dropdown on Business Area Processing page
    And I enter "<BATCH NAME>" as Batch Name on Business Area Processing page
    And I click on Next button on Business Area Processing page
    Then I assert that the screen ID of the page contains: "sys_wlm_screen_BusinessAreaProcessingConfirmation"
    When I click Process! button on Business Area Processing Confirmation page
    Then I assert that the screen ID of the page contains: "sys_wlm_screen_BusinessAreaProcessing_succeeded"
    Then I assert that workflow action is completed successfully on Business Area Processing Succeeded page
    When I wait until "<BATCH NAME>" is no longer processing on database
    Then I assert that Number of Records for "<BATCH NAME>" is greater than 0 on Business Area Processing Succeeded page
    And I assert that Alerting Records for "<BATCH NAME>" is greater than 0 on Business Area Processing Succeeded page
    And I log out
    Examples:
     | BATCH NAME | BUSINESS AREA DROPDOWN   |
     | AT_testing | Subjects Delta Screening |