#mvn clean verify -Dcucumber.filter.tags="@06unwantedFlag" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@06unwantedFlag

Feature: Testing Unwanted flag risk scenario

  Scenario Outline: I send an OB message and verify Unwanted flag risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "UnwantedFlag" factor with "<unwantedFlag>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Unwanted Flag Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | unwantedFlag | expected      | value   | Type |
      | 80026   | Y            | KAFKA-REQUEST | 1000000 | P    |
      | 80026   | Y            | KAFKA-REQUEST | 1000000 | C    |
      | 80026   | N            | KAFKA-REQUEST | 0       | P    |
      | 80026   | N            | KAFKA-REQUEST | 0       | C    |
      | 80007   | Y            | KAFKA-REQUEST | 1000000 | P    |
      | 80007   | Y            | KAFKA-REQUEST | 1000000 | C    |
      | 80007   | N            | KAFKA-REQUEST | 0       | P    |
      | 80007   | N            | KAFKA-REQUEST | 0       | C    |
      | 80031   | Y            | KAFKA-REQUEST | 1000000 | P    |
      | 80031   | Y            | KAFKA-REQUEST | 1000000 | C    |
      | 80031   | N            | KAFKA-REQUEST | 0       | P    |
      | 80031   | N            | KAFKA-REQUEST | 0       | C    |
      | 00038   | Y            | KAFKA-REQUEST | 1000000 | P    |
      | 00038   | Y            | KAFKA-REQUEST | 1000000 | C    |
      | 00038   | N            | KAFKA-REQUEST | 0       | P    |
      | 00038   | N            | KAFKA-REQUEST | 0       | C    |
      | 80030   | Y            | KAFKA-REQUEST | 1000000 | P    |
      | 80030   | Y            | KAFKA-REQUEST | 1000000 | C    |
      | 80030   | N            | KAFKA-REQUEST | 0       | P    |
      | 80030   | N            | KAFKA-REQUEST | 0       | C    |
      | 00037   | Y            | KAFKA-REQUEST | 1000000 | P    |
      | 00037   | Y            | KAFKA-REQUEST | 1000000 | C    |
      | 00037   | N            | KAFKA-REQUEST | 0       | P    |
      | 00037   | N            | KAFKA-REQUEST | 0       | C    |
      | 80061   | Y            | KAFKA-REQUEST | 1000000 | P    |
      | 80061   | Y            | KAFKA-REQUEST | 1000000 | C    |
      | 80061   | N            | KAFKA-REQUEST | 0       | P    |
      | 80061   | N            | KAFKA-REQUEST | 0       | C    |



