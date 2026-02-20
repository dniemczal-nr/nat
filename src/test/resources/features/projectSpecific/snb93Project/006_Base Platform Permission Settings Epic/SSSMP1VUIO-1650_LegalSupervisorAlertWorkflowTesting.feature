#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1650 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-1650
@snb_apps_93_2.02.0
#@snb_apps_93_006

Feature: SSSMP1VUIO-1650 Legal Supervisor Alert Workflow permissions
  
  Background:
    Given I open NetReveal Environment
  
  Scenario Outline: Preparing Reject Requested and Release Requested alerts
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
    And I search and select for "SNB Legal Investigator Test" user in "Legal Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
 #3 Moving alert to Reject Requested, Release Requested statuses
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE   | DROPDOWN FIELD NAME |
      | <Group> | GROUP_ID            |
    And I search and select for "SNB Legal Supervisor Test" user in "<Group>" group on the Search EIM User Page
    And I assert that Alert status is "<Status>"
    Then I am logging out
    
    Examples:
      | Domain | Action          | Status            | Group                  | DataSource |
      | Legal  | Request Reject  | Reject Requested  | Legal Supervisor Group | SarieMX    |
      | Legal  | Request Release | Release Requested | Legal Supervisor Group | SarieMX    |
      | Legal  | Request Reject  | Reject Requested  | Legal Supervisor Group | SWIFT      |
      | Legal  | Request Release | Release Requested | Legal Supervisor Group | SWIFT      |
      | Legal  | Request Reject  | Reject Requested  | Legal Supervisor Group | SARIE      |
      | Legal  | Request Release | Release Requested | Legal Supervisor Group | SARIE      |
      | Legal  | Request Reject  | Reject Requested  | Legal Supervisor Group | QuickPay   |
      | Legal  | Request Release | Release Requested | Legal Supervisor Group | QuickPay   |
      | Legal  | Request Reject  | Reject Requested  | Legal Supervisor Group | SarieMX    |
      | Legal  | Request Release | Release Requested | Legal Supervisor Group | SarieMX    |
      | Legal  | Request Reject  | Reject Requested  | Legal Supervisor Group | SWIFT      |
      | Legal  | Request Release | Release Requested | Legal Supervisor Group | SWIFT      |
      | Legal  | Request Reject  | Reject Requested  | Legal Supervisor Group | SARIE      |
      | Legal  | Request Release | Release Requested | Legal Supervisor Group | SARIE      |
      | Legal  | Request Reject  | Reject Requested  | Legal Supervisor Group | QuickPay   |
      | Legal  | Request Release | Release Requested | Legal Supervisor Group | QuickPay   |
  
  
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
    And I search and select for "SNB Legal Investigator Test" user in "Legal Investigator Group" group on the Search EIM User Page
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
      | Legal  | Request Information | Information Requested | Query Team Group | SarieMX    |
      | Legal  | Request Information | Information Requested | Query Team Group | SWIFT      |
      | Legal  | Request Information | Information Requested | Query Team Group | SARIE      |
      | Legal  | Request Information | Information Requested | Query Team Group | QuickPay   |
      | Legal  | Request Information | Information Requested | Query Team Group | SarieMX    |
      | Legal  | Request Information | Information Requested | Query Team Group | SWIFT      |
      | Legal  | Request Information | Information Requested | Query Team Group | SARIE      |
      | Legal  | Request Information | Information Requested | Query Team Group | QuickPay   |
      | Legal  | Request Information | Information Requested | Query Team Group | SarieMX    |
      | Legal  | Request Information | Information Requested | Query Team Group | SWIFT      |
      | Legal  | Request Information | Information Requested | Query Team Group | SARIE      |
      | Legal  | Request Information | Information Requested | Query Team Group | QuickPay   |
  
  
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
    And I search and select for "SNB Legal Investigator Test" user in "Legal Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    Then I am logging out
    
    Examples:
      | DataSource |
      | SarieMX    |
      | SWIFT      |
      | SARIE      |
      | QuickPay   |
  
  Scenario Outline: Verify if AML Supervisor can perform Assign action from the New and any other statuses
 #1 Searching new alerts as Supervisor
    When I log into NetReveal as "legal_supervisor"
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
    And I search and select for "SNB Legal Investigator Test" user in "Legal Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
  #3 Checking Assign action on the Under Investigation alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    And I search and select for "SNB Legal Investigator Test" user in "Legal Investigator Group" group on the Search EIM User Page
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
      | Legal  | SarieMX    |
      | Legal  | SWIFT      |
      | Legal  | SARIE      |
      | Legal  | QuickPay   |
  
  
  Scenario Outline: Verify if AML Supervisor can see Reject and Release actions and can perform Investigation Required action
    When I log into NetReveal as "legal_supervisor"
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
    And I search and select for "SNB Legal Investigator Test" user in "Legal Investigator Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "Under Investigation"
    And I am logging out
    
    Examples:
      | Domain | Status            | Action  | DataSource |
      | Legal  | Reject Requested  | Reject  | SarieMX    |
      | Legal  | Release Requested | Release | SarieMX    |
      | Legal  | Reject Requested  | Reject  | SWIFT      |
      | Legal  | Release Requested | Release | SWIFT      |
      | Legal  | Reject Requested  | Reject  | SARIE      |
      | Legal  | Release Requested | Release | SARIE      |
      | Legal  | Reject Requested  | Reject  | QuickPay   |
      | Legal  | Release Requested | Release | QuickPay   |
  
  
  Scenario Outline: Verify if AML Supervisor can't see any actions on "Information Requested" and "No Response" alerts
   #1 Information Requested alert check
    When I log into NetReveal as "legal_supervisor"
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
      | QuickPay   |
  
  
  Scenario Outline: Verify if AML Supervisor can perform Reject actions
  This below can be uncommented and modified once https://netreveal.atlassian.net/browse/SSSMP1VUIO-1061 is done
    When I log into NetReveal as "legal_supervisor"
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
      | Legal  | Reject Requested | SarieMX    |
      | Legal  | Reject Requested | SWIFT      |
      | Legal  | Reject Requested | SARIE      |
      | Legal  | Reject Requested | QuickPay   |
  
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
    And I select value: "Legal Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "SNB Legal Investigator Test" user in "Legal Investigator Group" group on the Search EIM User Page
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
      | users            | Action          | Status            | FinalAction | Domain | Reason | FinalStatus | DataSource |
      | legal_supervisor | Request Release | Release Requested | Release     | Legal  | Others | Released    | SarieMX    |
      | legal_supervisor | Request Release | Release Requested | Release     | Legal  | Others | Released    | SWIFT      |
      | legal_supervisor | Request Release | Release Requested | Release     | Legal  | Others | Released    | SARIE      |
      | legal_supervisor | Request Release | Release Requested | Release     | Legal  | Others | Released    | QuickPay   |




