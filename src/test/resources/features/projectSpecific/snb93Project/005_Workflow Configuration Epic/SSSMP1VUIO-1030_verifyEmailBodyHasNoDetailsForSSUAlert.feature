#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1030 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1030
@snb_apps_93_1.3.0
#@snb_apps_93_005 - disabled as it has been refactored to EmailWizard.feature

Feature: SSSMP1VUIO-1030-Email body test for SSU alert will have no auto-populated details

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 1 - Verify that email body is not auto-populated for SSU alerts - Under Investigation status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | %W%        |
      | Active/Inactive | Active     |
      | Status          | New        |
    And I filter results by "Type/Sub-Type" column with "SSU" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
  #Execute Assign action
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
  # Verify that the email body is not auto-populated
    And I assert that I can see any element with the following field names and values
      | field        | value |
      | MESSAGE_BODY |       |
    Then I am logging out

    Examples:
      | users |
      | admin |

  Scenario Outline: 2 - Verify that email body is not auto-populated for SSU alerts - No Response status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value         |
      | Date From       | 01/11/2024    |
      | Alert ID        | %W%           |
      | Active/Inactive | Active        |
      | Status          | New           |
    And I filter results by "Type/Sub-Type" column with "SSU" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Checking Investigator wizard screen
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                   | DROPDOWN FIELD NAME              |
      | SSU Investigator Group  | GROUP_ID                         |
    And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Checking Query Team Wizard Screen
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME              |
      | Query Team Group          | GROUP_ID                         |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    #Execute No Response action

    And I click button with label: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME              |
      | Query Team Group          | GROUP_ID                         |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
  # Verify that the email body is not auto-populated
#    And I assert that I can see any element with the following texts
#      | field | value |
#      | Body  | ""    |

    And I assert that I can see any element with the following field names and values
      | field        | value |
      | MESSAGE_BODY |       |
    Then I am logging out

    Examples:
      | users |
      | admin |