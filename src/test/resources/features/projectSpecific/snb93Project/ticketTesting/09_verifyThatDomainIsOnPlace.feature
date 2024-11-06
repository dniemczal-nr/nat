#clean verify -Dcucumber.filter.tags=@SNBFeature9 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background
@snb_apps_93
@SSSMP1VUIO-66900
@snb_apps_93_1.0.0
@SNBFeature9
@screenshot

Feature: 09_verifyThatDomainIsOnPlace
  Background:
    Given I open NetReveal Environment
  Scenario Outline: Verify if Domain is visible with certain Alert Workflow Status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field            | value           |
      | Date From        | 01/05/2009      |
      | Alert ID         | %W%             |
      | Active/Inactive  | Active          |
      | Status           | <Status>        |
    And I wait for end of the processing
    Then I open alert in status "<Status>" on All Alerts Page
    When I go to audit log on WLM alert
    And I assert that following domain: "<Domain>" is present on Alert Audit Log page
    Examples:


      | users | Status                    | Domain                      |
      | admin |  New                      |                             |
      | admin |  Under Investigation      | Transaction Filtering       |