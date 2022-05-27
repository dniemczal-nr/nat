#mvn clean verify -Dtags="@6" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#this test will be ignored until following ticket won't be resolved -> https://support.ai.baesystems.com/browse/EBE000320-779

@6
@BasePlat
@Logs

Feature: 6 Verify the Norkom log file
  @ignore
  @6-1
  @NetReveal
  @P1
  Scenario: 6-1 Verify that there are no errors in the Norkom log file
    Given I download Norkom.log file to "temp/norkom.log"
    Then I assert that there is no "Error" word in the file "temp/norkom.log"