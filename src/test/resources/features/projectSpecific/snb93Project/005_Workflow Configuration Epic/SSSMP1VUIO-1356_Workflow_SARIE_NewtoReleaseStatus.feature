
#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1356 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080 -Dapplication.environment=snb_dev93

@Background

@snb_apps_93
@SSSMP1VUIO-1356
@snb_apps_93_1.9.0
@snb_apps_93_005

  #SNB 1: Workflow for AML /SSU/Compliance SARIE (New > Under Investigation > Release Requested > Released)
  #SNB 2: Workflow for AML /SSU/Compliance SARIE (New > Under Investigation > Information Requested > Under Investigation > Release Requested > Released)
  #SNB 3: Workflow for AML /SSU/Compliance SARIE (New > Under Investigation > Information Requested > No Response > Release Requested > Released)
  #SNB 4: Workflow for Payment Operations (New > Under Investigation > Release Requested > Released)
  #SNB 5: Workflow for Payment Operations (New > Under Investigation > Information Requested > Under Investigation > Release Requested > Released)
  #SNB 6: Workflow for Payment Operations (New > Under Investigation > Information Requested > No Response > Release Requested > Released)
  #SNB 7: Workflow for Payment Operations (New > Under Investigation > Escalation Requested > Compliance Confirmation > Release Requested > Released)
  #SNB 8: Workflow for Payment Operations (New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested > Compliance Confirmation (via Compliance Information Received) > Release Requested > Released)
  #SNB 9: Workflow for Payment Operations (New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested > Compliance Confirmation (via Compliance No Response) > Release Requested > Released)

Feature: SSSMP1VUIO-1356-Testing - Workflow - SARIE_MT New to Released status

  Background:
    Given I open NetReveal Environment
    # there are already alerts in the correct domain

  #SCENARIO 1
  Scenario Outline:  SNB 1: Workflow for AML /SSU/Compliance SARIE MT (New > Under Investigation > Release Requested > Released)
    When I log into NetReveal as "<users>"
    And I wait here for: "10" seconds
    #And I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-1356-MTMessageForAMLDomain.xml"
    #And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    #And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I am on Main Menu
    And I wait here for: "10" seconds
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Alert ID                 | %W%           |
      | Active/Inactive          | Active        |
      | Status                   | New           |
     # | Unique Message Reference | #1#1#1#1#1356 |

    And I filter results by "Type/Sub-Type" column with "AML" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "10" seconds
        #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # ASSIGN Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
      #Execute REQUEST RELEASE ACTION (Under Investigation > Request Release)
    When I hove over Key Actions button
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "<username>" user in "AML Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Release Requested"
      # REQUEST RELEASE Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Release" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Release Requested" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
      #Execute RELEASE ACTION (Release Requested > Release)
    When I hove over Key Actions button
    And I select key action type: "Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Released"
      # REQUEST RELEASE Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Release" is present on Alert Audit Log page
    And I assert that following from status: "Release Requested" is present on Alert Audit Log page
    And I assert that following to status: "Released" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page

    Examples:
      | users | username | comment              | name        |
      | admin | %System% | Test SSSMP1VUIO-1356 | System User |

    #SCENARIO 2:
  Scenario Outline:  SNB 2: Workflow for AML /SSU/Compliance SARIE (New > Under Investigation > Information Requested > Under Investigation > Release Requested > Released)
    When I log into NetReveal as "<users>"
    And I wait here for: "10" seconds
    #And I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-1356_MTMessageForAMLDomain.xml"
    #And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    #And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Alert ID                 | %W%           |
      | Active/Inactive          | Active        |
      | Status                   | New           |
      #| Unique Message Reference | #1#1#1#1#1356 |

    And I filter results by "Type/Sub-Type" column with "AML" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "10" seconds
        #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
      #Execute REQUEST INFORMATION ACTION (Under Investigation > Information Requested)
    When I hove over Key Actions button
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
      #Execute INFORMATION RECEIVED (Information Requested > Under Investigation)
    When I hove over Key Actions button
    And I select key action type: "Information Received"
    And I search and select for "<username>" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Information Received" is present on Alert Audit Log page
    Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
    Then I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
    #Execute REQUEST RELEASE ACTION (Under Investigation > Request Release)
    When I hove over Key Actions button
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "AML Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Release Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Release" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Release Requested" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
      #Execute RELEASE ACTION (Release Requested > Release)
    When I hove over Key Actions button
    And I select key action type: "Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Released"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Release" is present on Alert Audit Log page
    And I assert that following from status: "Release Requested" is present on Alert Audit Log page
    And I assert that following to status: "Released" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page

    Examples:
      | users | username | comment              | name        |
      | admin | %System% | Test SSSMP1VUIO-1356 | System User |

    #SCENARIO 3:
  Scenario Outline:  SNB 3: Workflow for AML /SSU/Compliance SARIE (New > Under Investigation > Information Requested > No Response > Release Requested > Released)
    When I log into NetReveal as "<users>"
    And I wait here for: "10" seconds
     #And I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-1356_MTMessageForAMLDomain.xml"
     #And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
     #And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Alert ID                 | %W%           |
      | Active/Inactive          | Active        |
      | Status                   | New           |
      #| Unique Message Reference | #1#1#1#1#1356 |

    And I filter results by "Type/Sub-Type" column with "AML" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
        #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | AML Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
      #Execute REQUEST INFORMATION ACTION (Under Investigation > Information Requested)
    When I hove over Key Actions button
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
      #Execute No Response (Information Requested > No Response)
    When I hove over Key Actions button
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "<username>" user in "AML Investigator Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
      #Audit Log
    And I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "No Response" is present on Alert Audit Log page
    Then I assert that following from status: "Information Requested" is present on Alert Audit Log page
    Then I assert that following to status: "No Response" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
    #Execute REQUEST RELEASE ACTION (No Response > Request Release)
    When I hove over Key Actions button
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "AML Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Release Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Release" is present on Alert Audit Log page
    And I assert that following from status: "No Response" is present on Alert Audit Log page
    And I assert that following to status: "Release Requested" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page
      #Execute RELEASE ACTION (Release Requested > Release)
    When I hove over Key Actions button
    And I select key action type: "Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Released"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Release" is present on Alert Audit Log page
    And I assert that following from status: "Release Requested" is present on Alert Audit Log page
    And I assert that following to status: "Released" is present on Alert Audit Log page
    And I assert that following domain: "AML" is present on Alert Audit Log page

    Examples:
      | users | username | comment              | name        |
      | admin | %System% | Test SSSMP1VUIO-1356 | System User |

    #SCENARIO 4:
  Scenario Outline: SNB 4: Workflow for Payment Operations (New > Under Investigation > Release Requested > Released)
    When I log into NetReveal as "<users>"
    And I wait here for: "10" seconds
     #And I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-1356_MTMessageForPaymentOperationDomain.xml"
     #And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
     #And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Alert ID                 | %W%           |
      | Active/Inactive          | Active        |
      | Status                   | New           |
      #| Unique Message Reference | #1#1#1#1#1356 |

    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "10" seconds
      #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # ASSIGN Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
   #Execute REQUEST RELEASE ACTION (Under Investigation > Request Release)
    When I hove over Key Actions button
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Release Requested"
      # REQUEST RELEASE Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Release" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Release Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
     #Execute RELEASE ACTION (Release Requested > Release)
    When I hove over Key Actions button
    And I select key action type: "Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Released"
      # REQUEST RELEASE Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    And I assert that following action: "Release" is present on Alert Audit Log page
    And I assert that following from status: "Release Requested" is present on Alert Audit Log page
    And I assert that following to status: "Released" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page

    Examples:
      | users | username | comment              | name        |
      | admin | %System% | Test SSSMP1VUIO-1356 | System User |

    #SCENARIO 5:
  Scenario Outline:  SNB 5: Workflow for Payment Operations (New > Under Investigation > Information Requested > Under Investigation > Release Requested > Released)
    When I log into NetReveal as "<users>"
    And I wait here for: "10" seconds
    #And I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-1356_MTMessageForPaymentOperationDomain.xml"
    #And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    #And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Alert ID                 | %W%           |
      | Active/Inactive          | Active        |
      | Status                   | New           |
      #| Unique Message Reference | #1#1#1#1#1356 |

    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "10" seconds
        #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
      #Execute REQUEST INFORMATION ACTION (Under Investigation > Information Requested)
    When I hove over Key Actions button
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
      #Execute INFORMATION RECEIVED (Information Requested > Under Investigation)
    When I hove over Key Actions button
    And I select key action type: "Information Received"
    And I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Information Received" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute REQUEST RELEASE ACTION (Under Investigation > Request Release)
    When I hove over Key Actions button
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Release Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Release" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Release Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
      #Execute RELEASE ACTION (Release Requested > Release)
    When I hove over Key Actions button
    And I select key action type: "Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Released"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Release" is present on Alert Audit Log page
    And I assert that following from status: "Release Requested" is present on Alert Audit Log page
    And I assert that following to status: "Released" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page

    Examples:
      | users | username | comment              | name        |
      | admin | %System% | Test SSSMP1VUIO-1356 | System User |

    #SCENARIO 6:
  Scenario Outline:  SNB 6: Workflow for Payment Operations (New > Under Investigation > Information Requested > No Response > Release Requested > Released)
    When I log into NetReveal as "<users>"
    And I wait here for: "10" seconds
    #And I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-1356_MTMessageForPaymentOperationDomain.xml"
    #And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    #And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Alert ID                 | %W%           |
      | Active/Inactive          | Active        |
      | Status                   | New           |
      #| Unique Message Reference | #1#1#1#1#1356 |

    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "10" seconds

        #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
      #Execute REQUEST INFORMATION ACTION (Under Investigation > Information Requested)
    When I hove over Key Actions button
    And I select key action type: "Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
      #Execute No Response (Information Requested > No Response)
    When I hove over Key Actions button
    And I select key action type: "No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "No Response"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "No Response" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "No Response" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute REQUEST RELEASE ACTION (No Response > Request Release)
    When I hove over Key Actions button
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Release Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Release" is present on Alert Audit Log page
    And I assert that following from status: "No Response" is present on Alert Audit Log page
    And I assert that following to status: "Release Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
      #Execute RELEASE ACTION (Release Requested > Release)
    When I hove over Key Actions button
    And I select key action type: "Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Released"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Release" is present on Alert Audit Log page
    And I assert that following from status: "Release Requested" is present on Alert Audit Log page
    And I assert that following to status: "Released" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page

    Examples:
      | users | username | comment              | name        |
      | admin | %System% | Test SSSMP1VUIO-1356 | System User |

    #SCENARIO 7:
  Scenario Outline:  SNB 7: Workflow for Payment Operations (New > Under Investigation > Escalation Requested > Compliance Confirmation > Release Requested > Released)
    When I log into NetReveal as "<users>"
    And I wait here for: "10" seconds
    #And I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-1356_MTMessageForPaymentOperationDomain.xml"
    #And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    #And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Alert ID                 | %W%           |
      | Active/Inactive          | Active        |
      | Status                   | New           |
      #| Unique Message Reference | #1#1#1#1#1356 |

    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
        #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
      #Execute REQUEST ESCALATION ACTION (Under Investigation > Escalation Requested)
    When I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Escalation Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Escalation" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
      #Execute ESCALATE TO COMPLIANCE ACTION (Escalation Requested > Compliance Confirmation)
    When I hove over Key Actions button
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Escalate to Compliance" is present on Alert Audit Log page
    And I assert that following from status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
    #Execute COMPLIANCE REQUEST RELEASE ACTION (Compliance Confirmation > Request Release)
    When I hove over Key Actions button
    And I select key action type: "Compliance Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Release Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Request Release" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Release Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
      #Execute RELEASE ACTION (Release Requested > Release)
    When I hove over Key Actions button
    And I select key action type: "Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Released"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Release" is present on Alert Audit Log page
    And I assert that following from status: "Release Requested" is present on Alert Audit Log page
    And I assert that following to status: "Released" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page

    Examples:
      | users | username | comment              | name        |
      | admin | %System% | Test SSSMP1VUIO-1356 | System User |

    #SCENARIO 8:
  Scenario Outline:  SNB 8: Workflow for Payment Operations (New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested > Compliance Confirmation (via Compliance Information Received) > Release Requested > Released)
    When I log into NetReveal as "<users>"
    And I wait here for: "10" seconds
    #And I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-1332_MTMessageForPaymentOperationDomain.xml"
    #And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    #And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Alert ID                 | %W%           |
      | Active/Inactive          | Active        |
      | Status                   | New           |
      #| Unique Message Reference | #1#1#1#1#1356 |

    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "10" seconds
        #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    And I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    And I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    Then I assert that following from status: "New" is present on Alert Audit Log page
    Then I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
      #Execute REQUEST ESCALATION ACTION (Under Investigation > Escalation Requested)
    When I hove over Key Actions button
    Then I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Escalation Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Escalation" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
      #Execute ESCALATE TO COMPLIANCE ACTION (Escalation Requested > Compliance Confirmation)
    When I hove over Key Actions button
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Escalate to Compliance" is present on Alert Audit Log page
    And I assert that following from status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
       #Execute COMPLIANCE REQUEST INFORMATION ACTION (Compliance Confirmation > Compliance Request Information)
    When I hove over Key Actions button
    And I select key action type: "Compliance Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    And I assert that following action: "Compliance Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute COMPLIANCE INFORMATION RECEIVED (Compliance Request Information > Compliance Confirmation (via Compliance Information Received))
    When I hove over Key Actions button
    And I select key action type: "Compliance Information Received"
    And I add and save comment on the Reason and Comment page
    And I search and select for "<username>" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Information Received" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute COMPLIANCE REQUEST RELEASE ACTION (Compliance Confirmation > Request Release)
    When I hove over Key Actions button
    And I select key action type: "Compliance Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Release Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Request Release" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Release Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
      #Execute RELEASE ACTION (Release Requested > Release)
    When I hove over Key Actions button
    And I select key action type: "Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Released"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Release" is present on Alert Audit Log page
    And I assert that following from status: "Release Requested" is present on Alert Audit Log page
    And I assert that following to status: "Released" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page

    Examples:
      | users | username | comment              | name        |
      | admin | %System% | Test SSSMP1VUIO-1356 | System User |

    #SCENARIO 9:
  Scenario Outline:  SNB 9: Workflow for Payment Operations (New > Under Investigation > Escalation Requested > Compliance Confirmation > Information Requested > Compliance Confirmation (via Compliance No Response) > Release Requested > Released)
    When I log into NetReveal as "<users>"
    And I wait here for: "10" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value         |
      | Date From                | 01/05/2009    |
      | Alert ID                 | %W%           |
      | Active/Inactive          | Active        |
      | Status                   | New           |
      #| Unique Message Reference | #1#1#1#1#1356 |

    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
        #Execute ASSIGN ACTION (New > Under Investigation)
    And I select key action type: "Assign"
    Then I see following values in dropdown field
      | VALUE                         | DROPDOWN FIELD NAME |
      | Payment Operations Investigator Group | GROUP_ID            |
    When I search and select for "<username>" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Assign" is present on Alert Audit Log page
    And I assert that following from status: "New" is present on Alert Audit Log page
    And I assert that following to status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
      #Execute REQUEST ESCALATION ACTION (Under Investigation > Escalation Requested)
    When I hove over Key Actions button
    And I select key action type: "Request Escalation"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Escalation Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Request Escalation" is present on Alert Audit Log page
    And I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    And I assert that following to status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
      #Execute ESCALATE TO COMPLIANCE ACTION (Escalation Requested > Compliance Confirmation)
    When I hove over Key Actions button
    And I select key action type: "Escalate to Compliance"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Escalate to Compliance" is present on Alert Audit Log page
    And I assert that following from status: "Escalation Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "Payment Operations" is present on Alert Audit Log page
       #Execute COMPLIANCE REQUEST INFORMATION ACTION (Compliance Confirmation > Compliance Request Information)
    When I hove over Key Actions button
    Then I select key action type: "Compliance Request Information"
    And I select value: "No" from dropdown list with name: "SEND_EMAIL_FLAG"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Query Team Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Information Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Request Information" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Information Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute COMPLIANCE NO RESPONSE (Compliance Request Information > Compliance Confirmation (via Compliance No Response))
    When I hove over Key Actions button
    And I select key action type: "Compliance No Response"
    And I add and save comment on the Reason and Comment page
    And I search and select for "<username>" user in "Compliance Investigator Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Compliance Confirmation"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance No Response" is present on Alert Audit Log page
    And I assert that following from status: "Information Requested" is present on Alert Audit Log page
    And I assert that following to status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
    #Execute COMPLIANCE REQUEST RELEASE ACTION (Compliance Confirmation > Request Release)
    When I hove over Key Actions button
    And I select key action type: "Compliance Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "<username>" user in "Compliance Supervisor Group" group on the Search EIM User Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Release Requested"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Compliance Request Release" is present on Alert Audit Log page
    And I assert that following from status: "Compliance Confirmation" is present on Alert Audit Log page
    And I assert that following to status: "Release Requested" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page
      #Execute RELEASE ACTION (Release Requested > Release)
    When I hove over Key Actions button
    And I select key action type: "Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I click button with label: "Confirm"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Released"
      # Audit Log
    When I click element by id: "SNB_WLM_AlertAuditLog_EimInt_v46tab"
    Then I assert that following action: "Release" is present on Alert Audit Log page
    And I assert that following from status: "Release Requested" is present on Alert Audit Log page
    And I assert that following to status: "Released" is present on Alert Audit Log page
    And I assert that following domain: "Compliance" is present on Alert Audit Log page

    Examples:
      | users | username | comment              | name        |
      | admin | %System% | Test SSSMP1VUIO-1356 | System User |