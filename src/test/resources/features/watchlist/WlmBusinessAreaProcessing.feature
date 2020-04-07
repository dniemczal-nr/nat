#mvn clean verify -Dtags="@BusinessAreaProcessing" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.159
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TESTAUTOAI-373" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@NetRevealAxaBAP
@BusinessAreaProcessing

Feature: To process WLM alerts by Business Area Processing

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin_at"
    And I am on Main Menu

  Scenario Outline: To process WLM alerts by Business Area Processing
    When I open menu item: ""Watchlist Manager->Processing->Business Area Processing"
#    And I check if batch processing is not currently running on database
#  (query: select bi.batch_name, bi.batch_state, ba.name from batch_info bi left outer join business_areas ba on ba.id=bi.business_area_id where batch_state not in (-5,-10); - to be modified to return only one value)
    And I select "Subject Delta Screening" from Business Area dropdown on Business Area Processing page
#    And I enter <"Batch Name"> as Batch Name on Business Area Processing page
#    And I click on Next button on Business Area Processing page
#    Then I assert that the screen ID contains: sys_wlm_screen_BusinessAreaProcessingConfirmation
#    When I click Process! button on Business Area Processing Confirmation page
#    Then I assert that workflow action is completed successfully
#    When I click on refresh button until End Time column is not empty for <"Batch Name"> (+ today's date eventually) on Business Area Processing Succeeded page
#  (sorting via Start time starting from newest may be required for environments that have more than 20 processing runs already done)
#  or
#    When I query database until <"Batch Name"> is no longer processing
#  ( select bi.batch_name from batch_info bi left outer join business_areas ba on ba.id=bi.business_area_id where batch_state not in (-5,-10) and batch_name = "<Batch Name">;
#    Then I assert that Number of Records for <"Batch Name"> (+ today's date eventually) is greater than 0 on Business Area Processing Succeeded page
#    And I assert that Alerting Records for <"Batch Name"> (+ today's date eventually) is greater than 0 on Business Area Processing Succeeded page
    And I log out
    Examples:
     | abc |