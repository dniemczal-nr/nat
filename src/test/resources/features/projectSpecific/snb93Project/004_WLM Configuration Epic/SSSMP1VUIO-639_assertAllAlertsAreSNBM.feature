#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-639 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-639
@snb_apps_93_1.0.0
@snb_apps_93_004
@smoketesting

Feature:SSSMP1VUIO-639-Confirm that all alerts are SNBM

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if all Alerts are assigned to SNBM

    When I assert if all alerts are assigned to SNB SSS Main org unit

    Examples:
      | dbUsername     | dbPassword     |
      | snb93nds_qa2_1 | snb93nds_qa2_1 |