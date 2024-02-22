#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromRtMessage" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealAlertFromRtMessage

Feature: Send RT messages and check if alerts are generated as expected

  Scenario Outline: A test to check if RT messages sent from file: "<file>" are properly processed to generate alerts
    When I get Real Time messages file "<file>" from SVN and put it locally
    And I send xml RT messages via REST API from file "<file>" and store Response Info
    And I get and store RT messages data from file "<file>"
    Then I assert that response to RT messages sent is as expected
    When I get from DB and store alerts that have just been generated from RT messages
    And I verify data in DB for RT alerts generated from file "<file>" and store results
    And I save stored alerts in csv file with "deltaVsFullRtAlerts" name, put it locally in "RT Alerts History" test files and remember as "rtAlertsFile"
    And I create new directory with current Jenkins Build Info as name in SVN "RT Alerts History" folder
    And I put file "remembered:rtAlertsFile" from "RT Alerts History" local test files to SVN "inJenkinsBuildFolder:RT Alerts History" folder replacing it if exists
    Then I assert that selected data for generated RT alert in DB is the same as that in XML messages file

    Examples:
      | file                              |
      | REST_MSG_WLM_DELTA_CHECKS_NEW.txt |