#mvn clean verify -Dcucumber.filter.tags="@20employmentStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@20employmentStatus

Feature: Testing Employment status risk scenario

  Scenario Outline: I send an OB message and verify Employment status risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "Occupation" factor with "<empStatus>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Employment Status Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | empStatus | expected      | value | Type |
      | ALEXBANKCB | 005       | KAFKA-REQUEST | 0     | C    |
      | ALEXBANKCB | 005       | KAFKA-REQUEST | 0     | P    |
      | ALEXBANKCB | 107       | KAFKA-REQUEST | 1     | P    |
      | ALEXBANKCB | 107       | KAFKA-REQUEST | 1     | C    |



