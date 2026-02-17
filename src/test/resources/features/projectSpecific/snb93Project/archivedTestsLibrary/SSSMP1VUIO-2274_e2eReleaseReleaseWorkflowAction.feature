#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2274 -Dheadless=false

#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_dev93 -Dcucumber.filter.tags=@SSSMP1VUIO-2274 -Dheadless=false


@snb_apps_93
@snb_apps_93_2.1.0
@SSSMP1VUIO-2274

# Disabling as this test will be covered by SSSMP1VUIO-e2eReleaseRelease
# @snb_apps_93_005


Feature: SSSMP1VUIO-2274 Second Response From New to Rejected on two alerts from the same transaction

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test to check if RT messages sent from SOAP are properly processed to generate alerts
    When I clear the message queue "<SecondResponseQueue>"
    And I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XMLSOAPFile> |
    Examples:
      | XMLSOAPFile                                     | SecondResponseQueue |
      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml  | QPMG.OUT.2        |

  Scenario Outline: 1 - Release First Alert
    When I clear the message queue "<SecondResponseQueue>"
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Date From       | 01/05/2009 |
      | Message ID      | remembered |

    And I filter results by "Type/Sub-Type" column with "Compliance" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I clear the message queue "<SecondResponseQueue>"
    When I select key action type: "Assign"
    And I search and select for "%System User%" user in "Compliance Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    When I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Compliance Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Compliance Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    And I hove over Key Actions button
    And I select key action type: "Release"
    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    And I confirm there is no second response on queue "<SecondResponseQueue>"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactions"
    And I search for the remembered transaction ID number <TransactionNumber> in the Message Id field
    And I should see "Open" in the "Response" column
    Examples:
      | TransactionNumber | SecondResponseQueue |
      | 1                 | QPMG.OUT.2          |

  Scenario Outline: 2 - Release Second Alert
    When I clear the message queue "<SecondResponseQueue>"
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
    #  | Alert ID        | W%         |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Date From       | 01/05/2009 |
      | Message ID      | remembered |
    And I filter results by "Type/Sub-Type" column with "AML" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I clear the message queue "<SecondResponseQueue>"
    And I select key action type: "Assign"
    And I search and select for "%System User%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Workflow completion success message is visible on Alert Details Page
    When I select key action type: "Request Release"
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    And I hove over Key Actions button
    And I select key action type: "Release"
    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    And I click button with label: "Confirm"
    And I assert that Alert status is "Released"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedActiveTransactions"
    And I search for the remembered transaction ID number <TransactionNumber> in the Message Id field
    And I wait for end of the processing
    And I assert that I can see any element with the following texts
      | No records found |

    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID number <TransactionNumber> in the Message Id field
  #  And I should see "Failed" in the "Response" column
    And I wait for end of the processing
    And I save the WLM TF response on queue "<SecondResponseQueue>"
    And I save the response to file "<OutputPath>"
    And I read the checks from the response file and confirm DISAPPROVED for second <value> tags "<OutputPath>"
    Examples:
      | TransactionNumber | SecondResponseQueue | OutputPath                                     |
      | 1                 | QPMG.OUT.2          | testFiles/MxMessages/QUICKPAYINMessage.xml.out |
