@JMS
@common
@P2
Feature: [JMS] Message response queues

  Background:
    Given I open environment

  @DNBPLATMIG-3396
  Scenario: [AC S7] Send a copy of the response message to KVH and FELIX for requests from Fenergo
    When I am on login page
    And I log into application by login: "admin" and password: "password"
    And I clear MQ queue: "RESPONSEQUEUEKVH"
    And I clear MQ queue: "RESPONSEQUEUEKYC"
    And I select menu option: "Services Manager->Send Test Message" to call screen
    And I see page with title: "Send Real-Time Message"
    And I read all messages from file: "FELIX_msg_PBNO.xml"
    And I enter value: "[MESSAGE_CONTENT]" to text field: "MESSAGE_TEXT"
    And I click button with label: "Send"
    And I wait here for: "5" seconds
    Then I check MQ queue: "RESPONSEQUEUEKVH" and check if messages amount equal: "1"
    And I check MQ queue: "RESPONSEQUEUEKYC" and check if messages amount equal: "1"
    When I go to Customer with id: "2102115100_LF_04"
    And I click on tab with label: "Alerts"
    And I enter value: "WLM - Employee" to filter field: "Type/Sub-Type"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Close"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    When I go to Customer with id: "2102115100_LF_04"
    And I click on tab with label: "CDD Risk"
    And I clear MQ queue: "RESPONSEFELIXSECOND"
    And I clear MQ queue: "RESPONSEQUEUEKVH"
    And I clear MQ queue: "RESPONSEQUEUEKYC"
    And I click button with label: "Rescore"
    And I enter value: "Test1" to text field: "COMMENTS" in popup section
    And I click button with label: "Submit" in popup section
    And I wait and refresh after rescore
    Then I check MQ queue: "RESPONSEFELIXSECOND" and check if messages amount equal: "1"
    And I check MQ queue: "RESPONSEQUEUEKVH" and check if messages amount equal: "1"
    And I check MQ queue: "RESPONSEQUEUEKYC" and check if messages amount equal: "1"
    When I go to Customer with id: "2102115100_LF_04"
    And I click on tab with label: "Alerts"
    When I enter value: "CDD - Employee" to filter field: "Type/Sub-Type"
    And I enter value: " " to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Recommend To Reject"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click Key Action button with label: "Close Reject"
    And I enter value: "Test" to text field: "COMMENT"
    And I clear MQ queue: "RESPONSEFELIXSECOND"
    And I clear MQ queue: "RESPONSEQUEUEKVH"
    And I clear MQ queue: "RESPONSEQUEUEKYC"
    And I click button with label: "Save"
    Then I check MQ queue: "RESPONSEFELIXSECOND" and check if messages amount equal: "1"
    And I check MQ queue: "RESPONSEQUEUEKVH" and check if messages amount equal: "1"
    And I check MQ queue: "RESPONSEQUEUEKYC" and check if messages amount equal: "1"
    And I select menu option: "Services Manager->Send Test Message" to call screen
    And I see page with title: "Send Real-Time Message"
    And I read all messages from file: "DNBPLATMIG-3473_KYC.txt"
    And I enter value: "[MESSAGE_CONTENT]" to text field: "MESSAGE_TEXT"
    And I click button with label: "Send"
    And I wait here for: "5" seconds
    Then I check MQ queue: "RESPONSEQUEUEKVH" and check if messages amount equal: "1"
    And I check MQ queue: "RESPONSEQUEUEKYC" and check if messages amount equal: "1"
    And I check MQ queue: "RESPONSEFELIXSECOND" and check if messages amount equal: "1"
    When I go to Customer with id: "111111"
    And I click on tab with label: "Alerts"
    And I enter value: "WLM - Sanctions & PEP" to filter field: "Type/Sub-Type"
    And I enter value: "New" to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Close"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    When I go to Customer with id: "111111"
    And I click on tab with label: "CDD Risk"
    And I clear MQ queue: "RESPONSEFELIXSECOND"
    And I clear MQ queue: "RESPONSEQUEUEKVH"
    And I clear MQ queue: "RESPONSEQUEUEKYC"
    And I click button with label: "Rescore"
    And I enter value: "Test1" to text field: "COMMENTS" in popup section
    And I click button with label: "Submit" in popup section
    And I wait and refresh after rescore
    Then I check MQ queue: "RESPONSEQUEUEKVH" and check if messages amount equal: "1"
    And I check MQ queue: "RESPONSEQUEUEKYC" and check if messages amount equal: "1"
    And I check MQ queue: "RESPONSEFELIXSECOND" and check if messages amount equal: "1"
    When I go to Customer with id: "111111"
    And I click on tab with label: "Alerts"
    When I enter value: "CDD - Customer Acceptance" to filter field: "Type/Sub-Type"
    And I enter value: " " to filter field: "Status"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Recommend To Reject"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click Key Action button with label: "Close Reject"
    And I enter value: "Test" to text field: "COMMENT"
    And I clear MQ queue: "RESPONSEFELIXSECOND"
    And I clear MQ queue: "RESPONSEQUEUEKVH"
    And I clear MQ queue: "RESPONSEQUEUEKYC"
    And I click button with label: "Save"
    Then I check MQ queue: "RESPONSEFELIXSECOND" and check if messages amount equal: "1"
    And I check MQ queue: "RESPONSEQUEUEKVH" and check if messages amount equal: "1"
    And I check MQ queue: "RESPONSEQUEUEKYC" and check if messages amount equal: "1"
    Then I logout from application