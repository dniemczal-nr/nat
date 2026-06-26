#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-63 -Dheadless=false


@snb_apps_93
@SSSMP1VUIO-63
@snb_apps_93_1.0.0
@snb_apps_93_003


Feature: SSSMP1VUIO-63-Workflow Action Wizard Screens By Domain And Action Name-AML domain

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if after logging in as admin the user can see different wizard screens depends on workflow actions on AML Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value    |
      | Alert ID        | <alerts> |
      | Active/Inactive | Active   |
      | Status          | New      |
    And I filter results by "Type/Sub-Type" column with "AML" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Checking Investigator wizard screen
    And I select key action type: "Assign"
    And I see only following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Checking Supervisor Wizard Screen
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | AML Supervisor Group | GROUP_ID            |
    And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
    #Go back to Under Investigation status

    And I select key action type: "Investigation Required"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Under Investigation"
    #Checking Query Team Wizard Screen

    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                                         | DROPDOWN FIELD NAME |
      | Query Team Group                              | GROUP_ID            |
      | Payment Operations, AML, SSU Query Team Group | GROUP_ID            |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    Then I am logging out

    Examples:
      | users | alerts |
      | admin | W%     |


  Scenario Outline: Verify if after logging in as admin the user can see different wizard screens depends on workflow actions on Compliance Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value    |
      | Alert ID        | <alerts> |
      | Active/Inactive | Active   |
      | Status          | New      |
    And I filter results by "Type/Sub-Type" column with "Compliance" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Checking Investigator wizard screen
    And I select key action type: "Assign"
    And I see only following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | Compliance Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Checking Supervisor Wizard Screen
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                       | DROPDOWN FIELD NAME |
      | Compliance Supervisor Group | GROUP_ID            |
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
    #Go back to Under Investigation status

    And I select key action type: "Investigation Required"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | Compliance Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Under Investigation"
    #Checking Query Team Wizard Screen

    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                                         | DROPDOWN FIELD NAME |
      | Query Team Group                              | GROUP_ID            |
      | Payment Operations, AML, SSU Query Team Group | GROUP_ID            |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    Then I am logging out

    Examples:
      | users | alerts |
      | admin | W%     |

  Scenario Outline: Verify if after logging in as admin the user can see different wizard screens depends on workflow actions on Payment Operations Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value    |
      | Alert ID        | <alerts> |
      | Active/Inactive | Active   |
      | Status          | New      |
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Checking Investigator wizard screen
    And I select key action type: "Assign"
    And I see only following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Checking Query Team Wizard Screen
    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                                         | DROPDOWN FIELD NAME |
      | Query Team Group                              | GROUP_ID            |
      | Payment Operations, AML, SSU Query Team Group | GROUP_ID            |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    #Go back to Under Investigation status - wrong order
    And I select key action type: "Information Received"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I assert that Alert status is "Under Investigation"
    #Request Escalation - wrong order

    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                               | DROPDOWN FIELD NAME |
      | Payment Operations Supervisor Group | GROUP_ID            |
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"
    #Test Compliance escalation wizard screen
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | Compliance Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    #Test Invalid escalation back to original investigator wizard screen

    And I select key action type: "Invalid Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Under Investigation"
    Then I am logging out


    Examples:
      | users | alerts |
      | admin | W%     |

  Scenario Outline: Verify if after logging in as admin the user can see different wizard screens depends on workflow actions on SSU Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value    |
      | Alert ID        | <alerts> |
      | Active/Inactive | Active   |
      | Status          | New      |
    And I filter results by "Type/Sub-Type" column with "SSU" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    #Checking Investigator wizard screen
    And I select key action type: "Assign"
    And I see only following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | SSU Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Checking Supervisor Wizard Screen
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                | DROPDOWN FIELD NAME |
      | SSU Supervisor Group | GROUP_ID            |
    And I search and select for "%System%" user in "SSU Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"
    #Go back to Under Investigation status

    And I select key action type: "Investigation Required"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | SSU Investigator Group | GROUP_ID            |
    And I search and select for "%System%" user in "SSU Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Under Investigation"
    #Checking Query Team Wizard Screen

    And I select key action type: "Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I see only following values in dropdown field
      | VALUE                                         | DROPDOWN FIELD NAME |
      | Query Team Group                              | GROUP_ID            |
      | Payment Operations, AML, SSU Query Team Group | GROUP_ID            |
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    Then I am logging out

    Examples:
      | users | alerts |
      | admin | W%     |
