#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_dev293 -Dcucumber.filter.tags=@SSSMP1VUIO-262

@Background

@snb_apps_93
@SSSMP1VUIO-266
@snb_apps_93_2.02.0
@snb_apps_93_005
  #changed for time-saver strategy

Feature: SSSMP1VUIO-266-Compliance Supervisor Alert Workflow permissions

  Background:
    Given I open NetReveal Environment

#  Scenario: Prepare test message
#    #SOAP has limitation to single message only, so sending multiple messages to create enough alerts for testing
#    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
#      | SSSMP1VUIO-266.xml |
#      | SSSMP1VUIO-266.xml |
#      | SSSMP1VUIO-266.xml |
#      | SSSMP1VUIO-266.xml |
#      | SSSMP1VUIO-266.xml |
#      | SSSMP1VUIO-266.xml |
#      | SSSMP1VUIO-266.xml |
#      | SSSMP1VUIO-266.xml |

  Scenario Outline: 1- Negative test for Compliance Supervisor from Under Investigation status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
  # Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | Compliance Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    And I assert that Key Action "Request Information" is not present on Alert Details Page
    And I assert that Key Action "Request Reject" is not present on Alert Details Page

    Examples:
      | users                 | Alerts | Domain     | DataSource  |
      | Compliance_supervisor | W%     | Compliance | SarieMX     |
      | Compliance_supervisor | W%     | Compliance | SWIFT       |
      | Compliance_supervisor | W%     | Compliance | SARIE       |
      | Compliance_supervisor | W%     | Compliance | MoneyGram   |
    #  | Compliance_supervisor | W%     | Compliance | QuickPay    |

  Scenario Outline: 2 - Negative test for Compliance Supervisor from Information Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | Compliance Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE            | DROPDOWN FIELD NAME |
      | Query Team Group | GROUP_ID            |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    Then I am logging out
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I assert that Key Action "Information Received" is not present on Alert Details Page
    And I assert that Key Action "No Response" is not present on Alert Details Page

    Examples:
      | users                 | Alerts | Domain     | DataSource  |
      | Compliance_supervisor | W%     | Compliance | SarieMX     |
      | Compliance_supervisor | W%     | Compliance | SWIFT       |
      | Compliance_supervisor | W%     | Compliance | SARIE       |
      | Compliance_supervisor | W%     | Compliance | MoneyGram   |
    #  | Compliance_supervisor | W%     | Compliance | QuickPay    |

  Scenario Outline: 3 - Negative test for Compliance Supervisor from No Response status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
 #2 Perform initial assign action for the alert
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | Compliance Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see following values in dropdown field
      | VALUE            | DROPDOWN FIELD NAME |
      | Query Team Group | GROUP_ID            |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    #Execute No Response action
    And I hove over Key Actions button
    And I click button with label: "No Response"
    And I see following values in dropdown field
      | VALUE                   | DROPDOWN FIELD NAME |
      | No Information Provided | REASON_CODE         |
    And I add and save comment on the Reason and Comment page
    And I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | Compliance Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "No Response"
    #Login as Compliance Supervisor
    Then I am logging out
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    And I assert that Key Action "Request Information" is not present on Alert Details Page

    Examples:
      | users                 | Alerts | Domain     | DataSource  |
      | Compliance_supervisor | W%     | Compliance | SarieMX     |
      | Compliance_supervisor | W%     | Compliance | SWIFT       |
      | Compliance_supervisor | W%     | Compliance | SARIE       |
      | Compliance_supervisor | W%     | Compliance | MoneyGram   |
    #  | Compliance_supervisor | W%     | Compliance | QuickPay    |


  Scenario Outline: 4 - Positive test Investigation Required for Compliance Supervisor from Reject Requested, Release Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    #Execute Assign action
    When I hove over Key Actions button
    And I select key action type: "Assign"
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #MAKING REQUEST RELEASE ACTION ON ALERT
    When I hove over Key Actions button
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    Then I am logging out
    #login as Compliance Supervisor
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Investigation Required action
    When I hove over Key Actions button
    And I select key action type: "Investigation Required"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    Then I assert that Alert status is "Under Investigation"

    Examples:
      | users                 | Action          | Status            | Alerts | Domain     | DataSource |
      | Compliance_supervisor | Request Release | Release Requested | W%     | Compliance | SarieMX    |
      | Compliance_supervisor | Request Reject  | Reject Requested  | W%     | Compliance | SarieMX    |
      | Compliance_supervisor | Request Release | Release Requested | W%     | Compliance | SWIFT      |
      | Compliance_supervisor | Request Reject  | Reject Requested  | W%     | Compliance | SWIFT      |
      | Compliance_supervisor | Request Release | Release Requested | W%     | Compliance | SARIE      |
      | Compliance_supervisor | Request Reject  | Reject Requested  | W%     | Compliance | SARIE      |
      | Compliance_supervisor | Request Release | Release Requested | W%     | Compliance | MoneyGram  |
      | Compliance_supervisor | Request Reject  | Reject Requested  | W%     | Compliance | MoneyGram  |
    #  | Compliance_supervisor | Request Release | Release Requested | W%     | Compliance | QuickPay   |
    #  | Compliance_supervisor | Request Reject  | Reject Requested  | W%     | Compliance | QuickPay   |


  Scenario Outline: 5 - Positive test Reject,Release for Compliance Supervisor from Reject Requested, Release Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    Then I am logging out
    #login as Compliance Supervisor
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I search remembered Alert on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    #Execute Release action
    And I assert that Key Action "<FinalAction>" is present on Alert Details Page

    Examples:
      | users                 | Action          | Status            | FinalAction | Alerts | Domain     | DataSource |
      | Compliance_supervisor | Request Release | Release Requested | Release     | W%     | Compliance | SarieMX    |
      | Compliance_supervisor | Request Reject  | Reject Requested  | Reject      | W%     | Compliance | SarieMX    |
      | Compliance_supervisor | Request Release | Release Requested | Release     | W%     | Compliance | SWIFT      |
      | Compliance_supervisor | Request Reject  | Reject Requested  | Reject      | W%     | Compliance | SWIFT      |
      | Compliance_supervisor | Request Release | Release Requested | Release     | W%     | Compliance | SARIE      |
      | Compliance_supervisor | Request Reject  | Reject Requested  | Reject      | W%     | Compliance | SARIE      |
      | Compliance_supervisor | Request Release | Release Requested | Release     | W%     | Compliance | MoneyGram  |
      | Compliance_supervisor | Request Reject  | Reject Requested  | Reject      | W%     | Compliance | MoneyGram  |
    #  | Compliance_supervisor | Request Release | Release Requested | Release     | W%     | Compliance | QuickPay   |
    #  | Compliance_supervisor | Request Reject  | Reject Requested  | Reject      | W%     | Compliance | QuickPay   |

  Scenario Outline: 6 - Negative test for Compliance Supervisor from Compliance Confirmation
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | <Alerts>     |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
  # Execute Assign action
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
  # Execute Request Escalation action
    When I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "Escalation Requested"
  # Execute Escalate to Compliance action
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Alert status is "Compliance Confirmation"
    Then I am logging out
  # Login as Compliance Supervisor and perform assertions
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
  # Assert negative actions are not present
    And I assert that Key Action "Compliance Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Compliance Request Release" is not present on Alert Details Page
    And I assert that Key Action "Compliance Request Information" is not present on Alert Details Page

    Examples:
      | users                 | Alerts | Domain             | DataSource  |
      | Compliance_supervisor | W%     | Payment Operations | SarieMX     |
      | Compliance_supervisor | W%     | Payment Operations | SWIFT       |
      | Compliance_supervisor | W%     | Payment Operations | SARIE       |
      | Compliance_supervisor | W%     | Payment Operations | MoneyGram   |
    #  | Compliance_supervisor | W%     | Payment Operations | QuickPay    |

  Scenario Outline: 7 - Positive test Compliance Investigation Required for Compliance Supervisor from Reject Requested, Release Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | W%           |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    #Execute Assign to Under Investigation action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
  #Execute Request Escalation
    When I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
  #Execute Escalate to Compliance
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    #Execute Compliance Request Reject action
    And I hove over Key Actions button
    And I select key action type: "<Action>"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "<Status>"
    Then I am logging out
  # Login as Compliance Supervisor and perform assertions
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I search remembered Alert on All Alerts Page
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
  #Execute Compliance Investigation Required (From Reject Requested)
    And I select key action type: "Compliance Investigation Required"
    And I select value: "More Investigation Required" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    And I assert that Key Action "Assign" is present on Alert Details Page

    Examples:
      | users                 | Action                     | Status            | DataSource |
      | Compliance_supervisor | Compliance Request Release | Release Requested | SarieMX    |
      | Compliance_supervisor | Compliance Request Reject  | Reject Requested  | SarieMX    |
      | Compliance_supervisor | Compliance Request Release | Release Requested | SWIFT      |
      | Compliance_supervisor | Compliance Request Reject  | Reject Requested  | SWIFT      |
      | Compliance_supervisor | Compliance Request Release | Release Requested | SARIE      |
      | Compliance_supervisor | Compliance Request Reject  | Reject Requested  | SARIE      |
      | Compliance_supervisor | Compliance Request Release | Release Requested | MoneyGram  |
      | Compliance_supervisor | Compliance Request Reject  | Reject Requested  | MoenyGram  |

    #  | Compliance_supervisor | Compliance Request Release | Release Requested | QuickPay   |
    #  | Compliance_supervisor | Compliance Request Reject  | Reject Requested  | QuickPay   |


  Scenario Outline: 8 - Positive test Release for Compliance Supervisor from Release Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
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
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Compliance Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Under Investigation"
    #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Alert status is "<Status>"
    Then I am logging out
    #login as Compliance Supervisor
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

    Examples:
      | users                 | Action          | Status            | FinalAction | Alerts | Domain     | Reason | FinalStatus | DataSource  |
      | Compliance_supervisor | Request Release | Release Requested | Release     | W%     | Compliance | Others | Released    | SarieMX     |
      | Compliance_supervisor | Request Release | Release Requested | Release     | W%     | Compliance | Others | Released    | SWIFT       |
      | Compliance_supervisor | Request Release | Release Requested | Release     | W%     | Compliance | Others | Released    | SARIE       |
      | Compliance_supervisor | Request Release | Release Requested | Release     | W%     | Compliance | Others | Released    | MoneyGram   |
   #   | Compliance_supervisor | Request Release | Release Requested | Release     | W%     | Compliance | Others | Released    | QuickPay    |