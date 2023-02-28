#mvn clean verify -Dcucumber.filter.tags="@PRO_266_Alerts_Send_Via_Email_Form_Not_Receiving_Response" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_266_Alerts_Send_Via_Email_Form_Not_Receiving_Response
@BHFSGEP-4506
@screenshot

Feature: Project Specific - 266 - Alerts > Send via Email Form not receiving response (ID&V email subject not auto populated)

  Background:
    Given I open NetReveal Environment

  Scenario Outline:  Alerts > Send via Email Form not receiving response (ID&V email subject not auto populated)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I hove over element with title: "Documentary evidence associated with a case: files, notes, emails, and so on."
    And I click element with label: "Email"
    And I click on link with text: "Email"
    And I click element by id: "popup_null__BHFS_EIM_Send_email_EIM__BHFS_EIM_AlertComposeMail_PopUp"
    Then I see following values in field
      | Alert CDDIDV117440 : CDD - IDV | SUBJECT |

    Examples:
      | user  | id           |
      | admin | CDDIDV117440 |