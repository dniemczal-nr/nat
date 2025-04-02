#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-82 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080

#Turned off as this is test template for further build of Ticket SSSMP1VUIO-40

#@Background
#@snb_apps_93
#@snb_apps_93_1.3.0
@POLIGON

Feature: SSSMP1VUIO-40 Add additional Confirmation wizard screen for Reject and Release workflow action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 2- Test Restriction of workflow action from Information Requested Status for non escalated alert with query team user
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    Then I am getting Alert ID from main content on Alert Details Page
#Execute ASSIGN ACTION
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "<Group>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
#Execute REQUEST INFORMATION ACTION
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Query Team Group" group on the Search EIM User Page
#    And I assert that Workflow completion success message is visible on Confirmation page
#    And I assert that Key Action "Compliance No Response" is not present on Alert Details Page
#    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
#    And I assert that Key Action "No Response" is present on Alert Details Page
#    And I assert that Key Action "Information Received" is present on Alert Details Page
    And I logout
    When I log into NetReveal as "query_user"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field     | value      |
      | Date From | 01/05/2009 |
      | Alert ID  | remembered |
    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I assert that Key Action "Compliance No Response" is not present on Alert Details Page
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    And I assert that Key Action "No Response" is present on Alert Details Page
    And I assert that Key Action "Information Received" is present on Alert Details Page

    Examples:
      | Action | TypeSubType | Group |
      | Assign | Compliance | Compliance Investigator Group |