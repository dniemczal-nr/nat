#mvn clean verify -Dtags="@NOR" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@P1
@NoWLM
@NOR

Feature: NetReveal verify norkom.log file - no error

  Scenario:
    Given I download Norkom.log file to "temp/norkom.log"
    Then I check if there is word "Error" in the file "temp/norkom.log"