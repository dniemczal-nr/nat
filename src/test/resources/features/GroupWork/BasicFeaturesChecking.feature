#mvn clean verify -Dtags="@TESTAUTOAI-366-tabs_switching" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.247
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TESTAUTOAI-366-tabs_switching" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.247

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: Check if Back/History button and switching tabs functions properly


  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @TESTAUTOAI-366-back_history_button
  @AXAGC-312
  Scenario: Check if Back/History button functions properly
    When I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-type | WLM        |
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I click Refresh button on WLM Alert Details page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I click Back button on WLM Alert Details page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I go to Search Alerts page via History List dropdown on WLM Alert Details page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I am on Main Menu
    And I am logging out

    @TESTAUTOAI-366-tabs_switching
    @AXAGC-312
    Scenario: Check if switching tabs not causes user to be logged out from application
      When I open menu item: "Group Work->All Alerts"
      Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
      When I provide and submit a search criteria on All Alerts page:
        | field         | value      |
        | Date From     | 01/10/2009 |
        | Type/Sub-Type | WLM        |
      And I go to details of alert from first row on All Alerts page
      Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
      When I go to tab with label "BO Relationships" on WLM Alert Details page
      Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
      When I go to tab with label "Documents" on WLM Alert Details page
      Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
      When I go to tab with label "All Matches" on WLM Alert Details page
      Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
      When I am on Main Menu
      And I am logging out
