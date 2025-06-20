#mvn clean verify -Dcucumber.filter.tags="@12positionHeld" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@12positionHeld

Feature: Testing Position held risk scenario

  Scenario Outline: I send an OB message and verify Position held risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "PositionHeld" factor with "<posHeld>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Position Held Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | posHeld | expected      | value | Type |
      | ALEXBANKCB | 01      | KAFKA-REQUEST | 1500  | P    |
      | ALEXBANKCB | 04      | KAFKA-REQUEST | 0     | P    |
      | ALEXBANKCB | 01      | KAFKA-REQUEST | 0     | C    |



