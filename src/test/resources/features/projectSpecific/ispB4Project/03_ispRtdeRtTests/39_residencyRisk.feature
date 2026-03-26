#mvn clean verify -Dcucumber.filter.tags="@39residencyRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@39residencyRisk

Feature: Testing Residency risk scenario

  Scenario Outline: I send an OB message and verify Residency risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "ResidenceFlag" factor with "<residenceFlag>"
    And I adjust "RequestType" factor with "ODD"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Residency Flag Risk" is contributing for saved customer with "<value>"
    And I assert that the Realtime response does not contain "Residency Flag Risk - onboarding"

    Examples:
      | orgUnit | residenceFlag | expected      | value | Type |
      | 80026   | N             | KAFKA-REQUEST | 0     | C    |
      | 80026   | N             | KAFKA-REQUEST | 1500  | P    |
      | 80026   | Y             | KAFKA-REQUEST | 0     | P    |
      | 80007   | N             | KAFKA-REQUEST | 0     | C    |
      | 80007   | N             | KAFKA-REQUEST | 1500  | P    |
      | 80007   | Y             | KAFKA-REQUEST | 0     | P    |
      | 80031   | N             | KAFKA-REQUEST | 0     | C    |
      | 80031   | N             | KAFKA-REQUEST | 5000  | P    |
      | 80031   | Y             | KAFKA-REQUEST | 0     | P    |
      | 00038   | N             | KAFKA-REQUEST | 0     | C    |
      | 00038   | N             | KAFKA-REQUEST | 5000  | P    |
      | 00038   | Y             | KAFKA-REQUEST | 0     | P    |
      | 80030   | N             | KAFKA-REQUEST | 0     | C    |
      | 80030   | N             | KAFKA-REQUEST | 5000  | P    |
      | 80030   | Y             | KAFKA-REQUEST | 0     | P    |
      | 00037   | N             | KAFKA-REQUEST | 0     | C    |
      | 00037   | N             | KAFKA-REQUEST | 150   | P    |
      | 00037   | Y             | KAFKA-REQUEST | 0     | P    |
      | 80061   | N             | KAFKA-REQUEST | 0     | C    |
      | 80061   | N             | KAFKA-REQUEST | 150   | P    |
      | 80061   | Y             | KAFKA-REQUEST | 0     | P    |




