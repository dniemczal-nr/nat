#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1968 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080



@snb_apps_93
@snb_apps_93_1.1.0
@SSSMP1VUIO-1968
@snb_apps_93_003

Feature: SSSMP1VUIO-1968-Ensure that CompleteGTMessage and Parsed Fields sections are still visible in the Alert Details screen


  Background:
    Given I open NetReveal Environment

  Scenario Outline: Ensure that CompleteGTMessage and Parsed Fields sections are still visible after change
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    When I am providing and submitting a search criteria in WLM view on All Alerts (optimized):

      | field           | value               |
      | Date From       | 01/05/2009          |
      | Alert ID        | %W%                 |
      | Data Source     | GenericTransaction  |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "1" seconds
    Then I assert that I can see any element with the following texts
      | Complete GT Message         |
      | Parsed Fields:              |

    Examples:
      | users | TypeSubType        |
      | admin | AML                |
