#mvn clean verify -Dcucumber.filter.tags="@mk_testing" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@mk_testing
@regression_test

Feature: Send RT messages and check if alerts are generated as expected

  Scenario Outline: A test to check if RT messages sent from file: "<file>" are properly processed to generate alerts
    When I send xml RT messages via REST API from file "<file>" and store Response Info
#    And I get and store RT messages data from file "<file>"
#    Then I assert that response to RT messages sent is as expected


    Examples:
      | file                              |
      | test_cdd.txt |
