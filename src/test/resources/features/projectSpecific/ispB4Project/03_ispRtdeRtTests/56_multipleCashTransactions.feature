#mvn clean verify -Dcucumber.filter.tags="@23natonalityRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@56multipleCashTransactions
@tranche2Scenarios
Feature: Testing Multiple Cash Transactions Risk scenario

  Scenario Outline: I send an OB message and verify Multiple Cash Transactions Risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "MultipleCashTransactions" factor with "<multipleCashValue>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Multiple Cash Transactions Risk" is contributing for saved customer with "<value>"
    Examples:
      | orgUnit | multipleCashValue | expected      | value | Type |
      | 80031   | H                 | KAFKA-REQUEST | 0     | P    |
      | 80031   | H                 | KAFKA-REQUEST | 0     | C    |
      | 80026   | H                 | KAFKA-REQUEST | 0     | P    |
      | 80026   | H                 | KAFKA-REQUEST | 0     | C    |
      | 00038   | H                 | KAFKA-REQUEST | 0     | P    |
      | 00038   | H                 | KAFKA-REQUEST | 0     | C    |
      | 80007   | H                 | KAFKA-REQUEST | 0     | P    |
      | 80007   | H                 | KAFKA-REQUEST | 0     | C    |
      | 00037   | H                 | KAFKA-REQUEST | 4     | P    |
      | 00037   | H                 | KAFKA-REQUEST | 4     | C    |
      | 80030   | H                 | KAFKA-REQUEST | 4     | P    |
      | 80030   | H                 | KAFKA-REQUEST | 4     | C    |
      | 80061   | H                 | KAFKA-REQUEST | 4     | P    |
      | 80061   | H                 | KAFKA-REQUEST | 4     | C    |




