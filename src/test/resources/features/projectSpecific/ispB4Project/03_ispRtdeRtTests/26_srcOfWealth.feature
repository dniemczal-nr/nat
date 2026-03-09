#mvn clean verify -Dcucumber.filter.tags="@26srcOfWealth" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@26srcOfWealth

Feature: Testing Source of wealth risk scenario

  Scenario Outline: I send an OB message and verify Source of wealth risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "SourceOfWealth" factor with "<srcWealth>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Source of Wealth Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | srcWealth | expected      | value | Type |
      | 80026   | 03        | KAFKA-REQUEST | 300   | C    |
      | 80026   | 04        | KAFKA-REQUEST | 0     | C    |
      | 80026   | 03        | KAFKA-REQUEST | 300   | P    |
      | 80026   | 04        | KAFKA-REQUEST | 0     | P    |
      | 80007   | 03        | KAFKA-REQUEST | 3     | C    |
      | 80007   | 04        | KAFKA-REQUEST | 0     | C    |
      | 80007   | 03        | KAFKA-REQUEST | 3     | P    |
      | 80007   | 04        | KAFKA-REQUEST | 0     | P    |
      | 80031   | 03        | KAFKA-REQUEST | 3     | C    |
      | 80031   | 04        | KAFKA-REQUEST | 0     | C    |
      | 80031   | 03        | KAFKA-REQUEST | 3     | P    |
      | 80031   | 04        | KAFKA-REQUEST | 0     | P    |
      | 00038   | 03        | KAFKA-REQUEST | 5000  | C    |
      | 00038   | 04        | KAFKA-REQUEST | 0     | C    |
      | 00038   | 03        | KAFKA-REQUEST | 5000  | P    |
      | 00038   | 04        | KAFKA-REQUEST | 0     | P    |
      | 80030   | 03        | KAFKA-REQUEST | 3     | C    |
      | 80030   | 04        | KAFKA-REQUEST | 0     | C    |
      | 80030   | 03        | KAFKA-REQUEST | 3     | P    |
      | 80030   | 04        | KAFKA-REQUEST | 0     | P    |
      | 00037   | 03        | KAFKA-REQUEST | 150   | C    |
      | 00037   | 04        | KAFKA-REQUEST | 0     | C    |
      | 00037   | 03        | KAFKA-REQUEST | 150   | P    |
      | 00037   | 04        | KAFKA-REQUEST | 0     | P    |
      | 80061   | 03        | KAFKA-REQUEST | 3     | C    |
      | 80061   | 04        | KAFKA-REQUEST | 0     | C    |
      | 80061   | 03        | KAFKA-REQUEST | 3     | P    |
      | 80061   | 04        | KAFKA-REQUEST | 0     | P    |




