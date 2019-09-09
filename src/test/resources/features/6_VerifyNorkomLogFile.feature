#mvn clean verify -Dtags="@6" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@6
@BasePlat
@Logs
@api

Feature: 6 Verify the Norkom log file

  @6-1
  @NetReveal
  @P1
  Scenario: 6-1 Verify that there are no errors in the Norkom log file
    Given I download Norkom.log file to "temp/norkom.log"
    Then I check if there is a word "Error" in the file "temp/norkom.log"
