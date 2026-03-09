#mvn clean verify -Dcucumber.filter.tags="@41economicGroup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@41economicGroup

Feature: Testing Economic group risk scenario

  Scenario Outline: I send an OB message and verify Economic group risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "EconomicGroupContamination" factor with "<ecGroup>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Economic Group Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | ecGroup | expected      | value  | Type |
      | 80026   | 04      | KAFKA-REQUEST | 55000  | P    |
      | 80026   | 04      | KAFKA-REQUEST | 55000  | C    |
      | 80026   | 99      | KAFKA-REQUEST | 0      | P    |
      | 80026   | 99      | KAFKA-REQUEST | 0      | C    |
      | 80007   | 04      | KAFKA-REQUEST | 0      | P    |
      | 80007   | 04      | KAFKA-REQUEST | 0      | C    |
      | 80007   | 99      | KAFKA-REQUEST | 0      | P    |
      | 80031   | 04      | KAFKA-REQUEST | 55000  | P    |
      | 80031   | 04      | KAFKA-REQUEST | 55000  | C    |
      | 80031   | 99      | KAFKA-REQUEST | 0      | P    |
      | 00038   | 04      | KAFKA-REQUEST | 150000 | P    |
      | 00038   | 04      | KAFKA-REQUEST | 150000 | C    |
      | 00038   | 99      | KAFKA-REQUEST | 0      | P    |
      | 80030   | 04      | KAFKA-REQUEST | 55000  | P    |
      | 80030   | 04      | KAFKA-REQUEST | 55000  | C    |
      | 80030   | 99      | KAFKA-REQUEST | 0      | P    |
      | 00037   | 04      | KAFKA-REQUEST | 150000 | P    |
      | 00037   | 04      | KAFKA-REQUEST | 150000 | C    |
      | 00037   | 99      | KAFKA-REQUEST | 0      | P    |
      | 80061   | 04      | KAFKA-REQUEST | 5100   | P    |
      | 80061   | 04      | KAFKA-REQUEST | 5100   | C    |
      | 80061   | 99      | KAFKA-REQUEST | 0      | P    |

