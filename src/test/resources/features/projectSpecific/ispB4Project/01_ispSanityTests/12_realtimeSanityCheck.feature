#mvn clean verify -Dcucumber.filter.tags="@IspObMessage" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@IspSanity
@IspObMessage

Feature: 12 Sending and verifying the onboarding message

  Scenario Outline: Send the onboarding message and verify that response content contains expected information
    When I send onboarding message "<messageName>"
    Then I save the response for "<customer>"
    And I assert that the response contains "<expected>"

    Examples:
      | messageName | customer              | expected              |
      | sanityMsg   | IDKD_Hdhjb6wOiUSwOF3b | IDKD_Hdhjb6wOiUSwOF3b |
