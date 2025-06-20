#mvn clean verify -Dcucumber.filter.tags="@10relevantLinks" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@10relevantLinks

Feature: Testing Relevant links risk scenario

  Scenario Outline: I send an OB message and verify Relevant links risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "RelevantLink" factor with "<rLinks>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Relevant Links Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | rLinks      | expected      | value | Type |
      | ALEXBANKCB | AF          | KAFKA-REQUEST | 55000 | P    |
      | ALEXBANKCB | AF          | KAFKA-REQUEST | 55000 | C    |
      | ALEXBANKCB | FR          | KAFKA-REQUEST | 0     | P    |
      | ALEXBANKCB | FR,AF,IT,PL | KAFKA-REQUEST | 55000 | C    |



