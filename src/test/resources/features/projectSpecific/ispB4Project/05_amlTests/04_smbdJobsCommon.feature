#mvn clean verify -Dcucumber.filter.tags=@DS01_UI -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@B4AmlAll
@B4AmlAllSmbdJobs

Feature: 04 SMBD jobs processing

  Background:
    Given I set connection with SMBD server

  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20191130'
    When I run profiling for "given" SM model, "80026" orgunit and "20191130" day
    And I run detection for "given" SM model, "80026" orgunit and "2019-11-30" day
    And I run transaction tagging for "80026" orgunit and "20191130" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20191231'
    When I run profiling for "given" SM model, "80026" orgunit and "20191231" day
    And I run detection for "given" SM model, "80026" orgunit and "2019-12-31" day
    And I run transaction tagging for "80026" orgunit and "20191231" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200229'
    When I run profiling for "given" SM model, "80026" orgunit and "20200229" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-02-29" day
    And I run transaction tagging for "80026" orgunit and "20200229" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200331'
    When I run profiling for "given" SM model, "80026" orgunit and "20200331" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-03-31" day
    And I run transaction tagging for "80026" orgunit and "20200331" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200428'
    When I run profiling for "given" SM model, "80026" orgunit and "20200428" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-04-28" day
    And I run transaction tagging for "80026" orgunit and "20200428" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200430'
    When I run profiling for "given" SM model, "80026" orgunit and "20200430" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-04-30" day
    And I run transaction tagging for "80026" orgunit and "20200430" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200524'
    When I run profiling for "given" SM model, "80026" orgunit and "20200524" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-05-24" day
    And I run transaction tagging for "80026" orgunit and "20200524" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200525'
    When I run profiling for "given" SM model, "80026" orgunit and "20200525" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-05-25" day
    And I run transaction tagging for "80026" orgunit and "20200525" day


  Scenario: I send the commands to run profiling job for 80026 - '20200531'
    When I run profiling for "given" SM model, "80026" orgunit and "20200531" day


  Scenario: I send the commands to run detection job for 80026 - '20200531'
    When I run detection for "given" SM model, "80026" orgunit and "2020-05-31" day


  Scenario: I send the commands to run tagging job for 80026 - '20200531'
    When I run transaction tagging for "80026" orgunit and "20200531" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200601'
    When I run profiling for "given" SM model, "80026" orgunit and "20200601" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-06-01" day
    And I run transaction tagging for "80026" orgunit and "20200601" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200602'
    When I run profiling for "given" SM model, "80026" orgunit and "20200602" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-06-02" day
    And I run transaction tagging for "80026" orgunit and "20200602" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200603'
    When I run profiling for "given" SM model, "80026" orgunit and "20200603" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-06-03" day
    And I run transaction tagging for "80026" orgunit and "20200603" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200604'
    When I run profiling for "given" SM model, "80026" orgunit and "20200604" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-06-04" day
    And I run transaction tagging for "80026" orgunit and "20200604" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200606'
    When I run profiling for "given" SM model, "80026" orgunit and "20200606" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-06-06" day
    And I run transaction tagging for "80026" orgunit and "20200606" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200607'
    When I run profiling for "given" SM model, "80026" orgunit and "20200607" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-06-07" day
    And I run transaction tagging for "80026" orgunit and "20200607" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200608'
    When I run profiling for "given" SM model, "80026" orgunit and "20200608" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-06-08" day
    And I run transaction tagging for "80026" orgunit and "20200608" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200614'
    When I run profiling for "given" SM model, "80026" orgunit and "20200614" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-06-14" day
    And I run transaction tagging for "80026" orgunit and "20200614" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200621'
    When I run profiling for "given" SM model, "80026" orgunit and "20200621" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-06-21" day
    And I run transaction tagging for "80026" orgunit and "20200621" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200625'
    When I run profiling for "given" SM model, "80026" orgunit and "20200625" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-06-25" day
    And I run transaction tagging for "80026" orgunit and "20200625" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200628'
    When I run profiling for "given" SM model, "80026" orgunit and "20200628" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-06-28" day
    And I run transaction tagging for "80026" orgunit and "20200628" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200630'
    When I run profiling for "given" SM model, "80026" orgunit and "20200630" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-06-30" day
    And I run transaction tagging for "80026" orgunit and "20200630" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200701'
    When I run profiling for "given" SM model, "80026" orgunit and "20200701" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-07-01" day
    And I run transaction tagging for "80026" orgunit and "20200701" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200702'
    When I run profiling for "given" SM model, "80026" orgunit and "20200702" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-07-02" day
    And I run transaction tagging for "80026" orgunit and "20200702" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200705'
    When I run profiling for "given" SM model, "80026" orgunit and "20200705" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-07-05" day
    And I run transaction tagging for "80026" orgunit and "20200705" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200712'
    When I run profiling for "given" SM model, "80026" orgunit and "20200712" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-07-12" day
    And I run transaction tagging for "80026" orgunit and "20200712" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200719'
    When I run profiling for "given" SM model, "80026" orgunit and "20200719" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-07-19" day
    And I run transaction tagging for "80026" orgunit and "20200719" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200726'
    When I run profiling for "given" SM model, "80026" orgunit and "20200726" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-07-26" day
    And I run transaction tagging for "80026" orgunit and "20200726" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200730'
    When I run profiling for "given" SM model, "80026" orgunit and "20200730" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-07-30" day
    And I run transaction tagging for "80026" orgunit and "20200730" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200731'
    When I run profiling for "given" SM model, "80026" orgunit and "20200731" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-07-31" day
    And I run transaction tagging for "80026" orgunit and "20200731" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200802'
    When I run profiling for "given" SM model, "80026" orgunit and "20200802" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-08-02" day
    And I run transaction tagging for "80026" orgunit and "20200802" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200809'
    When I run profiling for "given" SM model, "80026" orgunit and "20200809" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-08-09" day
    And I run transaction tagging for "80026" orgunit and "20200809" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200816'
    When I run profiling for "given" SM model, "80026" orgunit and "20200816" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-08-16" day
    And I run transaction tagging for "80026" orgunit and "20200816" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200823'
    When I run profiling for "given" SM model, "80026" orgunit and "20200823" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-08-23" day
    And I run transaction tagging for "80026" orgunit and "20200823" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200830'
    When I run profiling for "given" SM model, "80026" orgunit and "20200830" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-08-30" day
    And I run transaction tagging for "80026" orgunit and "20200830" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200831'
    When I run profiling for "given" SM model, "80026" orgunit and "20200831" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-08-31" day
    And I run transaction tagging for "80026" orgunit and "20200831" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200831'
    When I run profiling for "given" SM model, "80026" orgunit and "20200831" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-08-31" day
    And I run transaction tagging for "80026" orgunit and "20200831" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20200930'
    When I run profiling for "given" SM model, "80026" orgunit and "20200930" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-09-30" day
    And I run transaction tagging for "80026" orgunit and "20200930" day


  Scenario: I send the commands to run profiling, detection and tagging jobs for 80026 - '20201131'
    When I run profiling for "given" SM model, "80026" orgunit and "20201131" day
    And I run detection for "given" SM model, "80026" orgunit and "2020-11-31" day
    And I run transaction tagging for "80026" orgunit and "20201131" day