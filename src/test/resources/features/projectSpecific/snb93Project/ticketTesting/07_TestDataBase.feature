#clean verify -Dcucumber.filter.tags=@SNBFeature7 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@TestOnDemand102
@SNBFeature7
@screenshot

Feature: 07 I verify the country code

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Country Codes are in place
    When I make database query for Country List

    Examples:
      | dbUsername     | dbPassword     |
      | snb93nds_qa2_1 | snb93nds_qa2_1 |