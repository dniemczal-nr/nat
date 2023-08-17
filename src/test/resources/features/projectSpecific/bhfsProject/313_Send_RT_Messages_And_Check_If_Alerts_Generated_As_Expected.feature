#mvn clean verify -Dcucumber.filter.tags="@PRO_313_Send_RT_Messages_And_Check_If_Alerts_Generated_As_Expected" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealAlertFromRtMessage
@Smoke_Tests
@PRO_313_Send_RT_Messages_And_Check_If_Alerts_Generated_As_Expected

Feature: Send RT messages and check if alerts are generated as expected

  Scenario Outline: A test to check if IDV RT messages sent from file: "<file>" are properly processed to generate alerts
    When I send xml RT messages via REST API from file "<file>" and store Response Info
    Then I assert that response to IDV RT messages sent is as expected

    Examples:
      | file                                          |
      | ./testFiles/realTimeMessages/message_test.xml |

  Scenario Outline: A test to check if WLM RT messages sent from file: "<file>" are properly processed to generate alerts
    When I send xml RT messages via REST API from file "<file>" and store Response Info
    Then I assert that response to WLM RT messages sent is as expected

    Examples:
      | file                                                  |
      | ./testFiles/realTimeMessages/message_test_wlm_cdd.xml |
