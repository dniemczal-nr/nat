#mvn clean verify -Dcucumber.filter.tags="@21intabilCode" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@21intabilCode

Feature: Testing Intabil code risk scenario

  Scenario Outline: I send an OB message and verify Intabil code risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "IntabilCode" factor with "<intabilCode>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Intabil Code Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | intabilCode | expected      | value  | Type |
      | 80026   | 28          | KAFKA-REQUEST | 0      | C    |
      | 80026   | 28          | KAFKA-REQUEST | 0      | P    |
      | 80026   | 31          | KAFKA-REQUEST | 55000  | P    |
      | 80026   | 31          | KAFKA-REQUEST | 55000  | C    |
      | 80007   | 28          | KAFKA-REQUEST | 0      | C    |
      | 80007   | 28          | KAFKA-REQUEST | 0      | P    |
      | 80007   | 31          | KAFKA-REQUEST | 55000  | P    |
      | 80007   | 31          | KAFKA-REQUEST | 55000  | C    |
      | 80031   | 28          | KAFKA-REQUEST | 0      | C    |
      | 80031   | 28          | KAFKA-REQUEST | 0      | P    |
      | 80031   | 31          | KAFKA-REQUEST | 5000   | P    |
      | 80031   | 31          | KAFKA-REQUEST | 5000   | C    |
      | 00038   | 28          | KAFKA-REQUEST | 0      | C    |
      | 00038   | 28          | KAFKA-REQUEST | 0      | P    |
      | 00038   | 31          | KAFKA-REQUEST | 5000   | P    |
      | 00038   | 31          | KAFKA-REQUEST | 5000   | C    |
      | 80030   | 28          | KAFKA-REQUEST | 0      | C    |
      | 80030   | 28          | KAFKA-REQUEST | 0      | P    |
      | 80030   | 31          | KAFKA-REQUEST | 55000  | P    |
      | 80030   | 31          | KAFKA-REQUEST | 55000  | C    |
      | 00037   | 28          | KAFKA-REQUEST | 0      | C    |
      | 00037   | 28          | KAFKA-REQUEST | 0      | P    |
      | 00037   | 31          | KAFKA-REQUEST | 150000 | P    |
      | 00037   | 31          | KAFKA-REQUEST | 150000 | C    |
      | 80061   | 28          | KAFKA-REQUEST | 0      | C    |
      | 80061   | 28          | KAFKA-REQUEST | 0      | P    |
      | 80061   | 31          | KAFKA-REQUEST | 5000   | P    |
      | 80061   | 31          | KAFKA-REQUEST | 5000   | C    |



