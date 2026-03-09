#mvn clean verify -Dcucumber.filter.tags="@10relevantLinks" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@10relevantLinks

Feature: Testing Relevant links risk scenario

  Scenario Outline: I send an OB message and verify Relevant links risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "RelevantLink" factor with "<rLinks>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Relevant Links Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | rLinks      | expected      | value  | Type |
      | 80026   | AF          | KAFKA-REQUEST | 55000  | P    |
      | 80026   | AF          | KAFKA-REQUEST | 55000  | C    |
      | 80026   | FR          | KAFKA-REQUEST | 0      | P    |
      | 80026   | FR,AF,IT,PL | KAFKA-REQUEST | 55000  | C    |
      | 80007   | AG          | KAFKA-REQUEST | 1500   | P    |
      | 80007   | AG          | KAFKA-REQUEST | 1500   | C    |
      | 80007   | FR          | KAFKA-REQUEST | 0      | P    |
      | 80007   | FR,AR,IS,AG | KAFKA-REQUEST | 1500   | C    |
      | 80031   | AF          | KAFKA-REQUEST | 55000  | P    |
      | 80031   | AF          | KAFKA-REQUEST | 55000  | C    |
      | 80031   | FR          | KAFKA-REQUEST | 0      | P    |
      | 80031   | FR,AF,IT,PL | KAFKA-REQUEST | 55000  | C    |
      | 00038   | AF          | KAFKA-REQUEST | 150000 | P    |
      | 00038   | AF          | KAFKA-REQUEST | 150000 | C    |
      | 00038   | FR          | KAFKA-REQUEST | 0      | P    |
      | 00038   | FR,AF,IT,PL | KAFKA-REQUEST | 150000 | C    |
      | 80030   | AF          | KAFKA-REQUEST | 150000 | P    |
      | 80030   | AF          | KAFKA-REQUEST | 150000 | C    |
      | 80030   | FR          | KAFKA-REQUEST | 0      | P    |
      | 80030   | FR,AF,IT,PL | KAFKA-REQUEST | 150000 | C    |
      | 00037   | AF          | KAFKA-REQUEST | 150000 | P    |
      | 00037   | AF          | KAFKA-REQUEST | 150000 | C    |
      | 00037   | FR          | KAFKA-REQUEST | 0      | P    |
      | 00037   | FR,AF,IT,PL | KAFKA-REQUEST | 150000 | C    |
      | 80061   | AF          | KAFKA-REQUEST | 150000 | P    |
      | 80061   | AF          | KAFKA-REQUEST | 150000 | C    |
      | 80061   | FR          | KAFKA-REQUEST | 0      | P    |
      | 80061   | FR,AF,IT,PL | KAFKA-REQUEST | 150000 | C    |



