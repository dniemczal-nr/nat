#mvn clean verify -Dcucumber.filter.tags="@15noSafeDepositBoxes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@15noSafeDepositBoxes

Feature: Testing Number of safe deposit boxes risk scenario

  Scenario Outline: I send an OB message and verify Number of safe deposit boxes risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "NoSafeDepositBoxes" factor with "<safeDepositBoxes>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Number of safe deposit boxes Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | safeDepositBoxes | expected      | value | Type |
      | 80026   | 0                | KAFKA-REQUEST | 0     | P    |
      | 80026   | 1                | KAFKA-REQUEST | 150   | P    |
      | 80026   | 1                | KAFKA-REQUEST | 150   | C    |
      | 80007   | 0                | KAFKA-REQUEST | 0     | P    |
      | 80007   | 1                | KAFKA-REQUEST | 1     | P    |
      | 80007   | 1                | KAFKA-REQUEST | 1     | C    |
      | 80031   | 0                | KAFKA-REQUEST | 0     | P    |
      | 80031   | 1                | KAFKA-REQUEST | 1     | P    |
      | 80031   | 1                | KAFKA-REQUEST | 1     | C    |
      | 00038   | 0                | KAFKA-REQUEST | 0     | P    |
      | 00038   | 1                | KAFKA-REQUEST | 1     | P    |
      | 00038   | 1                | KAFKA-REQUEST | 1     | C    |
      | 80030   | 0                | KAFKA-REQUEST | 0     | P    |
      | 80030   | 1                | KAFKA-REQUEST | 1     | P    |
      | 80030   | 1                | KAFKA-REQUEST | 1     | C    |
      | 00037   | 0                | KAFKA-REQUEST | 0     | P    |
      | 00037   | 1                | KAFKA-REQUEST | 1     | P    |
      | 00037   | 1                | KAFKA-REQUEST | 1     | C    |
      | 80061   | 0                | KAFKA-REQUEST | 0     | P    |
      | 80061   | 1                | KAFKA-REQUEST | 1     | P    |
      | 80061   | 1                | KAFKA-REQUEST | 1     | C    |




