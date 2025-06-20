##mvn clean verify -Dcucumber.filter.tags="@23natonalityRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@IspCdd
#@IspRtdeRt
#@58adverseMedia
#@tranche2Scenarios
#Feature: Testing Adverse Media Risk scenario
#
#  Scenario Outline: I send an OB message and verify Adverse Media Risk cdd scenario
#    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
#    And I adjust "AdverseMedia" factor with "<adverseMediaValue>"
#    And I adjust "CustomerTypeCode" factor with "<Type>"
#    And I send the prepared onboarding message
#    Then I save the response for saved customer
#    And I assert that the Realtime response contains "<expected>"
#    And I assert that "Adverse Media Risk" is contributing for saved customer with "<value>"
#    Examples:
#      | orgUnit | adverseMediaValue | expected      | value | Type |
#      | 80031   | Y                 | KAFKA-REQUEST | 0     | P    |
#      | 80031   | NM                | KAFKA-REQUEST | 0     | C    |
#      | 80026   | Y                 | KAFKA-REQUEST | 0     | P    |
#      | 80026   | NM                | KAFKA-REQUEST | 0     | C    |
#      | 00038   | Y                 | KAFKA-REQUEST | 0     | P    |
#      | 00038   | NM                | KAFKA-REQUEST | 0     | C    |
#      | 80007   | Y                 | KAFKA-REQUEST | 0     | P    |
#      | 80007   | NM                | KAFKA-REQUEST | 0     | C    |
#      | 00037   | Y                 | KAFKA-REQUEST | 55000 | P    |
#      | 00037   | NM                | KAFKA-REQUEST | 0     | C    |
#      | 80030   | Y                 | KAFKA-REQUEST | 0     | P    |
#      | 80030   | NM                | KAFKA-REQUEST | 0     | C    |
#
#
#
#
