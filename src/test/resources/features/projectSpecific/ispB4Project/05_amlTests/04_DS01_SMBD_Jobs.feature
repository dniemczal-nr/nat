#mvn clean verify -Dcucumber.filter.tags=@DS01_UI -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspAmlTests
@DS01_FULL
@DS01_Jobs

Feature: 04 Testing scenario DS01 - UI actions

  Background:
    Given I set connection with SMBD server

  Scenario: I send the commands to run profiling, detection and tagging jobs
    When I run profiling for "3200" SM model, "80026" orgunit and "20200531" day
    And I run detection for "3200" SM model, "80026" orgunit and "2020-05-31" day
    And I run transaction tagging for "80026" orgunit and "20220531" day


