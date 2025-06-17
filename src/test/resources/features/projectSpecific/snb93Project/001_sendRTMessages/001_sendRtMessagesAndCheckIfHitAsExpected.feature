#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa293 -Dcucumber.filter.tags=@snb_apps_93_RT

@snb_apps_93
@snb_apps_93_1.1.0
@snb_apps_93_1.3.0
@snb_apps_93_1.2.0
@001_send_test_messages
@snb_apps_93_001

Feature: 001 Send test messages from test-message.xml and check if HIT as expected

  Scenario Outline: A test to check if RT messages sent from file: "<file>" are properly processed to generate alerts
    When I get Real Time messages file "<file>" from SVN and put it locally
    And I send xml RT messages via REST API from file "<file>" and store Response Info
    And I get and store RT messages data from file "<file>"
    Then I assert that response to RT messages sent is as expected

    Examples:
      | file             |
      | test-message.xml |