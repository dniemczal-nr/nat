#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-343 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080
@Background


@snb_apps_93
@SSSMP1VUIO-610
@snb_apps_93_1.3.0
@screenshot

Feature: SSSMP1VUIO-610-Restrict Compliance user from executing action on non Compliance alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 1-Verify if Compliance Investigator cannot perform Assign from New alert
    When I log into NetReveal as "compliance_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/11/2024 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    #Checking Investigator wizard screen
    And I select key action type: "<Action>"
    And I assert that Error message "SNB_Msg1 - You do not have permission to execute the action on this alert" is visible on Alert Details Page


    Examples:
      | TypeSubType        | Action |
      | Payment Operations | Assign |
      | AML                | Assign |

  Scenario Outline: 2-Verify if Compliance Investigator cannot perform anything from Under Investigation
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Date From       | 01/05/2009         |
      | Alert ID        | %W%                |
      | Active/Inactive | Active             |
      | Status          | New                |
    And I wait for end of the processing
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
        #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I logout
    #login as Payment Ops Supervisor
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Alert ID        | %W%                 |
      | Active/Inactive | Active              |
      | Status          | Under Investigation |
    And I wait for end of the processing
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "Request Reject"
    And I assert that Error message "SNB_Msg1 - You do not have permission to execute the action on this alert" is visible on Alert Details Page


    Examples:
      | users | Action | Domain             | Group                                 |
      | admin | Assign | Payment Operations | Payment Operations Investigator Group |