#clean verify -Dcucumber.filter.tags=@SNBFeature614 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background

@snb_apps_93
@snb_apps_93_1.2.0
@SSSMP1VUIO-614
@snb_apps_93_001

Feature: Front-end Sanity Checks & Unit Testing

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify login and logout functionality for user "<user>"
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user                     |
      | admin                    |
      | aml_supervisor           |
      | aml_investigator         |
      | payment_ops_investigator |
      | payment_ops_supervisor   |
      | compliance_investigator  |
      | compliance_supervisor    |
      | ssu_investigator         |
      | ssu_supervisor           |
