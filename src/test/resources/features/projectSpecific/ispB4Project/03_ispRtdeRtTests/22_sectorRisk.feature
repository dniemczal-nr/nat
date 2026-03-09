#mvn clean verify -Dcucumber.filter.tags="@22sectorRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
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
      | orgUnit | sector         | expected      | value  | Type |
      | 80026   | 4781           | KAFKA-REQUEST | 0      | C    |
      | 80026   | 4777           | KAFKA-REQUEST | 0      | P    |
      | 80026   | 4777           | KAFKA-REQUEST | 55000  | C    |
      | 80026   | 4781,4782,4778 | KAFKA-REQUEST | 3      | C    |
      | 80007   | 4781           | KAFKA-REQUEST | 0      | C    |
      | 80007   | 4777           | KAFKA-REQUEST | 0      | P    |
      | 80007   | 4777           | KAFKA-REQUEST | 55000  | C    |
      | 80007   | 4781,4782,4778 | KAFKA-REQUEST | 4      | C    |
      | 80031   | 4781           | KAFKA-REQUEST | 0      | C    |
      | 80031   | 4777           | KAFKA-REQUEST | 0      | P    |
      | 80031   | 4777           | KAFKA-REQUEST | 55000  | C    |
      | 80031   | 4781,4782,4778 | KAFKA-REQUEST | 3      | C    |
      | 00038   | 4781           | KAFKA-REQUEST | 1      | C    |
      | 00038   | 4777           | KAFKA-REQUEST | 0      | P    |
      | 00038   | 4777           | KAFKA-REQUEST | 5000   | C    |
      | 00038   | 4781,4782,4778 | KAFKA-REQUEST | 3      | C    |
      | 80030   | 4781           | KAFKA-REQUEST | 0      | C    |
      | 80030   | 4777           | KAFKA-REQUEST | 0      | P    |
      | 80030   | 4777           | KAFKA-REQUEST | 55000  | C    |
      | 80030   | 4781,4782,4778 | KAFKA-REQUEST | 3      | C    |
      | 00037   | 4781           | KAFKA-REQUEST | 0      | C    |
      | 00037   | 4777           | KAFKA-REQUEST | 0      | P    |
      | 00037   | 4777           | KAFKA-REQUEST | 150000 | C    |
      | 00037   | 4781,4782,4778 | KAFKA-REQUEST | 3      | C    |
      | 80061   | 4781           | KAFKA-REQUEST | 0      | C    |
      | 80061   | 4777           | KAFKA-REQUEST | 0      | P    |
      | 80061   | 4777           | KAFKA-REQUEST | 5000   | C    |
      | 80061   | 4781,4782,4778 | KAFKA-REQUEST | 3      | C    |




