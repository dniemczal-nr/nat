#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-63 -Dheadless=false


#@snb_apps_93
#@snb_apps_93_2.6.0
#@snb_apps_93_003 <- Disabled as BPS queue is not configured yet
#@SSSMP1VUIO-2825

Feature: SSSMP1VUIO-2825-Verify that Search Alert and My Active Alerts sections contains BPS Flag field.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify that Search Alert and My Active Alerts sections contains BPS Flag field.
    When I prepare an unique WLM TF messages from SVN file "<XML File>"
    And I send the prepared WLM TF messages for IMI CIB on queue "<Incoming Queue>"
    And I save WLM TF responses for previously sent messages from queue "<1st Response Queue>" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory

    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | <Status>   |
      | BPS Flag        | Yes        |
    And I filter results by "Type/Sub-Type" column with "AML" value
    And I filter results by "BPS Flag" column with "Yes" value
    And I wait here for: "5" seconds
    And I select the first not locked Wlm Alert on the All Alerts Page
    #MAKING ASSIGN ACTION ON ALERT
    When I select key action type: "Assign"
    And I search and select for "%System User%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    Then I am logging out

    Examples:
      | users | Status | XML File                      | Incoming Queue | 1st Response Queue |
      | admin | New    | SARIE_IN_SNB_BPS_TESTDATA.xml | BPS.IN         | BPS.OUT            |

  Scenario Outline: Verify that  My Active Alerts sections contains BPS Flag field.
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I am providing and submitting a search criteria on My Alerts:
      | field     | value      |
      | Date From | 01/05/2009 |
      | BPS Flag  | Yes        |
    And I filter results by "BPS Flag" column with "Yes" value
    And I wait here for: "5" seconds
    And I select the first not locked Wlm Alert on the All Alerts Page
    Then I am logging out

    Examples:
      | users |
      | admin |