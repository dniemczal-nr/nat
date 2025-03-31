#mvn clean verify -Dcucumber.filter.tags="@48cashTurnover" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@48cashTurnover

Feature: Testing Cash Turnover risk scenario

  Scenario Outline: I send an OB message and verify Cash Turnover risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CashTurnover" factor with "<cshTurnover>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Cash Turnover Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | cshTurnover | expected      | value | Type |
      | 80026   | Y           | KAFKA-REQUEST | 0     | P    |
      | 80026   | Y           | KAFKA-REQUEST | 0     | C    |
      | 80026   | N           | KAFKA-REQUEST | 0     | P    |
      | 80026   | N           | KAFKA-REQUEST | 0     | C    |
      | 80007   | Y           | KAFKA-REQUEST | 0     | P    |
      | 80007   | Y           | KAFKA-REQUEST | 0     | C    |
      | 80007   | N           | KAFKA-REQUEST | 0     | P    |
      | 80007   | N           | KAFKA-REQUEST | 0     | C    |
      | 00038   | Y           | KAFKA-REQUEST | 0     | P    |
      | 00038   | Y           | KAFKA-REQUEST | 0     | C    |
      | 00038   | N           | KAFKA-REQUEST | 0     | P    |
      | 00038   | N           | KAFKA-REQUEST | 0     | C    |
      | 80031   | Y           | KAFKA-REQUEST | 5000  | P    |
      | 80031   | Y           | KAFKA-REQUEST | 5000  | C    |
      | 80031   | N           | KAFKA-REQUEST | 0     | P    |
      | 80031   | N           | KAFKA-REQUEST | 0     | C    |
      | 00037   | Y           | KAFKA-REQUEST | 0     | P    |
      | 00037   | Y           | KAFKA-REQUEST | 0     | C    |
      | 00037   | N           | KAFKA-REQUEST | 0     | P    |
      | 00037   | N           | KAFKA-REQUEST | 0     | C    |
      | 80030   | Y           | KAFKA-REQUEST | 0     | P    |
      | 80030   | Y           | KAFKA-REQUEST | 0     | C    |
      | 80030   | N           | KAFKA-REQUEST | 0     | P    |
      | 80030   | N           | KAFKA-REQUEST | 0     | C    |
      | 80061   | Y           | KAFKA-REQUEST | 0     | P    |
      | 80061   | Y           | KAFKA-REQUEST | 0     | C    |
      | 80061   | N           | KAFKA-REQUEST | 0     | P    |
      | 80061   | N           | KAFKA-REQUEST | 0     | C    |
