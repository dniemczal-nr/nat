#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_dev293 -Dcucumber.filter.tags=@SSSMP1VUIO-264

@Background

@snb_apps_93
@SSSMP1VUIO-264
@snb_apps_93_2.00.0
@snb_apps_93_006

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
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
#    And I click button with label: "Select View"
#    And I click on link with text: "Watch List Manager"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
#    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
 #3 Moving alert to Reject Requested, Release Requested statuses
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE   | DROPDOWN FIELD NAME |
      | <Group> | GROUP_ID            |
    And I search and select for "%System%" user in "<Group>" group on the Search EIM User Page
    And I assert that Alert status is "<Status>"
    Then I am logging out

    Examples:
      | Alerts | Domain | Action          | Status            | Group                | DataSource |
      | W%     | AML    | Request Reject  | Reject Requested  | AML Supervisor Group | SarieMX    |
      | W%     | AML    | Request Release | Release Requested | AML Supervisor Group | SarieMX    |
      | W%     | AML    | Request Reject  | Reject Requested  | AML Supervisor Group | SWIFT      |
      | W%     | AML    | Request Release | Release Requested | AML Supervisor Group | SWIFT      |
      | W%     | AML    | Request Reject  | Reject Requested  | AML Supervisor Group | SARIE      |
      | W%     | AML    | Request Release | Release Requested | AML Supervisor Group | SARIE      |


  Scenario Outline: Preparing Information Requested alerts
   #1 Searching new alerts as admin
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I click button with label: "Select View"
#    And I click on link with text: "Watch List Manager"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
#    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
 #3 Moving alerts to Information Requested statuses
    And I hove over Key Actions button
    And I select key action type: "<Action>"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "<Group>" group on the Search EIM User Page
    And I assert that Alert status is "<Status>"
    Then I am logging out

    Examples:
      | Alerts | Domain | Action              | Status                | Group            | DataSource  |
      | W%     | AML    | Request Information | Information Requested | Query Team Group | SarieMX     |
      | W%     | AML    | Request Information | Information Requested | Query Team Group | SWIFT       |
      | W%     | AML    | Request Information | Information Requested | Query Team Group | SARIE       |


  Scenario Outline: Preparing No Response alert
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I click button with label: "Select View"
#    And I click on link with text: "Watch List Manager"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Alert ID        | W%                    |
      | Active/Inactive | Active                |
      | Status          | Information Requested |
      | Data Source     | <DataSource>          |
#    And I am searching for alert with ID "W%" on all alerts page
    And I filter results by "Type/Sub-Type" column with "AML" value
#    And I filter results by "Status" column with "Information Requested" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I hove over Key Actions button
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    Then I am logging out

    Examples:
      | DataSource |
      | SarieMX    |
      | SWIFT      |

  Scenario Outline: Verify if AML Supervisor can perform Assign action from the New and any other statuses
 #1 Searching new alerts as Supervisor
    When I log into NetReveal as "aml_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
#    And I click button with label: "Select View"
#    And I click on link with text: "Watch List Manager"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
#    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
 #2 Checking Assign action on the New alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
  #3 Checking Assign action on the Under Investigation alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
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
      | Alerts | Domain | DataSource  |
      | W%     | AML    | SarieMX     |
      | W%     | AML    | SWIFT       |
      | W%     | AML    | SARIE       |


  Scenario Outline: Verify if AML Supervisor can see Reject and Release actions and can perform Investigation Required action
    When I log into NetReveal as "aml_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I click button with label: "Select View"
#    And I click on link with text: "Watch List Manager"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
#    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "<Status>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I assert that Key Action "Assign" is present on Alert Details Page
    And I assert that Key Action "Investigation Required" is present on Alert Details Page
    And I assert that Key Action "<Action>" is present on Alert Details Page
    And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
    And I select key action type: "Investigation Required"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "Under Investigation"
    And I am logging out

    Examples:
      | Alerts | Domain | Status            | Action  | DataSource |
      | W%     | AML    | Reject Requested  | Reject  | SarieMX    |
      | W%     | AML    | Release Requested | Release | SarieMX    |
      | W%     | AML    | Reject Requested  | Reject  | SWIFT      |
      | W%     | AML    | Release Requested | Release | SWIFT      |
      | W%     | AML    | Reject Requested  | Reject  | SARIE      |
      | W%     | AML    | Release Requested | Release | SARIE      |

  Scenario Outline: Verify if AML Supervisor can't see any actions on "Information Requested" and "No Response" alerts
   #1 Information Requested alert check
    When I log into NetReveal as "aml_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I click button with label: "Select View"
#    And I click on link with text: "Watch List Manager"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
#    And I am searching for alert with ID "W%" on all alerts page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Alert ID        | W%                    |
      | Active/Inactive | Active                |
      | Status          | Information Requested |
      | Data Source     | <DataSource>          |
    And I filter results by "Type/Sub-Type" column with "AML" value
#    And I filter results by "Status" column with "Information Requested" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I assert that Key Action "Assign" is present on Alert Details Page
    And I assert that Key Action "No Response" is not present on Alert Details Page
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
    #2 No Response alert check
    Then I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I click button with label: "Select View"
#    And I click on link with text: "Watch List Manager"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | W%           |
      | Active/Inactive | Active       |
      | Status          | No Response  |
      | Data Source     | <DataSource> |
#    And I am searching for alert with ID "W%" on all alerts page
    And I filter results by "Type/Sub-Type" column with "AML" value
#    And I filter results by "Status" column with "No Response" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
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


  Scenario Outline: Verify if AML Supervisor can perform Reject actions
  This below can be uncommented and modified once https://netreveal.atlassian.net/browse/SSSMP1VUIO-1061 is done
    When I log into NetReveal as "aml_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I click button with label: "Select View"
#    And I click on link with text: "Watch List Manager"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
#    And I am searching for alert with ID "<Alerts>" on all alerts page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | <Status>     |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Status" column with "<Status>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
#    And I wait here for: "5" seconds
    #execute Reject action
    And I hove over Key Actions button
    And I select key action type: "Reject"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I enter value: "<Comment>" to text field with Id: "WLM_SelectReasonAndComment_GetNextForSeniors__WLM_WFComment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "Rejected"
    Then I am logging out


    Examples:
      | Alerts | Domain | Status           | DataSource  |
      | W%     | AML    | Reject Requested | SarieMX     |
      | W%     | AML    | Reject Requested | SWIFT       |
      | W%     | AML    | Reject Requested | SARIE       |

  Scenario Outline: - Positive test Release for AML Supervisor from Release Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I am clearing search criteria on All Alerts Page
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
#    And I filter results by "Data source" column with "SarieMX" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "AML Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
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
    And I wait here for: "5" seconds
    #Release Action
    And I hove over Key Actions button
    And I select key action type: "<FinalAction>"
    And I select value: "<Reason>" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I wait here for: "5" seconds
    And I click button with label: "Confirm"
    And I assert that Alert status is "<FinalStatus>"
    Then I am logging out


    Examples:
      | users          | Action          | Status            | FinalAction | Alerts | Domain | Reason | FinalStatus | DataSource  |
      | aml_supervisor | Request Release | Release Requested | Release     | W%     | AML    | Others | Released    | SarieMX     |
      | aml_supervisor | Request Release | Release Requested | Release     | W%     | AML    | Others | Released    | SWIFT       |
      | aml_supervisor | Request Release | Release Requested | Release     | W%     | AML    | Others | Released    | SARIE       |
  #Scenario: Verify if AML Supervisor can perform Exclude action from the Release Requested and from Released statuses.
  #Exclude action is not yet agreed with the SNB


  #Scenario: Verify if AML Supervisor can set Priority Flag for the Alert
  #Set Up Priority Flag will be implemented in: https://netreveal.atlassian.net/browse/SSSMP1VUIO-104


