#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromRtMessage" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@snb_apps_93_RT
@Background
@GenerateNewAlerts
@snb_apps_93_RT

Feature: Send RT messages and check if alerts are generated as expected

  Scenario Outline: A test to check if RT messages sent from file: "<file>" are properly processed to generate alerts
    When I get Real Time messages file "<file>" from SVN and put it locally
    And I send xml RT messages via REST API from file "<file>" and store Response Info
    And I get and store RT messages data from file "<file>"
    Then I assert that response to RT messages sent is as expected

    Examples:
      | file             |
      | test-message.xml |