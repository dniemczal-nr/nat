#mvn clean verify -Dcucumber.filter.tags="@22sectorRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@22sectorRisk

Feature: Testing Links to high risk sectors risk scenario

  Scenario Outline: I send an OB message and verify Links to high risk sectors risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "IndustrySegments" factor with "<sector>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Links to high risk sectors Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | sector         | expected      | value | Type |
      | ALEXBANKCB | 4781           | KAFKA-REQUEST | 0     | C    |
      | ALEXBANKCB | 4777           | KAFKA-REQUEST | 0     | P    |
      | ALEXBANKCB | 4777           | KAFKA-REQUEST | 55000 | C    |
      | ALEXBANKCB | 4781,4782,4778 | KAFKA-REQUEST | 3     | C    |




