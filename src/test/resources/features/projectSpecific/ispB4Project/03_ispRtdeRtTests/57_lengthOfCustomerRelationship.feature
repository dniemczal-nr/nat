#mvn clean verify -Dcucumber.filter.tags="@23natonalityRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspCdd
@IspRtdeRt
@57lengthOfCustomerRelationship
@tranche2Scenarios
Feature: Testing Length of customer relationship Risk scenario

  Scenario Outline: I send an OB message and verify Length of customer relationship Risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "AcquisitionDate" factor with "<lengthCustRelationship>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Length of customer relationship Risk" is contributing for saved customer with "<value>"
    Examples:
      | orgUnit | lengthCustRelationship | expected      | value | Type |
      | 80031   | 20241016               | KAFKA-REQUEST | 0     | P    |
      | 80031   | 20241016               | KAFKA-REQUEST | 0     | C    |
      | 80026   | 20241016               | KAFKA-REQUEST | 0     | P    |
      | 80026   | 20241016               | KAFKA-REQUEST | 0     | C    |
      | 00038   | 20241016               | KAFKA-REQUEST | 0     | P    |
      | 00038   | 20241016               | KAFKA-REQUEST | 0     | C    |
      | 80007   | 20241016               | KAFKA-REQUEST | 0     | P    |
      | 80007   | 20241016               | KAFKA-REQUEST | 0     | C    |
      | 00037   | 20241016               | KAFKA-REQUEST | 2     | P    |
      | 00037   | 20241016               | KAFKA-REQUEST | 2     | C    |
      | 80030   | 20241016               | KAFKA-REQUEST | 2     | P    |
      | 80030   | 20241016               | KAFKA-REQUEST | 2     | C    |
      | 80061   | 20241016               | KAFKA-REQUEST | 2     | P    |
      | 80061   | 20241016               | KAFKA-REQUEST | 2     | C    |




