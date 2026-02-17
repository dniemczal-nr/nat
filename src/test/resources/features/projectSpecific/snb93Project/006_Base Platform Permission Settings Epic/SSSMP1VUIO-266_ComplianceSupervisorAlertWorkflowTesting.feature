#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-264Workflow -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-264Workflow
@snb_apps_93_2.02.0
#Moving to @snb_apps_93_005 for time saving purposes
@snb_apps_93_005

Feature: SSSMP1VUIO-264-AML Supervisor Alert Workflow permissions
  
  Background:
    Given I open NetReveal Environment
  
  Scenario Outline: Preparing Reject Requested and Release Requested alerts
    #Supervisor needs 1 alert in "Request Release" and in "Request Reject" status each
    #Once "Release" and "Reject" action will be fully working he will need 2 more alerts in those statuses, which can be achieved by adding 2 more examples at the bottom of this scenario
 #1 Searching new alerts as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    And I search and select for "SNB AML Investigator Test" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
 #3 Moving alert to Reject Requested, Release Requested statuses
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE   | DROPDOWN FIELD NAME |
      | <Group> | GROUP_ID            |
    And I search and select for "SNB AML Supervisor Test" user in "<Group>" group on the Search EIM User Page
    And I assert that Alert status is "<Status>"
    Then I am logging out
    
    Examples:
      | Domain | Action          | Status            | Group                | DataSource |
      | AML    | Request Reject  | Reject Requested  | AML Supervisor Group | SarieMX    |
      | AML    | Request Release | Release Requested | AML Supervisor Group | SarieMX    |
      | AML    | Request Reject  | Reject Requested  | AML Supervisor Group | SWIFT      |
      | AML    | Request Release | Release Requested | AML Supervisor Group | SWIFT      |
      | AML    | Request Reject  | Reject Requested  | AML Supervisor Group | SARIE      |
      | AML    | Request Release | Release Requested | AML Supervisor Group | SARIE      |
      | AML    | Request Reject  | Reject Requested  | AML Supervisor Group | MoneyGram  |
      | AML    | Request Release | Release Requested | AML Supervisor Group | MoneyGram  |
      | AML    | Request Reject  | Reject Requested  | AML Supervisor Group | QuickPay   |
      | AML    | Request Release | Release Requested | AML Supervisor Group | QuickPay   |
      | AML    | Request Reject  | Reject Requested  | AML Supervisor Group | SarieMX    |
      | AML    | Request Release | Release Requested | AML Supervisor Group | SarieMX    |
      | AML    | Request Reject  | Reject Requested  | AML Supervisor Group | SWIFT      |
      | AML    | Request Release | Release Requested | AML Supervisor Group | SWIFT      |
      | AML    | Request Reject  | Reject Requested  | AML Supervisor Group | SARIE      |
      | AML    | Request Release | Release Requested | AML Supervisor Group | SARIE      |
      | AML    | Request Reject  | Reject Requested  | AML Supervisor Group | MoneyGram  |
      | AML    | Request Release | Release Requested | AML Supervisor Group | MoneyGram  |
      | AML    | Request Reject  | Reject Requested  | AML Supervisor Group | QuickPay   |
      | AML    | Request Release | Release Requested | AML Supervisor Group | QuickPay   |
  
  
  
  Scenario Outline: Preparing Information Requested alerts
   #1 Searching new alerts as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    And I search and select for "SNB AML Investigator Test" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
 #3 Moving alerts to Information Requested statuses
    And I hove over Key Actions button
    And I select key action type: "<Action>"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "SNB WLM Query Team" user in "<Group>" group on the Search EIM User Page
    And I assert that Alert status is "<Status>"
    Then I am logging out
    
    Examples:
      | Domain | Action              | Status                | Group            | DataSource |
      | AML    | Request Information | Information Requested | Query Team Group | SarieMX    |
      | AML    | Request Information | Information Requested | Query Team Group | SWIFT      |
      | AML    | Request Information | Information Requested | Query Team Group | SARIE      |
      | AML    | Request Information | Information Requested | Query Team Group | MoneyGram  |
      | AML    | Request Information | Information Requested | Query Team Group | QuickPay   |
      | AML    | Request Information | Information Requested | Query Team Group | SarieMX    |
      | AML    | Request Information | Information Requested | Query Team Group | SWIFT      |
      | AML    | Request Information | Information Requested | Query Team Group | SARIE      |
      | AML    | Request Information | Information Requested | Query Team Group | MoneyGram  |
      | AML    | Request Information | Information Requested | Query Team Group | QuickPay   |
      | AML    | Request Information | Information Requested | Query Team Group | SarieMX    |
      | AML    | Request Information | Information Requested | Query Team Group | SWIFT      |
      | AML    | Request Information | Information Requested | Query Team Group | SARIE      |
      | AML    | Request Information | Information Requested | Query Team Group | MoneyGram  |
      | AML    | Request Information | Information Requested | Query Team Group | QuickPay   |
  
    Scenario Outline: Preparing No Response alert
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Active/Inactive | Active                |
      | Status          | Information Requested |
      | Data Source     | <DataSource>          |
    And I filter results by "Type/Sub-Type" column with "AML" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I hove over Key Actions button
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    And I search and select for "SNB AML Investigator Test" user in "AML Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    Then I am logging out
    
    Examples:
      | DataSource |
      | SarieMX    |
      | SWIFT      |
      | SARIE      |
      | MoneyGram  |
      | QuickPay   |
  
  Scenario Outline: Verify if AML Supervisor can perform Assign action from the New and any other statuses
 #1 Searching new alerts as Supervisor
    When I log into NetReveal as "aml_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
 #2 Checking Assign action on the New alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    And I search and select for "SNB AML Investigator Test" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
  #3 Checking Assign action on the Under Investigation alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    And I search and select for "SNB AML Investigator Test" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
  #4 Negative testing to ensure AML Supervisor does not have visibility on other key actions
    And I assert that Key Action "Request Information" is not present on Alert Details Page
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    And I assert that Key Action "Request Escalation" is not present on Alert Details Page
    Then I am logging out
    
    Examples:
      | Domain | DataSource |
      | AML    | SarieMX    |
      | AML    | SWIFT      |
      | AML    | SARIE      |
      | AML    | MoneyGram  |
      | AML    | QuickPay   |
  
    Scenario Outline: Verify if AML Supervisor can see Reject and Release actions and can perform Investigation Required action
    When I log into NetReveal as "aml_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I assert that Key Action "Assign" is present on Alert Details Page
    And I assert that Key Action "Investigation Required" is present on Alert Details Page
    And I assert that Key Action "<Action>" is present on Alert Details Page
    And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
    And I select key action type: "Investigation Required"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "SNB AML Investigator Test" user in "AML Investigator Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "Under Investigation"
    And I am logging out
    
    Examples:
      | Domain | Status            | Action  | DataSource |
      | AML    | Reject Requested  | Reject  | SarieMX    |
      | AML    | Release Requested | Release | SarieMX    |
      | AML    | Reject Requested  | Reject  | SWIFT      |
      | AML    | Release Requested | Release | SWIFT      |
      | AML    | Reject Requested  | Reject  | SARIE      |
      | AML    | Release Requested | Release | SARIE      |
      | AML    | Reject Requested  | Reject  | MoneyGram  |
      | AML    | Release Requested | Release | MoneyGram  |
      | AML    | Reject Requested  | Reject  | QuickPay   |
      | AML    | Release Requested | Release | QuickPay   |
  
  Scenario Outline: Verify if AML Supervisor can't see any actions on "Information Requested" and "No Response" alerts
   #1 Information Requested alert check
    When I log into NetReveal as "aml_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Active/Inactive | Active                |
      | Status          | Information Requested |
      | Data Source     | <DataSource>          |
    And I filter results by "Type/Sub-Type" column with "AML" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I assert that Key Action "Assign" is present on Alert Details Page
    And I assert that Key Action "No Response" is not present on Alert Details Page
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    #2 No Response alert check
    Then I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | No Response  |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "AML" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I assert that Key Action "Assign" is present on Alert Details Page
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Information" is not present on Alert Details Page
    And I assert that Key Action "Request Escalation" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    Then I am logging out
    
    Examples:
      | DataSource |
      | SarieMX    |
      | SWIFT      |
      | SARIE      |
      | MoneyGram  |
      | QuickPay   |
  
  
  Scenario Outline: Verify if AML Supervisor can perform Reject actions
  This below can be uncommented and modified once https://netreveal.atlassian.net/browse/SSSMP1VUIO-1061 is done
    When I log into NetReveal as "aml_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I hove over Key Actions button
    And I select key action type: "Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    Then I am logging out
    
    
    Examples:
      | Domain | Status           | DataSource |
      | AML    | Reject Requested | SarieMX    |
      | AML    | Reject Requested | SWIFT      |
      | AML    | Reject Requested | SARIE      |
      | AML    | Reject Requested | MoneyGram  |
      | AML    | Reject Requested | QuickPay   |
  
  Scenario Outline: - Positive test Release for AML Supervisor from Release Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I select key action type: "Assign"
    And I select value: "AML Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "SNB AML Investigator Test" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "AML Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    And I am logging out
    #login as AML Supervisor
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I search remembered Alert on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    #Release Action
    And I hove over Key Actions button
    And I select key action type: "<FinalAction>"
    And I select value: "<Reason>" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I wait for end of the processing
    And I click button with label: "Confirm"
    And I assert that Alert status is "<FinalStatus>"
    Then I am logging out
    
    Examples:
      | users          | Action          | Status            | FinalAction | Domain | Reason | FinalStatus | DataSource |
      | aml_supervisor | Request Release | Release Requested | Release     | AML    | Others | Released    | SarieMX    |
      | aml_supervisor | Request Release | Release Requested | Release     | AML    | Others | Released    | SWIFT      |
      | aml_supervisor | Request Release | Release Requested | Release     | AML    | Others | Released    | SARIE      |
      | aml_supervisor | Request Release | Release Requested | Release     | AML    | Others | Released    | MoneyGram  |
      | aml_supervisor | Request Release | Release Requested | Release     | AML    | Others | Released    | QuickPay   |