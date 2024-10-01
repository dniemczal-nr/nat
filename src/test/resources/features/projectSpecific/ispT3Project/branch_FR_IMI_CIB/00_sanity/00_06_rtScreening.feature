#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_06 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ISPT3_branch_FR_IMI_CIB_00_sanity
@ISPT3_branch_FR_IMI_CIB_00_sanity_06
  # not created yet

Feature: 00 Sanity - 06 - Realtime screening

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Send the onboarding message and verify that response content contains expected information
    When I prepare a WLM screening message for orgunit "0306900871" and save customer id
    And I send the prepared WLM Screening message for IMI CIB
    And I save the WLM response on queue "IMI CIB" for saved customer
    And I assert that the WLM response contains "WLM-PROCESS"
#    Then I save the response for saved customer
#    And I assert that the Realtime response contains "<expected>"

    Examples:
      | orgUnit | expected      |
      | 80026   | KAFKA-REQUEST |

