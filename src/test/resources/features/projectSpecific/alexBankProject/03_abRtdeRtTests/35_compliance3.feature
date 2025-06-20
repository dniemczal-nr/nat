#mvn clean verify -Dcucumber.filter.tags="@35compliance3" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@35compliance3

Feature: Testing Compliance risk 3 scenario

  Scenario Outline: I send an OB message and verify Compliance risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "ComplianceRisk3" factor with "<compliance>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Compliance Risk 3" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | compliance | expected      | value | Type |
      | ALEXBANKCB | Y          | KAFKA-REQUEST | 0     | C    |
      | ALEXBANKCB | Y          | KAFKA-REQUEST | 0     | P    |
      | ALEXBANKCB | N          | KAFKA-REQUEST | 0     | P    |




