#mvn clean verify -Dcucumber.filter.tags="@23natonalityRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@23natonalityRisk

Feature: Testing Nationality risk scenario

  Scenario Outline: I send an OB message and verify Nationality risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "NationalityCode" factor with "<nationalityCode>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Nationality Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | nationalityCode | expected      | value | Type |
      | 80026   | AF              | KAFKA-REQUEST | 0     | C    |
      | 80026   | AF              | KAFKA-REQUEST | 1500  | P    |
      | 80026   | FR              | KAFKA-REQUEST | 0     | P    |
      | 80007   | AF              | KAFKA-REQUEST | 0     | C    |
      | 80007   | AF              | KAFKA-REQUEST | 1500  | P    |
      | 80007   | FR              | KAFKA-REQUEST | 0     | P    |
      | 80031   | AF              | KAFKA-REQUEST | 0     | C    |
      | 80031   | AF              | KAFKA-REQUEST | 1500  | P    |
      | 80031   | FR              | KAFKA-REQUEST | 0     | P    |
      | 00038   | AF              | KAFKA-REQUEST | 0     | C    |
      | 00038   | AF              | KAFKA-REQUEST | 1500  | P    |
      | 00038   | FR              | KAFKA-REQUEST | 0     | P    |




