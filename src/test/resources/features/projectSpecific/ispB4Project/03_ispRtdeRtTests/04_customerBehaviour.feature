#mvn clean verify -Dcucumber.filter.tags="@04CustomerBehaviour" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@04CustomerBehaviour

Feature: Testing Customer behaviour scenario

  Scenario Outline: I send an OB message and verify Customer behaviour cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CustomerBehaviour" factor with "<cBeh>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Customer behaviour risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | cBeh | expected      | value | Type |
      | 80026   | 02   | KAFKA-REQUEST | 5000  | P    |
      | 80026   | 09   | KAFKA-REQUEST | 0     | P    |
      | 80026   | 02   | KAFKA-REQUEST | 5000  | C    |
      | 80007   | 02   | KAFKA-REQUEST | 5000  | P    |
      | 80007   | 09   | KAFKA-REQUEST | 0     | P    |
      | 80007   | 02   | KAFKA-REQUEST | 5000  | C    |
      | 80031   | 02   | KAFKA-REQUEST | 55000 | P    |
      | 80031   | 09   | KAFKA-REQUEST | 0     | P    |
      | 80031   | 02   | KAFKA-REQUEST | 55000 | C    |
      | 00038   | 02   | KAFKA-REQUEST | 5000  | P    |
      | 00038   | 09   | KAFKA-REQUEST | 0     | P    |
      | 00038   | 02   | KAFKA-REQUEST | 5000  | C    |
      | 80030   | 02   | KAFKA-REQUEST | 5000  | P    |
      | 80030   | 09   | KAFKA-REQUEST | 0     | P    |
      | 80030   | 02   | KAFKA-REQUEST | 5000  | C    |
      | 00037   | 02   | KAFKA-REQUEST | 5000  | P    |
      | 00037   | 02   | KAFKA-REQUEST | 5000  | C    |
      | 00037   | 09   | KAFKA-REQUEST | 0     | P    |
      | 80061   | 02   | KAFKA-REQUEST | 5000  | P    |
      | 80061   | 02   | KAFKA-REQUEST | 5000  | C    |
      | 80061   | 09   | KAFKA-REQUEST | 0     | P    |



