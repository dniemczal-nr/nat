#mvn clean verify -Dcucumber.filter.tags="@07mainPlaceOfBusiness" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@07mainPlaceOfBusiness

Feature: Testing Main place of business risk scenario

  Scenario Outline: I send an OB message and verify Main place of business risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "PlaceOfBusiness" factor with "<countryBusiness>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Main place of Business risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | countryBusiness | expected      | value  | Type |
      | 80026   | AF              | KAFKA-REQUEST | 55000  | P    |
      | 80026   | AF              | KAFKA-REQUEST | 55000  | C    |
      | 80026   | FR              | KAFKA-REQUEST | 0      | C    |
      | 80007   | GA              | KAFKA-REQUEST | 0      | P    |
      | 80007   | GA              | KAFKA-REQUEST | 0      | C    |
      | 80007   | FR              | KAFKA-REQUEST | 0      | C    |
      | 80031   | AF              | KAFKA-REQUEST | 55000  | P    |
      | 80031   | AF              | KAFKA-REQUEST | 55000  | C    |
      | 80031   | FR              | KAFKA-REQUEST | 0      | C    |
      | 00038   | AF              | KAFKA-REQUEST | 150000 | P    |
      | 00038   | AF              | KAFKA-REQUEST | 150000 | C    |
      | 00038   | FR              | KAFKA-REQUEST | 0      | C    |
      | 80030   | AF              | KAFKA-REQUEST | 150000 | P    |
      | 80030   | AF              | KAFKA-REQUEST | 150000 | C    |
      | 80030   | FR              | KAFKA-REQUEST | 0      | C    |
      | 00037   | AF              | KAFKA-REQUEST | 150000 | P    |
      | 00037   | AF              | KAFKA-REQUEST | 150000 | C    |
      | 00037   | FR              | KAFKA-REQUEST | 0      | C    |
      | 80061   | AF              | KAFKA-REQUEST | 150000 | P    |
      | 80061   | AF              | KAFKA-REQUEST | 150000 | C    |
      | 80061   | FR              | KAFKA-REQUEST | 0      | C    |



