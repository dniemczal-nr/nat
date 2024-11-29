#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-82 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080

# Yaro and Radek turning off as config not yet implemented - wrong sequence ordering
#@snb_apps_93
@snb_apps_93_1.1.0
@SSSMP1VUIO-82

Feature: SSSMP1VUIO-82 New action: From Under Investigation to Request Reject

  Background:
    Given I open NetReveal Environment

  Scenario Outline: New Request Reject Action from Under Investigation to Rejected Requested status
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I am searching for alert with ID "W%" on all alerts page
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
  #Execute Assign action
    And I select key action type: "Assign"
    And I select value: "Payment Operations Investigator Group" from dropdown list with name: "GROUP_ID"
    And I search and select for "%System%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
  #Execute Request Reject action
    And I select key action type: "Request Reject"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I select value: "Payment Operations Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I search and select for "%System%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I see following values in dropdown field
      | VALUE                                  | DROPDOWN FIELD NAME |
      | No Response                            | REASON_CODE         |
      | Incomplete beneficiary information     | REASON_CODE         |
      | Incorrect beneficiary information      | REASON_CODE         |
      | Incorrect remitter information         | REASON_CODE         |
      | Incomplete remitter information        | REASON_CODE         |
      | Due to internal policy                 | REASON_CODE         |
      | Incomplete inquiry answers received    | REASON_CODE         |
      | As per remitter request                | REASON_CODE         |
      | As per beneficiary request             | REASON_CODE         |
      | Incomplete documents received          | REASON_CODE         |
      | Incorrect documents received           | REASON_CODE         |
      | As per RM request                      | REASON_CODE         |
      | Regulatory Requirements Non Compliance | REASON_CODE         |
      | Others                                 | REASON_CODE         |
    And I select value: "Others" from dropdown list with name: "REASON_CODE"
    And I assert that Alert status is "Reject Requested"
    #Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Request Reject" is present on Alert Audit Log page
    Then I assert that following comment: "Autotest Comment" is present on Alert Audit Log page
    Then I assert that following from status: "Under Investigation" is present on Alert Audit Log page
    Then I assert that following to status: "Reject Requested" is present on Alert Audit Log page
    Then I assert that following reason: "Others" is present on Alert Audit Log page
    Then I assert that following domain: "Payment Operations" is present on Alert Audit Log page

    Examples:
      | users |
      | admin |