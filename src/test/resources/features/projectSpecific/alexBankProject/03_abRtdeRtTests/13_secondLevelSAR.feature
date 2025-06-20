#mvn clean verify -Dcucumber.filter.tags="@13secondLevelSar" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@13secondLevelSar

Feature: Testing Second level SAR risk scenario

  Scenario Outline: I send an OB message and verify Second level SAR risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "SecondLevelSAR" factor with "<secondLvlSar>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I adjust "SecondLevelSARDate" factor with "20240930"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Second Level SAR Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | secondLvlSar | expected      | value | Type |
      | ALEXBANKCB | 01           | KAFKA-REQUEST | 5000  | P    |
      | ALEXBANKCB | 01           | KAFKA-REQUEST | 5000  | C    |
      | ALEXBANKCB | 99           | KAFKA-REQUEST | 0     | P    |



