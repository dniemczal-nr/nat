#mvn clean verify -Dcucumber.filter.tags="@18CountryOfOrigin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@18CountryOfOrigin

Feature: Testing Country of origin risk scenario

  Scenario Outline: I send an OB message and verify Country of origin risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "CountryOfOrigin" factor with "<originCntry>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Country of Origin Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | originCntry | expected      | value | Type |
      | 80026   | FR          | KAFKA-REQUEST | 0     | C    |
      | 80026   | AF          | KAFKA-REQUEST | 1500  | P    |
      | 80026   | AF          | KAFKA-REQUEST | 0     | C    |
      | 80007   | FR          | KAFKA-REQUEST | 0     | C    |
      | 80007   | AG          | KAFKA-REQUEST | 1     | P    |
      | 80007   | AG          | KAFKA-REQUEST | 0     | C    |
      | 80031   | FR          | KAFKA-REQUEST | 0     | C    |
      | 80031   | AF          | KAFKA-REQUEST | 1500  | P    |
      | 80031   | AF          | KAFKA-REQUEST | 0     | C    |
      | 00038   | FR          | KAFKA-REQUEST | 0     | C    |
      | 00038   | AF          | KAFKA-REQUEST | 150   | P    |
      | 00038   | AF          | KAFKA-REQUEST | 0     | C    |
      | 80030   | FR          | KAFKA-REQUEST | 0     | C    |
      | 80030   | AF          | KAFKA-REQUEST | 150   | P    |
      | 80030   | AF          | KAFKA-REQUEST | 0     | C    |
      | 00037   | FR          | KAFKA-REQUEST | 0     | C    |
      | 00037   | AF          | KAFKA-REQUEST | 150   | P    |
      | 00037   | AF          | KAFKA-REQUEST | 0     | C    |
      | 80061   | FR          | KAFKA-REQUEST | 0     | C    |
      | 80061   | AF          | KAFKA-REQUEST | 150   | P    |
      | 80061   | AF          | KAFKA-REQUEST | 0     | C    |



