#mvn clean verify -Dcucumber.filter.tags="@PRO_346_Two_Assign_Buttons_Displaying_in_KYB_Alert_Details" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsKyb
@PRO_346_Two_Assign_Buttons_Displaying_in_KYB_Alert_Details
@BHFS-4654
@screenshot

Feature: Project Specific - 346 - Two Assign buttons are displaying in KYB Alert Details screen -> Key Actions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Two Assign buttons are displaying in KYB Alert Details screen -> Key Actions
    When I log into NetReveal as "<user>"
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I make sure that select view is set to "<view>" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see text: "Assign" in section: "WLM_KeyActions_SanctionsAndPEP"

    Examples:
      | user  | view    |
      | admin | Generic |