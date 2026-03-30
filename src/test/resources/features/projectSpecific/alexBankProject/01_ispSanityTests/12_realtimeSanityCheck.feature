#mvn clean verify -Dcucumber.filter.tags="@IspObMessage" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@AbSanity
@AbObMessage
@12RTSanityAb

Feature: 12 Sending and verifying the onboarding message

  Scenario Outline: Send the onboarding message and verify that response content contains expected information
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "Crime" factor with "<cVal>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"

    Examples:
      | orgUnit    | cVal | expected      |
      | ALEXBANKCB | Y    | KAFKA-REQUEST |
