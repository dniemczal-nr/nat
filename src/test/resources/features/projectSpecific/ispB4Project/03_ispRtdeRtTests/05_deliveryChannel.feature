#mvn clean verify -Dcucumber.filter.tags="@05deliveryChannel" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@05deliveryChannel

Feature: Testing Delivery channel risk scenario

  Scenario Outline: I send an OB message and verify Delivery channel risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "Channel" factor with "<channel>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Delivery Channel Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | channel | expected      | value | Type |
      | 80026   | 02      | KAFKA-REQUEST | 55000 | P    |
      | 80026   | 02      | KAFKA-REQUEST | 55000 | C    |
      | 80026   | 01      | KAFKA-REQUEST | 0     | C    |
      | 80007   | 02      | KAFKA-REQUEST | 1     | P    |
      | 80007   | 02      | KAFKA-REQUEST | 1     | C    |
      | 80007   | 01      | KAFKA-REQUEST | 0     | C    |
      | 80031   | 02      | KAFKA-REQUEST | 1     | P    |
      | 80031   | 02      | KAFKA-REQUEST | 1     | C    |
      | 80031   | 01      | KAFKA-REQUEST | 0     | C    |
      | 00038   | 02      | KAFKA-REQUEST | 1     | P    |
      | 00038   | 02      | KAFKA-REQUEST | 1     | C    |
      | 00038   | 01      | KAFKA-REQUEST | 0     | C    |
      | 80030   | 02      | KAFKA-REQUEST | 1     | P    |
      | 80030   | 02      | KAFKA-REQUEST | 1     | C    |
      | 80030   | 01      | KAFKA-REQUEST | 0     | C    |
      | 00037   | 02      | KAFKA-REQUEST | 1     | P    |
      | 00037   | 02      | KAFKA-REQUEST | 1     | C    |
      | 00037   | 01      | KAFKA-REQUEST | 0     | C    |
      | 80061   | 02      | KAFKA-REQUEST | 1     | P    |
      | 80061   | 02      | KAFKA-REQUEST | 1     | C    |
      | 80061   | 01      | KAFKA-REQUEST | 0     | C    |



