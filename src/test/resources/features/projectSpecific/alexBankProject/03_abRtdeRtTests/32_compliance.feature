#mvn clean verify -Dcucumber.filter.tags="@32compliance" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@32compliance

Feature: Testing Compliance risk scenario

  Scenario Outline: I send an OB message and verify Compliance risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "ComplianceRisk" factor with "<compliance>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Compliance Risk value" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | compliance | expected      | value | Type |
      | ALEXBANKCB | 1          | KAFKA-REQUEST | 0     | C    |
      | ALEXBANKCB | 0          | KAFKA-REQUEST | 0     | C    |
      | ALEXBANKCB | 1          | KAFKA-REQUEST | 0     | P    |
      | ALEXBANKCB | 0          | KAFKA-REQUEST | 0     | P    |





