#mvn clean verify -Dcucumber.filter.tags="@37faceToFace" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCdd
@AbRtdeRt
@37faceToFace

Feature: Testing Face to face risk scenario

  Scenario Outline: I send an OB message and verify Face to face risk cdd scenario
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "FaceToFaceFlag" factor with "<ftfFlag>"
    And I adjust "CustomerTypeCode" factor with "<Type>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"
    And I assert that "Face-To-Face Risk" is contributing for saved customer with "<value>"

    Examples:
      | orgUnit    | ftfFlag | expected      | value | Type |
      | ALEXBANKCB | N       | KAFKA-REQUEST | 55000 | C    |
      | ALEXBANKCB | Y       | KAFKA-REQUEST | 0     | C    |
      | ALEXBANKCB | N       | KAFKA-REQUEST | 55000 | P    |
      | ALEXBANKCB | Y       | KAFKA-REQUEST | 0     | P    |




