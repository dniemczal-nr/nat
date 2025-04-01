#mvn clean verify -Dcucumber.filter.tags="@14noPrepaidCards" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@14noPrepaidCards

Feature: Testing Number of prepaid cards Risk scenario

  Scenario Outline: I send an OB message and verify Second level SAR risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "NoPrePaidCards" factor with "<pepaidCards>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Number of prepaid cards Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | pepaidCards | expected      | value | Type |
      | 80026   | 0           | KAFKA-REQUEST | 0     | P    |
      | 80026   | 3           | KAFKA-REQUEST | 1     | P    |
      | 80026   | 5           | KAFKA-REQUEST | 1     | C    |
      | 80007   | 0           | KAFKA-REQUEST | 0     | P    |
      | 80007   | 3           | KAFKA-REQUEST | 1     | P    |
      | 80007   | 5           | KAFKA-REQUEST | 1     | C    |
      | 80031   | 0           | KAFKA-REQUEST | 0     | P    |
      | 80031   | 3           | KAFKA-REQUEST | 1     | P    |
      | 80031   | 5           | KAFKA-REQUEST | 1     | C    |
      | 00038   | 0           | KAFKA-REQUEST | 0     | P    |
      | 00038   | 3           | KAFKA-REQUEST | 1     | P    |
      | 00038   | 5           | KAFKA-REQUEST | 1     | C    |
      | 80030   | 0           | KAFKA-REQUEST | 0     | P    |
      | 80030   | 3           | KAFKA-REQUEST | 1     | P    |
      | 80030   | 5           | KAFKA-REQUEST | 1     | C    |
      | 00037   | 0           | KAFKA-REQUEST | 0     | P    |
      | 00037   | 3           | KAFKA-REQUEST | 1     | P    |
      | 00037   | 5           | KAFKA-REQUEST | 1     | C    |
      | 80061   | 0           | KAFKA-REQUEST | 0     | P    |
      | 80061   | 3           | KAFKA-REQUEST | 1     | P    |
      | 80061   | 5           | KAFKA-REQUEST | 1     | C    |



