#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-361 -Dheadless=false

@snb_apps_93
@snb_apps_93_1.2.0
@SSSMP1VUIO-361
@snb_apps_93_003
@myalertsanity

Feature: SSSMP1VUIO-361 Ensure Status dropdown on Search alert screens (Group Work and My Work) only contain SNB statuses

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Status dropdown fields on My Active Alerts and Search Alerts screens
    When I log into NetReveal as "<users>"

    # Testing Status field on Search My Alerts section/screen
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I maximise SEARCH MY ALERTS section
#    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Compliance Confirmation" from multi-choice dropdown list with name: "STATUS_ID"
    And I select value: "Escalation Requested" from multi-choice dropdown list with name: "STATUS_ID"
    And I select value: "Under Investigation" from multi-choice dropdown list with name: "STATUS_ID"
    And I filter results by "Status" column with "Under Investigation123" value

    # Testing Status field on Search All Alerts section/screen
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I maximise SEARCH FOR ALERTS section
#    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Compliance Confirmation" from dropdown list with name: "STATUS_ID"
    And I select value: "Escalation Requested" from dropdown list with name: "STATUS_ID"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    Then I am logging out

    Examples:
      | users |
      | admin |