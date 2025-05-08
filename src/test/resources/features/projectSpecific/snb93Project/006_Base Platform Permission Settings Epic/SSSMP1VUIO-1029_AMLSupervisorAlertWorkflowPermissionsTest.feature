#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-924 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-1029
@snb_apps_93_1.3.0

Feature: SSSMP1VUIO-1029-Test AML Supervisor Alert Workflow Permissions

  Background:
    Given I open NetReveal Environment

  Scenario: Test Data Prerequisite
    When I log into NetReveal as "admin"
    #Assign Action
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Active/Inactive | Active              |
    And I filter results by "Type/Sub-Type" column with "AML" value
    And I filter results by "Status" column with "New" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select key action type: "Assign"
    And I select value: "AML Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    #Reqest Release Action
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Active/Inactive | Active              |
    And I filter results by "Type/Sub-Type" column with "AML" value
    And I filter results by "Status" column with "New" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select key action type: "Assign"
    And I select value: "AML Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I wait here for: "5" seconds
    And I select key action type: "Request Release"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Release Requested"
    #Request Reject Action
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Active/Inactive | Active              |
    And I filter results by "Type/Sub-Type" column with "AML" value
    And I filter results by "Status" column with "New" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I select key action type: "Assign"
    And I select value: "AML Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "AML Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    And I wait here for: "5" seconds
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "AML Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "AML Supervisor Group" group on the Search EIM User Page
    And I assert that Alert status is "Reject Requested"


  Scenario Outline: Test Key Action for AML Supervisor in status Under Investigation + Release/Reject Requested
    When I log into NetReveal as "<users>"
    #Check if Request Information, Request Reject, Request Release actions are not available in Under Investigation
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value               |
      | Date From       | 01/05/2009          |
      | Active/Inactive | Active              |

    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I filter results by "Status" column with "Under Investigation" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I assert that Key Action "Request Information" is not present on Alert Details Page
    And I assert that Key Action "Request Reject" is not present on Alert Details Page
    And I assert that Key Action "Request Release" is not present on Alert Details Page
    #Check if Reject is available in Reject Requested
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                  |
      | Date From       | 01/05/2009             |
      | Active/Inactive | Active                 |

    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I filter results by "Status" column with "Reject Requested" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I assert that Key Action "Reject" is present on Alert Details Page
    #Check if Release is available in Release Requested
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                   |
      | Date From       | 01/05/2009              |
      | Active/Inactive | Active                  |

    And I filter results by "Type/Sub-Type" column with "<TypeSubType>" value
    And I filter results by "Status" column with "Release Requested" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
    And I assert that Key Action "Release" is present on Alert Details Page


    Examples:
      | users          | TypeSubType |
      | aml_supervisor | AML         |

  Scenario Outline: - Positive test Release for AML Supervisor from Release Requested status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value      |
      | Date From       | 01/05/2009 |
      | Alert ID        | <Alerts>   |
      | Active/Inactive | Active     |
      | Status          | New        |
      | Data Source     | SarieMX    |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Data source" column with "SarieMX" value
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
    And I logout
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

    Examples:
      | users          | Action          | Status            | FinalAction | Alerts | Domain  | Reason | FinalStatus |
      | aml_supervisor | Request Release | Release Requested | Release     | W%     | AML     | Others | Released    |
