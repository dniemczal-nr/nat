#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromRtMessage" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity

Feature: Send RT messages and check if alerts are generated as expected

  Background:
    Given I open NetReveal Environment

  @NetRevealAlertFromRtMessage
  Scenario Outline: A test to check if RT messages sent are properly processed to generate alerts
    When I send xml RT messages via REST API from file "./testFiles/externalScripts/testMessages.txt" and store Response Info
    And I get and store expected RT messages results from file "./testFiles/externalScripts/testMessages.txt"
    Then I assert that response to RT messages sent is as expected
    When I get from DB and store list of alerts that have just been generated from RT messages
    Then I assert that selected data for generated RT alert in DB is the same as that in XML RT message sent

    Examples:
      | user  |
      | admin |
