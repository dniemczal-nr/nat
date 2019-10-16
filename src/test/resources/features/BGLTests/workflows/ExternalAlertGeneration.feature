#mvn clean verify -Dtags="@ExternalAlertGeneration" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ExternalAlertGeneration
@BGL
@BGLN
@EBE000407-176

Feature: External Alert Generation
  Description: Test for generation of external alerts through Batch process

  Scenario: External Alerts generation - Batch bridge - file correct
    When I start generation of external alerts - file correct: "yes"
    And I wait for files to be processed
    Then I assert that files were properly processed - file correct: "yes"

  Scenario: External Alerts generation - Batch bridge - file NOT correct
    When I start generation of external alerts - file correct: "no"
    And I wait for files to be processed
    Then I assert that files were properly processed - file correct: "no"

# todo: lw0: test in developmnet
# todo: lw0: Do I have to generate test files with unique data (globally)? And if yes, then how?