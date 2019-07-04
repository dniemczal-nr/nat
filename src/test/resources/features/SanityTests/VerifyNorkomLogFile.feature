#mvn clean verify -Dtags="@NOR" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@6
@NetReveal
@P1
@BasePlat
@Logs

Feature: Verify Norkom log file

  @6-1
  Scenario: Verify that there are no errors in Norkom log file
    Given I download Norkom.log file to "temp/norkom.log"
    Then I check if there is word "Error" in the file "temp/norkom.log"