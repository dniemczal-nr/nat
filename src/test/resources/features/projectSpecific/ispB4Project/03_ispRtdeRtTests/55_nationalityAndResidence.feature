#mvn clean verify -Dcucumber.filter.tags="@23natonalityRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@55natonalityAndResidenceRisk
@ResidenceTest


Feature: Testing Nationality and Residence risk scenario

  Scenario Outline: I send an OB message and verify Nationality and Residence risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "NationalityCode" factor with "<nationalityCode>"
    And I adjust "CountryOfResidence" factor with "<residenceCode>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Nationality and Residence Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit | nationalityCode | residenceCode | expected      | value  | Type |
      | 80031   | AG              | AF            | KAFKA-REQUEST | 0      | C    |
      | 80031   | AG              | AF            | KAFKA-REQUEST | 55000  | P    |
      | 80031   | FR              | FR            | KAFKA-REQUEST | 0      | P    |
      | 00038   | AG              | AF            | KAFKA-REQUEST | 0      | C    |
      | 00038   | AG              | AF            | KAFKA-REQUEST | 150000 | P    |
      | 00038   | FR              | FR            | KAFKA-REQUEST | 0      | P    |
      | 80030   | AG              | AF            | KAFKA-REQUEST | 0      | C    |
      | 80030   | AG              | AF            | KAFKA-REQUEST | 150000 | P    |
      | 80030   | FR              | FR            | KAFKA-REQUEST | 0      | P    |
      | 00037   | AG              | AF            | KAFKA-REQUEST | 0      | C    |
      | 00037   | AG              | AF            | KAFKA-REQUEST | 150000 | P    |
      | 00037   | FR              | FR            | KAFKA-REQUEST | 0      | P    |




