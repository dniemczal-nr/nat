#mvn clean verify -Dcucumber.filter.tags=@DS01_UI -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ABAmlAll
@ABAmlAllSmbdJobs

Feature: 04 SMBD jobs processing

  Background:
    Given I set connection with SMBD server
#TEMPLATE BELOW
  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20191130'
#    When I run profiling for "given" SM model and "20191130" day
    When I run detection for "given" SM model and "2019-11-30" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20191231'
#    When I run profiling for "given" SM model and "20191231" day
    When I run detection for "given" SM model and "2019-12-31" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200229'
#    When I run profiling for "given" SM model and "20200229" day
    When I run detection for "given" SM model and "2020-02-29" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200331'
#    When I run profiling for "given" SM model and "20200331" day
    When I run detection for "given" SM model and "2020-03-31" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200428'
#    When I run profiling for "given" SM model and "20200428" day
    When I run detection for "given" SM model and "2020-04-28" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200430'
#    When I run profiling for "given" SM model and "20200430" day
    When I run detection for "given" SM model and "2020-04-30" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200524'
#    When I run profiling for "given" SM model and "20200524" day
    When I run detection for "given" SM model and "2020-05-24" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200525'
#    When I run profiling for "given" SM model and "20200525" day
    When I run detection for "given" SM model and "2020-05-25" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling job  - '20200531'
#    When I run profiling for "given" SM model and "20200531" day


  Scenario: I send the commands to run detection job  - '20200531'
    When I run detection for "given" SM model and "2020-05-31" day


  Scenario: I send the commands to run tagging job  - '20200531'
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200601'
#    When I run profiling for "given" SM model and "20200601" day
    When I run detection for "given" SM model and "2020-06-01" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200602'
#    When I run profiling for "given" SM model and "20200602" day
    When I run detection for "given" SM model and "2020-06-02" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200603'
#    When I run profiling for "given" SM model and "20200603" day
    When I run detection for "given" SM model and "2020-06-03" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200604'
#    When I run profiling for "given" SM model and "20200604" day
    When I run detection for "given" SM model and "2020-06-04" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200606'
#    When I run profiling for "given" SM model and "20200606" day
    When I run detection for "given" SM model and "2020-06-06" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200607'
#    When I run profiling for "given" SM model and "20200607" day
    When I run detection for "given" SM model and "2020-06-07" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200608'
#    When I run profiling for "given" SM model and "20200608" day
    When I run detection for "given" SM model and "2020-06-08" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200614'
#    When I run profiling for "given" SM model and "20200614" day
    When I run detection for "given" SM model and "2020-06-14" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200621'
#    When I run profiling for "given" SM model and "20200621" day
    When I run detection for "given" SM model and "2020-06-21" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200625'
#    When I run profiling for "given" SM model and "20200625" day
    When I run detection for "given" SM model and "2020-06-25" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200628'
#    When I run profiling for "given" SM model and "20200628" day
    When I run detection for "given" SM model and "2020-06-28" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200630'
#    When I run profiling for "given" SM model and "20200630" day
    When I run detection for "given" SM model and "2020-06-30" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200701'
#    When I run profiling for "given" SM model and "20200701" day
    When I run detection for "given" SM model and "2020-07-01" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200702'
#    When I run profiling for "given" SM model and "20200702" day
    When I run detection for "given" SM model and "2020-07-02" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200705'
#    When I run profiling for "given" SM model and "20200705" day
    When I run detection for "given" SM model and "2020-07-05" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200712'
#    When I run profiling for "given" SM model and "20200712" day
    When I run detection for "given" SM model and "2020-07-12" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200719'
#    When I run profiling for "given" SM model and "20200719" day
    When I run detection for "given" SM model and "2020-07-19" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200726'
#    When I run profiling for "given" SM model and "20200726" day
    When I run detection for "given" SM model and "2020-07-26" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200730'
#    When I run profiling for "given" SM model and "20200730" day
    When I run detection for "given" SM model and "2020-07-30" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200731'
#    When I run profiling for "given" SM model and "20200731" day
    When I run detection for "given" SM model and "2020-07-31" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200802'
#    When I run profiling for "given" SM model and "20200802" day
    When I run detection for "given" SM model and "2020-08-02" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200809'
#    When I run profiling for "given" SM model and "20200809" day
    When I run detection for "given" SM model and "2020-08-09" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200816'
#    When I run profiling for "given" SM model and "20200816" day
    When I run detection for "given" SM model and "2020-08-16" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200823'
#    When I run profiling for "given" SM model and "20200823" day
    When I run detection for "given" SM model and "2020-08-23" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200830'
#    When I run profiling for "given" SM model and "20200830" day
    When I run detection for "given" SM model and "2020-08-30" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200831'
#    When I run profiling for "given" SM model and "20200831" day
    When I run detection for "given" SM model and "2020-08-31" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200831'
#    When I run profiling for "given" SM model and "20200831" day
    When I run detection for "given" SM model and "2020-08-31" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20200930'
#    When I run profiling for "given" SM model and "20200930" day
    When I run detection for "given" SM model and "2020-09-30" day
#    When I run transaction tagging


  Scenario: I send the commands to run profiling, detection and tagging jobs  - '20201131'
#    When I run profiling for "given" SM model and "20201131" day
    When I run detection for "given" SM model and "2020-11-31" day
#    When I run transaction tagging