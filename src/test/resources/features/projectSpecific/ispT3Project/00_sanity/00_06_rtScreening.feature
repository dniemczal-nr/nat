#mvn clean verify -Dcucumber.filter.tags=@T3_00_06 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Sanity
@T3_00_06
  # not created yet

Feature: 00 Sanity - 06 - Realtime screening

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Send the onboarding message and verify that response content contains expected information
    When I prepare a message an onboarding message for orgUnit "<orgUnit>" and save customer id
    And I adjust "Crime" factor with "<cVal>"
    And I send the prepared onboarding message
    Then I save the response for saved customer
    And I assert that the Realtime response contains "<expected>"

    Examples:
      | orgUnit | cVal | expected      |
      | 80026   | Y    | KAFKA-REQUEST |

