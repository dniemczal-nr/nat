#mvn clean verify -Dcucumber.filter.tags="@12positionHeld" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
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
      | orgUnit | posHeld | expected      | value | Type |
      | 80026   | 01      | KAFKA-REQUEST | 1500  | P    |
      | 80026   | 04      | KAFKA-REQUEST | 0     | P    |
      | 80026   | 01      | KAFKA-REQUEST | 0     | C    |
      | 80007   | 01      | KAFKA-REQUEST | 1500  | P    |
      | 80007   | 04      | KAFKA-REQUEST | 0     | P    |
      | 80007   | 01      | KAFKA-REQUEST | 0     | C    |
      | 80031   | 01      | KAFKA-REQUEST | 1500  | P    |
      | 80031   | 04      | KAFKA-REQUEST | 0     | P    |
      | 80031   | 01      | KAFKA-REQUEST | 0     | C    |
      | 00038   | 01      | KAFKA-REQUEST | 150   | P    |
      | 00038   | 04      | KAFKA-REQUEST | 0     | P    |
      | 00038   | 01      | KAFKA-REQUEST | 0     | C    |
      | 80030   | 01      | KAFKA-REQUEST | 1500  | P    |
      | 80030   | 04      | KAFKA-REQUEST | 0     | P    |
      | 80030   | 01      | KAFKA-REQUEST | 0     | C    |
      | 00037   | 01      | KAFKA-REQUEST | 150   | P    |
      | 00037   | 04      | KAFKA-REQUEST | 0     | P    |
      | 00037   | 01      | KAFKA-REQUEST | 0     | C    |
      | 80061   | 01      | KAFKA-REQUEST | 150   | P    |
      | 80061   | 04      | KAFKA-REQUEST | 0     | P    |
      | 80061   | 01      | KAFKA-REQUEST | 0     | C    |



