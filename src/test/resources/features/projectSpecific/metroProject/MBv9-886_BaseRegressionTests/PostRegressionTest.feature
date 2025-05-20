#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_PostAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

Feature: Post regression actions

  @Metro_PostAction
  Scenario: Checking calendar signals
    Then I check if there are no undeleted calendar signals to proceed batch processing
