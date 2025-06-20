#mvn clean verify -Dcucumber.filter.tags="@23natonalityRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@23natonalityRisk
@ResidenceTest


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
      | orgUnit    | nationalityCode | expected      | value | Type |
      | ALEXBANKCB | AF              | KAFKA-REQUEST | 0     | C    |
      | ALEXBANKCB | AF              | KAFKA-REQUEST | 1500  | P    |
      | ALEXBANKCB | FR              | KAFKA-REQUEST | 0     | P    |




