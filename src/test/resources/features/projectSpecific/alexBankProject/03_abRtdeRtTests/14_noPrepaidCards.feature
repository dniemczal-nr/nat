#mvn clean verify -Dcucumber.filter.tags="@14noPrepaidCards" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@14noPrepaidCards

Feature: Testing Second level SAR risk scenario

  Scenario Outline: I send an OB message and verify Second level SAR risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "NoPrePaidCards" factor with "<pepaidCards>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Number of prepaid cards Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | pepaidCards | expected      | value | Type |
      | ALEXBANKCB | 0           | KAFKA-REQUEST | 0     | P    |
      | ALEXBANKCB | 3           | KAFKA-REQUEST | 1     | P    |
      | ALEXBANKCB | 5           | KAFKA-REQUEST | 1     | C    |



