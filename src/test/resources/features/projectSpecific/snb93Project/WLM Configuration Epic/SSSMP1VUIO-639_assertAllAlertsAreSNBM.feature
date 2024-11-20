#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-639 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background

# Yaro and Radek turning off as config not yet implemented
#@snb_apps_93
@SSSMP1VUIO-639
#@snb_apps_93_1.0.0

Feature:SSSMP1VUIO-639-Confirm that all alerts are SNBM

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if all Alerts are assigned to SNBM

    When I assert if all alerts are assigned to SNB SSS Main org unit

    Examples:
      | dbUsername     | dbPassword     |
      | snb93nds_qa2_1 | snb93nds_qa2_1 |