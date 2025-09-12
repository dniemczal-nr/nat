#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1963 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@snb_apps_93_1.1.0
@SSSMP1VUIO-1963
@snb_apps_93_003

Feature: SSSMP1VUIO-1963-Testing junction routing for GT Message and SWIFT MT message


  Background:
    Given I open NetReveal Environment

  Scenario Outline: SNB 1: Ensure that CompleteGTMessage and Parsed Fields sections are visible for a GenericTransaction alert (default route)
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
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
    #Assigning an alert to be able to find it in My Active Alerts
    When I select key action type: "Assign"
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I wait here for: "1" seconds
    #Check My Alerts link
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I maximise SEARCH MY ALERTS section
    And I am providing and submitting a search criteria on My Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Alert ID        | %W%                 |
      | Data Source     | GenericTransaction  |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "1" seconds
    Then I assert that I can see any element with the following texts
      | Complete GT Message         |
      | Parsed Fields:              |

    Examples:

      | users | TypeSubType        |
      | admin | AML                |


  Scenario Outline: SNB 2: Ensure that CompleteGTMessage and Parsed Fields sections are visible for a GenericTransaction alert (default route)
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Alert ID        | %W%                 |
      | Data Source     | SWIFT               |

    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "1" seconds
    Then I assert that I can see any element with the following texts
      | Complete SWIFT Message      |
      | Parsed Fields:              |
    #Assigning an alert to be able to find it in My Active Alerts
    When I select key action type: "Assign"
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I wait here for: "1" seconds
    #Check My Alerts link
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I maximise SEARCH MY ALERTS section
    And I am providing and submitting a search criteria on My Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Alert ID        | %W%                 |
      | Data Source     | SWIFT               |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "1" seconds
    Then I assert that I can see any element with the following texts
      | Complete SWIFT Message      |
      | Parsed Fields:              |

    Examples:

      | users | TypeSubType        |
      | admin | AML                |