#mvn clean verify -Dcucumber.filter.tags="@13secondLevelSar" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@13secondLevelSar

Feature: Testing Second level SAR risk scenario

  Scenario Outline: I send an OB message and verify Second level SAR risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "SecondLevelSAR" factor with "<secondLvlSar>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I adjust "SecondLevelSARDate" factor with "20240930"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Second Level SAR Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | secondLvlSar | expected      | value | Type |
      | 80026   | 01           | KAFKA-REQUEST | 5000  | P    |
      | 80026   | 01           | KAFKA-REQUEST | 5000  | C    |
      | 80026   | 99           | KAFKA-REQUEST | 0     | P    |
      | 80007   | 01           | KAFKA-REQUEST | 5000  | P    |
      | 80007   | 01           | KAFKA-REQUEST | 5000  | C    |
      | 80007   | 99           | KAFKA-REQUEST | 0     | P    |
      | 80031   | 01           | KAFKA-REQUEST | 5000  | P    |
      | 80031   | 01           | KAFKA-REQUEST | 5000  | C    |
      | 80031   | 99           | KAFKA-REQUEST | 0     | P    |
      | 00038   | 01           | KAFKA-REQUEST | 5000  | P    |
      | 00038   | 01           | KAFKA-REQUEST | 5000  | C    |
      | 00038   | 99           | KAFKA-REQUEST | 0     | P    |
      | 80030   | 01           | KAFKA-REQUEST | 5000  | P    |
      | 80030   | 01           | KAFKA-REQUEST | 5000  | C    |
      | 80030   | 99           | KAFKA-REQUEST | 0     | P    |
      | 00037   | 01           | KAFKA-REQUEST | 5000  | P    |
      | 00037   | 01           | KAFKA-REQUEST | 5000  | C    |
      | 00037   | 99           | KAFKA-REQUEST | 0     | P    |
      | 80061   | 01           | KAFKA-REQUEST | 150   | P    |
      | 80061   | 01           | KAFKA-REQUEST | 150   | C    |
      | 80061   | 99           | KAFKA-REQUEST | 0     | P    |



