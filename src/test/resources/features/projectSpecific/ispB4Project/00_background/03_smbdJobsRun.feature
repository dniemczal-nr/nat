#mvn clean verify -Dcucumber.filter.tags="@IspAmlJobs" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspAml
@IspBackground
@IspAmlJobs
@IspSanityHeadless
@0003

Feature: 03 Running SMBD jobs

  Background:
    Given I set connection with SMBD server

  Scenario: I send the commands to run profiling, detection and tagging jobs
    When I run profiling for "2600" SM model, "80026" orgunit and "20210131" day
    And I run profiling for "2600" SM model, "80026" orgunit and "20210207" day
    And I run detection for "2600" SM model, "80026" orgunit and "2021-02-07" day
    And I run transaction tagging for "80026" orgunit and "20210207" day
    And I open NetReveal Environment
    Then I assert that there are new detections present

