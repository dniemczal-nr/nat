#mvn clean verify -Dcucumber.filter.tags="@383_KYB_CDD_Outbound_Calls_Timestamp_Format"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@383_KYB_CDD_Outbound_Calls_Timestamp_Format
@BHFS-5585
@screenshot

Feature: Project Specific - 383 - KYB & CDD Outbound Calls Timestamp Format

  Background:
    Given I open NetReveal Environment

  Scenario Outline: KYB & CDD Outbound Calls Timestamp Format
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
#    And I select value: "Business Entity Review Complete" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I click element by text: "Close - Accept"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60_spanicon"
    Then I see alert on DB and check first assign timestamp for remembered customer
    And I see alert on DB and check create timestamp for remembered customer
    And I see alert on DB and check close timestamp for remembered customer

    Examples:
      | user    |
      | admin   |