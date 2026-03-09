#mvn clean verify -Dcucumber.filter.tags="@38customerSegment" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@38customerSegment

Feature: Testing Customer segment risk scenario

  Scenario Outline: I send an OB message and verify Customer segment risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CustomerSegment1" factor with "<segment>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Customer Segment Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | segment  | expected      | value | Type |
      | 80026   | PRIVBANK | KAFKA-REQUEST | 5000  | C    |
      | 80026   | PUBLIC   | KAFKA-REQUEST | 0     | C    |
      | 80026   | PRIVBANK | KAFKA-REQUEST | 5000  | P    |
      | 80026   | PUBLIC   | KAFKA-REQUEST | 0     | P    |
      | 80007   | PRIVBANK | KAFKA-REQUEST | 55000 | C    |
      | 80007   | PUBLIC   | KAFKA-REQUEST | 1     | C    |
      | 80007   | PRIVBANK | KAFKA-REQUEST | 55000 | P    |
      | 80007   | PUBLIC   | KAFKA-REQUEST | 1     | P    |
      | 80031   | PRIVBANK | KAFKA-REQUEST | 3     | C    |
      | 80031   | PUBLIC   | KAFKA-REQUEST | 0     | C    |
      | 80031   | PRIVBANK | KAFKA-REQUEST | 3     | P    |
      | 80031   | PUBLIC   | KAFKA-REQUEST | 0     | P    |
      | 00038   | PRIVBANK | KAFKA-REQUEST | 3     | C    |
      | 00038   | PUBLIC   | KAFKA-REQUEST | 1     | C    |
      | 00038   | PRIVBANK | KAFKA-REQUEST | 3     | P    |
      | 00038   | PUBLIC   | KAFKA-REQUEST | 1     | P    |
      | 80030   | PRIVBANK | KAFKA-REQUEST | 5000  | C    |
      | 80030   | PUBLIC   | KAFKA-REQUEST | 1     | C    |
      | 80030   | PRIVBANK | KAFKA-REQUEST | 5000  | P    |
      | 80030   | PUBLIC   | KAFKA-REQUEST | 1     | P    |
      | 00037   | PRIVBANK | KAFKA-REQUEST | 5000  | C    |
      | 00037   | PUBLIC   | KAFKA-REQUEST | 0     | C    |
      | 00037   | PRIVBANK | KAFKA-REQUEST | 5000  | P    |
      | 00037   | PUBLIC   | KAFKA-REQUEST | 0     | P    |
      | 80061   | PRIVBANK | KAFKA-REQUEST | 3     | C    |
      | 80061   | PUBLIC   | KAFKA-REQUEST | 1     | C    |
      | 80061   | PRIVBANK | KAFKA-REQUEST | 3     | P    |
      | 80061   | PUBLIC   | KAFKA-REQUEST | 1     | P    |




