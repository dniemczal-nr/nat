#mvn clean verify -Dcucumber.filter.tags="@18CountryOfOrigin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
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
      | orgUnit    | originCntry | expected      | value | Type |
      | ALEXBANKCB | FR          | KAFKA-REQUEST | 0     | C    |
      | ALEXBANKCB | AF          | KAFKA-REQUEST | 1500  | P    |
      | ALEXBANKCB | AF          | KAFKA-REQUEST | 0     | C    |



