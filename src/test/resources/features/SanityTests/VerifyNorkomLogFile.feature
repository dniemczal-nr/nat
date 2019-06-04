#mvn clean verify -Dtags="@NOR" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@P1
@NoWLM
@NOR

Feature: Verify Norkom log file

  Scenario: Verify that there are no errors in Norkom log file
    Given I download Norkom.log file to "temp/norkom.log"
    Then I check if there is word "Error" in the file "temp/norkom.log"