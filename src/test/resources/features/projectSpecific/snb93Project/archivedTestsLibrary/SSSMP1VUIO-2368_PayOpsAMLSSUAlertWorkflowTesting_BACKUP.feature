#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2368 -Dheadless=false



#@snb_apps_93
#@SSSMP1VUIO-2368
#@snb_apps_93_2.05.0
#@snb_apps_93_006


Feature: SSSMP1VUIO-2368-PayOpsAMLSSU Alert Workflow permissions

    Background:
        Given I open NetReveal Environment

    Scenario: Sending an MX message using MQ, and checking the WLM response for test data purposes
        When I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-739_Pain001.xml"
        And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_PAYOPS_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_SSU_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_AML_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_AML_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_AML_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_SSU_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
        When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_PAYOPS_TESTDATA.xml"
        And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"


    Scenario: Sending an MT message using SOAP, and checking the WLM response
   #We generate alerts so we can have enough for testing
        When I send messages via SOAP API from files 15 times and return with "HIT"
            | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml |

   #POSITIVE TESTING, ALL ACTIONS THAT CAN BE DONE BY THE USER

   #Testing that the user can use the No Response action in status Information Requested
    Scenario Outline: Non-compliance Alert - Test No Response from Information Requested
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->Query Team Alert Search"
        And I am providing and submitting a search criteria on Query Team Alerts:
            | field           | value      |
            | Date From       | 01/05/2009 |
            | Active/Inactive | Active     |
            | Status          | New        |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
        And I select the first Wlm Alert on the Query Alerts Search Page
        And I wait for end of the processing
   #Assign
        And I select key action type: "Assign"
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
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
   #Log in as payment_operations_aml_ssu_query_user
   #Reliably find the alert processed by the previous user via its last status instead of a remembered Alert ID
        And I log into NetReveal as "payment_operations_aml_ssu_query_user"
        And I am on Main Menu
        And I open menu item: "Group Work->Query Team Alert Search"
        And I am providing and submitting a search criteria on Query Team Alerts:
            | field           | value                 |
            | Date From       | 01/05/2009            |
            | Active/Inactive | Active                |
            | Status          | Information Requested |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
        And I select the first Wlm Alert on the Query Alerts Search Page
        And I wait for end of the processing
   #Execute No Response Action
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"
        Then I am logging out

        Examples:
            | DataSource | TypeSubType        | GroupName                             |
            | SarieMX    | Payment Operations | Payment Operations Investigator Group |
            | SWIFT      | Payment Operations | Payment Operations Investigator Group |
            | SARIE      | Payment Operations | Payment Operations Investigator Group |
            | MoneyGram  | Payment Operations | Payment Operations Investigator Group |
            | SarieMX    | AML                | AML Investigator Group                |
            | SWIFT      | AML                | AML Investigator Group                |
            | SARIE      | AML                | AML Investigator Group                |
            | MoneyGram  | AML                | AML Investigator Group                |
            | SarieMX    | Payment Operations | Payment Operations Investigator Group |
            | SWIFT      | Payment Operations | Payment Operations Investigator Group |
            | SARIE      | Payment Operations | Payment Operations Investigator Group |
            | MoneyGram  | Payment Operations | Payment Operations Investigator Group |
            | SarieMX    | AML                | AML Investigator Group                |
            | SWIFT      | AML                | AML Investigator Group                |
            | SARIE      | AML                | AML Investigator Group                |
            | MoneyGram  | AML                | AML Investigator Group                |

  # Check that the user can use Information Received action at status Information Requested
    Scenario Outline: Non-compliance Alert - Test Information Received from Information Requested
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->Query Team Alert Search"
        And I am providing and submitting a search criteria on Query Team Alerts:
            | field           | value      |
            | Date From       | 01/05/2009 |
            | Active/Inactive | Active     |
            | Status          | New        |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
        And I select the first Wlm Alert on the Query Alerts Search Page
        And I wait for end of the processing
    #Assign
        And I select key action type: "Assign"
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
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
   #Log in as payment_operations_aml_ssu_query_user
   #Reliably find the alert processed by the previous user via its last status instead of a remembered Alert ID
        And I log into NetReveal as "payment_operations_aml_ssu_query_user"
        And I am on Main Menu
        And I open menu item: "Group Work->Query Team Alert Search"
        And I am providing and submitting a search criteria on Query Team Alerts:
            | field           | value                 |
            | Date From       | 01/05/2009            |
            | Active/Inactive | Active                |
            | Status          | Information Requested |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
        And I select the first Wlm Alert on the Query Alerts Search Page
        And I wait for end of the processing
   #Execute Information Received
        And I select key action type: "Information Received"
        And I search and select for "%_%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I assert that Workflow completion success message is visible on Confirmation page
        And I assert that Alert status is "Under Investigation"
        Then I am logging out


        Examples:
            | DataSource | TypeSubType        | GroupName                             |
            | SarieMX    | Payment Operations | Payment Operations Investigator Group |
            | SWIFT      | Payment Operations | Payment Operations Investigator Group |
            | SARIE      | Payment Operations | Payment Operations Investigator Group |
            | MoneyGram  | Payment Operations | Payment Operations Investigator Group |
            | SarieMX    | AML                | AML Investigator Group                |
            | SWIFT      | AML                | AML Investigator Group                |
            | SARIE      | AML                | AML Investigator Group                |
            | MoneyGram  | AML                | AML Investigator Group                |
            | SarieMX    | Payment Operations | Payment Operations Investigator Group |
            | SWIFT      | Payment Operations | Payment Operations Investigator Group |
            | SARIE      | Payment Operations | Payment Operations Investigator Group |
            | MoneyGram  | Payment Operations | Payment Operations Investigator Group |
            | SarieMX    | AML                | AML Investigator Group                |
            | SWIFT      | AML                | AML Investigator Group                |
            | SARIE      | AML                | AML Investigator Group                |
            | MoneyGram  | AML                | AML Investigator Group                |


    #Testing that user can perform Mass Assign action for Payment Operations Alerts
    Scenario Outline: Verify if PayOpsAMLSSU can perform Mass Assign action to Payment Operations Alerts
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I filter results by "Realtime Message ID" column with "<RtMessage>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
   #Assign
        And I select key action type: "Assign"
        And I search and select for "Payment Operations, AML, SSU Query Team Group" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I logout
        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | <alerts>            |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I filter results by "Realtime Message ID" column with "<RtMessage>" value
        And I select first checkbox on Alert Details Page
        And I click button with label: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        Then I am logging out

        Examples:
            | alerts | users                                 | GroupName                             | Domain             | DataSource | RtMessage                   |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | SarieMX    | SSSMP1VUIO#SARIEMX#PayOps   |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | SWIFT      | SSSMP1VUIO#SWIFTMT#PAYOPS   |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | SARIE      | SSSMP1VUIO#SWIFTMT#PAYOPS   |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | MoneyGram  | SSSMP1VUIO#MONEYGRAM#PAYOPS |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | QuickPay   | SSSMP1VUIO#QUICKPAY         |

   # Verify that user can perfrom Request Release and Request Reject from under investigation and No Response
    Scenario Outline: Verify if PayOpsAMLSSU can perform Request Release and Request Reject from Under Investigation and No Response.
        When I log into NetReveal as "<users>"
   #Request Reject from Under Investigation
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Reject"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Reject Requested"
        And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
        And I assert that Key Action "Reject" is not present on Alert Details Page
        And I assert that Key Action "Investigation Required" is not present on Alert Details Page
   #Request Reject from No Response
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"
        And I select key action type: "Request Reject"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Reject Requested"
        And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
        And I assert that Key Action "Reject" is not present on Alert Details Page
        And I assert that Key Action "Investigation Required" is not present on Alert Details Page
   #Request Release from Under Investigation
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I wait for end of the processing
        And I select key action type: "Request Release"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%<Domain>%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Release Requested"
        And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
        And I assert that Key Action "Release" is not present on Alert Details Page
        And I assert that Key Action "Investigation Required" is not present on Alert Details Page
   #Request Release from No Response
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"
        And I select key action type: "Request Release"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Release Requested"
        And I assert that Key Action "Compliance Investigation Required" is not present on Alert Details Page
        And I assert that Key Action "Release" is not present on Alert Details Page
        And I assert that Key Action "Investigation Required" is not present on Alert Details Page
        Then I am logging out

        Examples:
            | alerts | users                                 | GroupName                             | Domain             | DataSource |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | SarieMX    |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | SWIFT      |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | SARIE      |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | MoneyGram  |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations Investigator Group | Payment Operations | QuickPay   |

  #Verify that user can perform Request Information action from Under Investigation status and No Response
    Scenario Outline: Verify if PayOpsAMLSSU can perform Request Information from Under Investigation and No Response.
        When I log into NetReveal as "<users>"
   #Request Information from Under Investigation
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
  #No Response from Information Requested
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"
   #Request Information from No Response
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
        Then I am logging out

        Examples:
            | alerts | users                                 | Domain             | GroupName                             | DataSource |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations | Payment Operations Investigator Group | SarieMX    |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations | Payment Operations Investigator Group | SWIFT      |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations | Payment Operations Investigator Group | SARIE      |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations | Payment Operations Investigator Group | MoneyGram  |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations | Payment Operations Investigator Group | QuickPay   |

  #Check if user can perform Request Escalation from Under Investigation status and No response
    Scenario Outline: Verify if PayOpsAMLSSU can perform Request Escalation from Under Investigation and No Response.
        When I log into NetReveal as "<users>"
   #Request Escalation from Under Investigation
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I wait for end of the processing
        And I select key action type: "Request Escalation"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Escalation Requested"
        And I assert that Key Action "Escalate to Compliance" is not present on Alert Details Page
        And I assert that Key Action "Investigation Required" is not present on Alert Details Page
   #Request Escalation from No Response
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I select key action type: "Assign"
        And I see following values in dropdown field
            | VALUE       | DROPDOWN FIELD NAME |
            | <GroupName> | GROUP_ID            |
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
        And I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "No Response"
        And I select key action type: "Request Escalation"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I assert that Alert status is "Escalation Requested"
        And I assert that Key Action "Escalate to Compliance" is not present on Alert Details Page
        And I assert that Key Action "Investigation Required" is not present on Alert Details Page
        Then I am logging out


        Examples:
            | alerts | users                                 | Domain             | GroupName                             | DataSource |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations | Payment Operations Investigator Group | SarieMX    |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations | Payment Operations Investigator Group | SWIFT      |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations | Payment Operations Investigator Group | SARIE      |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations | Payment Operations Investigator Group | MoneyGram  |
            | W%     | payment_operations_aml_ssu_query_user | Payment Operations | Payment Operations Investigator Group | QuickPay   |


   #NEGATIVE TESTS, THINGS THAT THE USER CAN'T DO

   #Verify if user can't use the Assign action in AML or SSU Alerts
    Scenario Outline: Verify if PayOpsAMLSSU can't perform Assign action in AML or SSU Alerts
        When I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
        Then I am logging out

        Examples:
            | alerts | users                                 | Domain | DataSource |
            | W%     | payment_operations_aml_ssu_query_user | AML    | SarieMX    |
            | W%     | payment_operations_aml_ssu_query_user | SSU    | SWIFT      |

       #Verify if user can't use the Request Escalation action with No Response Status in AML or SSU Alerts
    Scenario Outline: Verify if PayOpsAMLSSU can't perform Request Escalation action with No Response Status in AML or SSU Alerts
        When I log into NetReveal as "admin"
   #Request Information from Under Investigation
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
  #No Response from Information Requested
        Then I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
        And I am on Main Menu
        And I open menu item: "Administration->Operations->Lock Manager"
        And I click on checkbox with name: "Select All"
        And I click button with label: "Delete Lock"
        And I am logging out
        And I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value       |
            | Alert ID        | <alerts>    |
            | Active/Inactive | Active      |
            | Status          | No Response |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Escalation"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
        Then I am logging out

        Examples:
            | alerts | users                                 | Domain | DataSource | GroupName              |
            | W%     | payment_operations_aml_ssu_query_user | AML    | SarieMX    | AML Investigator Group |
            | W%     | payment_operations_aml_ssu_query_user | SSU    | SWIFT      | SSU Investigator Group |

          #Verify if user can't use the Request Information action with No Response Status in AML or SSU Alerts
    Scenario Outline: Verify if PayOpsAMLSSU can't perform Request Information action with No Response Status in AML or SSU Alerts
        When I log into NetReveal as "admin"
   #Request Information from Under Investigation
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
  #No Response from Information Requested
        Then I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
        And I am on Main Menu
        And I open menu item: "Administration->Operations->Lock Manager"
        And I click on checkbox with name: "Select All"
        And I click button with label: "Delete Lock"
        And I am logging out
        And I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value       |
            | Alert ID        | <alerts>    |
            | Active/Inactive | Active      |
            | Status          | No Response |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Information"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
        Then I am logging out

        Examples:
            | alerts | users                                 | Domain | DataSource | GroupName              |
            | W%     | payment_operations_aml_ssu_query_user | AML    | SarieMX    | AML Investigator Group |
            | W%     | payment_operations_aml_ssu_query_user | SSU    | SWIFT      | SSU Investigator Group |

             #Verify if user can't use the Request Reject action with No Response Status in AML or SSU Alerts
    Scenario Outline: Verify if PayOpsAMLSSU can't perform Request Reject action with No Response Status in AML or SSU Alerts
        When I log into NetReveal as "admin"
   #Request Information from Under Investigation
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
  #No Response from Information Requested
        Then I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
        And I am on Main Menu
        And I open menu item: "Administration->Operations->Lock Manager"
        And I click on checkbox with name: "Select All"
        And I click button with label: "Delete Lock"
        And I am logging out
        And I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value       |
            | Alert ID        | <alerts>    |
            | Active/Inactive | Active      |
            | Status          | No Response |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Reject"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
        Then I am logging out

        Examples:
            | alerts | users                                 | Domain | DataSource | GroupName              |
            | W%     | payment_operations_aml_ssu_query_user | AML    | SarieMX    | AML Investigator Group |
            | W%     | payment_operations_aml_ssu_query_user | SSU    | SWIFT      | SSU Investigator Group |

                 #Verify if user can't use the Request Release action with No Response Status in AML or SSU Alerts
    Scenario Outline: Verify if PayOpsAMLSSU can't perform Request Release action with No Response Status in AML or SSU Alerts
        When I log into NetReveal as "admin"
   #Request Information from Under Investigation
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value    |
            | Alert ID        | <alerts> |
            | Active/Inactive | Active   |
            | Status          | New      |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Assign"
        And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
        And I add and save comment on the Reason and Comment page
        And I assert that Alert status is "Under Investigation"
        Then I assert that Workflow completion success message is visible on Alert Details Page
        And I select key action type: "Request Information"
        And I add and save comment on the Reason and Comment page staying on the current Alert
        And I see following values in dropdown field
            | VALUE            | DROPDOWN FIELD NAME |
            | Query Team Group | GROUP_ID            |
        And I search and select for "%System%" user in "Query Team Group" group on the Search EIM User Page
        And I wait for end of the processing
        And I enter value: "test@mail.ai" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailToUser_ReqTxnInfo_1"
        And I enter value: "Testing email" to text field with Id: "SNB_WLM_ComposeAlertEmail__WLM_EmailMessageBody_ReqTxnInfo_1"
        And I click element by id: "Save"
        And I assert that Alert status is "Information Requested"
        And I assert that Key Action "Compliance Information Received" is not present on Alert Details Page
  #No Response from Information Requested
        Then I select key action type: "No Response"
        And I add and save comment on the Reason and Comment page
        And I search and select for "%System%" user in "<GroupName>" group on the Search EIM User Page
        And I am on Main Menu
        And I open menu item: "Administration->Operations->Lock Manager"
        And I click on checkbox with name: "Select All"
        And I click button with label: "Delete Lock"
        And I am logging out
        And I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value       |
            | Alert ID        | <alerts>    |
            | Active/Inactive | Active      |
            | Status          | No Response |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Release"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
        Then I am logging out

        Examples:
            | alerts | users                                 | Domain | DataSource | GroupName              |
            | W%     | payment_operations_aml_ssu_query_user | AML    | SarieMX    | AML Investigator Group |
            | W%     | payment_operations_aml_ssu_query_user | SSU    | SWIFT      | SSU Investigator Group |

          #Verify if user can't use the Request Escalation action with Under Investigation Status in AML or SSU Alerts
    Scenario Outline: Verify if PayOpsAMLSSU can't perform Request Escalation action with Under Investigation Status in AML or SSU Alerts
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Administration->Operations->Lock Manager"
        And I click on checkbox with name: "Select All"
        And I click button with label: "Delete Lock"
        And I am logging out
        And I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | <alerts>            |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Escalation"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
        Then I am logging out

        Examples:
            | alerts | users                                 | Domain | DataSource |
            | W%     | payment_operations_aml_ssu_query_user | AML    | SarieMX    |
            | W%     | payment_operations_aml_ssu_query_user | SSU    | SWIFT      |

          #Verify if user can't use the Request Information action with Under Investigation Status in AML or SSU Alerts
    Scenario Outline: Verify if PayOpsAMLSSU can't perform Request Information action with Under Investigation Status in AML or SSU Alerts
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Administration->Operations->Lock Manager"
        And I click on checkbox with name: "Select All"
        And I click button with label: "Delete Lock"
        And I am logging out
        And I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | <alerts>            |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Information"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
        Then I am logging out

        Examples:
            | alerts | users                                 | Domain | DataSource |
            | W%     | payment_operations_aml_ssu_query_user | AML    | SarieMX    |
            | W%     | payment_operations_aml_ssu_query_user | SSU    | SWIFT      |

             #Verify if user can't use the Request Reject action with Under Investigation Status in AML or SSU Alerts
    Scenario Outline: Verify if PayOpsAMLSSU can't perform Request Reject action with Under Investigation Status in AML or SSU Alerts
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Administration->Operations->Lock Manager"
        And I click on checkbox with name: "Select All"
        And I click button with label: "Delete Lock"
        And I am logging out
        And I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | <alerts>            |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Reject"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
        Then I am logging out

        Examples:
            | alerts | users                                 | Domain | DataSource |
            | W%     | payment_operations_aml_ssu_query_user | AML    | SarieMX    |
            | W%     | payment_operations_aml_ssu_query_user | SSU    | SWIFT      |

                 #Verify if user can't use the Request Release action with Under Investigation Status in AML or SSU Alerts
    Scenario Outline: Verify if PayOpsAMLSSU can't perform Request Release action with Under Investigation Status in AML or SSU Alerts
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Administration->Operations->Lock Manager"
        And I click on checkbox with name: "Select All"
        And I click button with label: "Delete Lock"
        And I am logging out
        And I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | <alerts>            |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select the first not locked Wlm Alert on the All Alerts Page
        And I wait for end of the processing
        And I select key action type: "Request Release"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
        Then I am logging out

        Examples:
            | alerts | users                                 | Domain | DataSource |
            | W%     | payment_operations_aml_ssu_query_user | AML    | SarieMX    |
            | W%     | payment_operations_aml_ssu_query_user | SSU    | SWIFT      |

    Scenario Outline: Verify if PayOpsAMLSSU can't perform Mass Assign action to AML/SSU Alerts
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Administration->Operations->Lock Manager"
        And I click on checkbox with name: "Select All"
        And I click button with label: "Delete Lock"
        And I am logging out
        And I log into NetReveal as "<users>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I am providing and submitting a search criteria in WLM view on All Alerts:
            | field           | value               |
            | Alert ID        | <alerts>            |
            | Active/Inactive | Active              |
            | Status          | Under Investigation |
        And I filter results by "Data source" column with "<DataSource>" value
        And I filter results by "Type/Sub-Type" column with "<Domain>" value
        And I select first checkbox on Alert Details Page
        And I click button with label: "Assign"
        And I assert that I can see any element with the following texts
            | SNB_Msg1 - You do not have permission to execute the action on this alert |
        Then I am logging out

        Examples:
            | alerts | users                                 | Domain | DataSource |
            | W%     | payment_operations_aml_ssu_query_user | AML    | SarieMX    |
            | W%     | payment_operations_aml_ssu_query_user | SSU    | SWIFT      |