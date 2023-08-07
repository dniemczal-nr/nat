#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromRtMessage" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealAlertFromRtMessage

Feature: Send RT messages and check if alerts are generated as expected

  Scenario Outline: A test to check if IDV RT messages sent from file: "<file>" are properly processed to generate alerts
    When I send xml RT messages via REST API from file "<file>" and store Response Info
    Then I assert that response to IDV RT messages sent is as expected
    #And I get and store expected RT messages results from file "<file>"

    #When I get from DB and store list of alerts that have just been generated from RT messages
    #Then I assert that selected data for generated RT alert in DB is the same as that in XML RT message sent

    Examples:
      | file                                          |
      | ./testFiles/realTimeMessages/message_test.xml |

  Scenario Outline: A test to check if WLM RT messages sent from file: "<file>" are properly processed to generate alerts
    When I send xml RT messages via REST API from file "<file>" and store Response Info
    Then I assert that response to WLM RT messages sent is as expected
    #And I get and store expected RT messages results from file "<file>"

    #When I get from DB and store list of alerts that have just been generated from RT messages
    #Then I assert that selected data for generated RT alert in DB is the same as that in XML RT message sent

    Examples:
      | file                                              |
      | ./testFiles/realTimeMessages/message_test_wlm.xml |