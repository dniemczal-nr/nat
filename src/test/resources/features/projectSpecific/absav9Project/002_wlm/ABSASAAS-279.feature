#mvn clean verify -Dcucumber.filter.tags="@mk_testing" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@mk_testing
@regression_test
#@tz_testing

Feature: Send RT messages and check if alerts are generated as expected

  Scenario Outline: A test to check if RT messages sent from file: "<file>" are properly processed to generate alerts
    When I send WLM xml RT messages via REST API from file "<file>" and store Response Info
    Then I assert that WLM response has hit
    When I send CDD xml RT messages via REST API from file "<file_cdd>" and store Response Info
    Then I assert that "channelRiskScore" has a score


    Examples:
      | file         | file_cdd     |
      | test_wlm.txt | test_cdd.txt |
