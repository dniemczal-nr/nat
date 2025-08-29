#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_dev293 -Dcucumber.filter.tags=@SSSMP1VUIO-267

@Background

@snb_apps_93
@SSSMP1VUIO-267
@snb_apps_93_1.3.0
@snb_apps_93_1.9.0
@snb_apps_93_006

Feature: SSSMP1VUIO-267-Query Team Alert Workflow Testing

  Background:
    Given I open NetReveal Environment

  Scenario: A test to check if RT messages sent from file are properly processed to generate alerts
#SARIE alerts test

  Scenario: A test to check if RT messages sent from file are properly processed to generate alerts - SARIE
    When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-267_Pain001New.xml"
    And I clear the message queue "SNB.FROM.NETREVEAL.1"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "5" seconds
    And I save the WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save the responses to file "testFiles/MxMessages/sanity/messages/267mxMessage.xml.out"
    And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/sanity/messages/267mxMessage.xml.out"
    And I remember the transactions IDs from the response file "testFiles/MxMessages/sanity/messages/267mxMessage.xml.out"

  Scenario Outline: Compliance Alert - Test Compliance No Response from Information Requested - SARIE
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I search for the remembered transaction ID number 1 in the Message Id field
    Then I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Assign
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Escalation
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"
    #Escalate to Compliance
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    #Compliance Request Information
    And I select key action type: "Compliance Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    And I logout
    #Log in as query_user
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I search remembered Alert on All Alerts Page
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Perform Compliance No Response from Information Requested
    And I select key action type: "Compliance No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    #Negative test to ensure prohibited actions are not visible
    And I assert that Key Action "Compliance Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Compliance Request Information" is not present on Alert Details Page
    And I assert that Key Action "Compliance Request Release" is not present on Alert Details Page
    And I assert that Key Action "Assign" is not present on Alert Details Page
    And I assert that Key Action "Invalid Escalation" is not present on Alert Details Page

    Examples:
      | users      |
      | query_user |


  Scenario Outline: Compliance Alert - Test Compliance Information Received from Information Requested - SARIE
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    Then I am providing and submitting a search criteria on Query Team Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Active/Inactive | Active                |
      | Status          | New                   |

    And I search for the remembered transaction ID number 2 in the Message Id field
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Assign
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Escalation
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"
    #Escalate to Compliance
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    #Compliance Request Information
    And I select key action type: "Compliance Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    And I logout
    #Perform Compliance Information Received from Information Requested
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I reset result view on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    And I select key action type: "Compliance Information Received"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "Compliance Confirmation"
    #Negative test to ensure prohibited actions are not visible
    And I assert that Key Action "Compliance Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Compliance Request Information" is not present on Alert Details Page
    And I assert that Key Action "Compliance Request Release" is not present on Alert Details Page
    And I assert that Key Action "Assign" is not present on Alert Details Page
    And I assert that Key Action "Invalid Escalation" is not present on Alert Details Page

    Examples:
      | users      |
      | query_user |


  Scenario Outline: Non-compliance Alert - Test No Response from Information Requested as Query Team - SARIE
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I search for the remembered transaction ID number 3 in the Message Id field
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Assign
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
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
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    And I logout
    #Log in as query_user
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I reset result view on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Execute No Response Action
    And I hove over Key Actions button
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
    #Negative test
    And I assert that Key Action "Request Information" is not present on Alert Details Page
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    And I assert that Key Action "Request Escalation" is not present on Alert Details Page
    And I assert that Key Action "Assign" is not present on Alert Details Page

    Examples:
      | users      |
      | query_user |

  Scenario Outline: Non-compliance Alert - Test Information Received from Information Requested as Query Team - SARIE
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I search for the remembered transaction ID number 4 in the Message Id field
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Assign
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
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
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    And I logout
    #Log in as query_user
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I reset result view on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Execute Information Received
    And I select key action type: "Information Received"
    And I search and select for "%_%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "Under Investigation"
    #Negative test
    And I assert that Key Action "Request Information" is not present on Alert Details Page
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    And I assert that Key Action "Request Escalation" is not present on Alert Details Page
    And I assert that Key Action "Assign" is not present on Alert Details Page


    Examples:
      | users      |
      | query_user |

#SWIFT alerts test

  Scenario: A test to check if RT messages sent from file are properly processed to generate alerts - SWIFT
    When I prepare a raw WLM TF messages from SVN file "SSSMP1VUIO-267_Pain001Swift.xml"
    And I clear the message queue "SNB.FROM.NETREVEAL.1"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "5" seconds
    And I save the WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save the responses to file "testFiles/MxMessages/sanity/messages/267mxMessage.xml.out"
    And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/sanity/messages/267mxMessage.xml.out"
    And I remember the transactions IDs from the response file "testFiles/MxMessages/sanity/messages/267mxMessage.xml.out"

  Scenario Outline: Compliance Alert - Test Compliance No Response from Information Requested - SWIFT
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I search for the remembered transaction ID number 1 in the Message Id field
    Then I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Assign
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Escalation
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"
    #Escalate to Compliance
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    #Compliance Request Information
    And I select key action type: "Compliance Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    And I logout
    #Log in as query_user
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I search remembered Alert on All Alerts Page
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Perform Compliance No Response from Information Requested
    And I select key action type: "Compliance No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    #Negative test to ensure prohibited actions are not visible
    And I assert that Key Action "Compliance Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Compliance Request Information" is not present on Alert Details Page
    And I assert that Key Action "Compliance Request Release" is not present on Alert Details Page
    And I assert that Key Action "Assign" is not present on Alert Details Page
    And I assert that Key Action "Invalid Escalation" is not present on Alert Details Page

    Examples:
      | users      |
      | query_user |

  Scenario Outline: Compliance Alert - Test Compliance Information Received from Information Requested - SWIFT
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    Then I am providing and submitting a search criteria on Query Team Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Active/Inactive | Active                |
      | Status          | New                   |

    And I search for the remembered transaction ID number 2 in the Message Id field
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Assign
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Escalation
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Escalation Requested"
    #Escalate to Compliance
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Alert status is "Compliance Confirmation"
    #Compliance Request Information
    And I select key action type: "Compliance Request Information"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
    And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
    And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
    And I click element by id: "Save"
    And I assert that Alert status is "Information Requested"
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    And I logout
    #Perform Compliance Information Received from Information Requested
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I reset result view on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    And I select key action type: "Compliance Information Received"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "Compliance Confirmation"
    #Negative test to ensure prohibited actions are not visible
    And I assert that Key Action "Compliance Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Compliance Request Information" is not present on Alert Details Page
    And I assert that Key Action "Compliance Request Release" is not present on Alert Details Page
    And I assert that Key Action "Assign" is not present on Alert Details Page
    And I assert that Key Action "Invalid Escalation" is not present on Alert Details Page

    Examples:
      | users      |
      | query_user |


  Scenario Outline: Non-compliance Alert - Test No Response from Information Requested as Query Team
  Scenario Outline: Non-compliance Alert - Test No Response from Information Requested as Query Team - SWIFT
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I search for the remembered transaction ID number 3 in the Message Id field
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Assign
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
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
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    And I logout
    #Log in as query_user
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I reset result view on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Execute No Response Action
    And I hove over Key Actions button
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
    #Negative test
    And I assert that Key Action "Request Information" is not present on Alert Details Page
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    And I assert that Key Action "Request Escalation" is not present on Alert Details Page
    And I assert that Key Action "Assign" is not present on Alert Details Page

    Examples:
      | users      |
      | query_user |

  Scenario Outline: Non-compliance Alert - Test Information Received from Information Requested as Query Team - SWIFT
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I am providing and submitting a search criteria on Query Team Alerts:
      | field           | value                 |
      | Date From       | 01/05/2009            |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I search for the remembered transaction ID number 4 in the Message Id field
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Assign
    And I select key action type: "Assign"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Request Information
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
    And I select the Alert Details subpage on the Alert Details page
    And I get Alert ID from main content on Alert Details Page
    And I logout
    #Log in as query_user
    And I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Query Team Alert Search"
    And I reset result view on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first Wlm Alert on the Query Alerts Search Page
    And I wait here for: "5" seconds
    #Execute Information Received
    And I select key action type: "Information Received"
    And I search and select for "%_%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I assert that Workflow completion success message is visible on Confirmation page
    And I assert that Alert status is "Under Investigation"
    #Negative test
    And I assert that Key Action "Request Information" is not present on Alert Details Page
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    And I assert that Key Action "Request Escalation" is not present on Alert Details Page
    And I assert that Key Action "Assign" is not present on Alert Details Page


    Examples:
      | users      |
      | query_user |


