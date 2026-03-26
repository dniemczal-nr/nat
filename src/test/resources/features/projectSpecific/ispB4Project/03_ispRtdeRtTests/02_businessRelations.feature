#mvn clean verify -Dcucumber.filter.tags="@02BusinessRelations" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@02BusinessRelations

Feature: Testing Business relations with main customers and providers scenario

  Scenario Outline: I send an OB message and verify Business relations cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "BusinessRelations" factor with "<brValue>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Business relations with main customers and providers Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | brValue  | expected      | value |
      | 80026   | 01       | KAFKA-REQUEST | 3     |
      | 80026   | 02       | KAFKA-REQUEST | 2     |
      | 80026   | 00       | KAFKA-REQUEST | 0     |
      | 80026   | 99       | KAFKA-REQUEST | 0     |
      | 80026   | 99,01,02 | KAFKA-REQUEST | 3     |
      | 80007   | 01       | KAFKA-REQUEST | 55000 |
      | 80007   | 02       | KAFKA-REQUEST | 55000 |
      | 80007   | 00       | KAFKA-REQUEST | 0     |
      | 80007   | 99       | KAFKA-REQUEST | 0     |
      | 80007   | 99,01,03 | KAFKA-REQUEST | 55000 |
      | 80031   | 01       | KAFKA-REQUEST | 3     |
      | 80031   | 02       | KAFKA-REQUEST | 2     |
      | 80031   | 00       | KAFKA-REQUEST | 0     |
      | 80031   | 99       | KAFKA-REQUEST | 0     |
      | 80031   | 99,01,02 | KAFKA-REQUEST | 3     |
      | 00038   | 01       | KAFKA-REQUEST | 3     |
      | 00038   | 02       | KAFKA-REQUEST | 5000  |
      | 00038   | 00       | KAFKA-REQUEST | 0     |
      | 00038   | 99       | KAFKA-REQUEST | 0     |
      | 00038   | 99,01,02 | KAFKA-REQUEST | 5000  |
      | 80030   | 01       | KAFKA-REQUEST | 3     |
      | 80030   | 02       | KAFKA-REQUEST | 2     |
      | 80030   | 00       | KAFKA-REQUEST | 0     |
      | 80030   | 99       | KAFKA-REQUEST | 0     |
      | 80030   | 99,01,02 | KAFKA-REQUEST | 3     |
      | 00037   | 01       | KAFKA-REQUEST | 3     |
      | 00037   | 02       | KAFKA-REQUEST | 2     |
      | 00037   | 00       | KAFKA-REQUEST | 0     |
      | 00037   | 99       | KAFKA-REQUEST | 0     |
      | 00037   | 99,01,02 | KAFKA-REQUEST | 3     |
      | 80061   | 01       | KAFKA-REQUEST | 3     |
      | 80061   | 02       | KAFKA-REQUEST | 2     |
      | 80061   | 00       | KAFKA-REQUEST | 0     |
      | 80061   | 99       | KAFKA-REQUEST | 0     |
      | 80061   | 99,01,02 | KAFKA-REQUEST | 3     |


