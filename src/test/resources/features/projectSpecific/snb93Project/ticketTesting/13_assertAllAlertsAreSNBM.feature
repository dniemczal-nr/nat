#clean verify -Dcucumber.filter.tags=@SNBFeature13 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@snb_apps_93
@SSSMP1VUIO-647
@snb_apps_93_1.0.0
@SNBFeature13
@screenshot

Feature: 13 Confirm that all alerts are SNBM

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if all Alerts are assigned to SNBM

    When I assert if all alerts are assigned to SNB SSS Main org unit

    Examples:
      | dbUsername     | dbPassword     |
      | snb93nds_qa2_1 | snb93nds_qa2_1 |