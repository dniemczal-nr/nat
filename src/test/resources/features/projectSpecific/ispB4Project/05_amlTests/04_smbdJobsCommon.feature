#mvn clean verify -Dcucumber.filter.tags=@DS01_UI -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@B4AmlAll
@B4AmlAllSmbdJobs

Feature: 04 Testing scenario DS01 - UI actions

  Background:
    Given I set connection with SMBD server

  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026
    When I run profiling for "given" SM model, "80026" orgunit and "20200531" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-05-31" day
    And I run transaction tagging for "80026" orgunit and "20200531" day
