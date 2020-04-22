#mvn clean verify -Dtags="@AXAGC-1064" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-1064" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenGoal
@TestCaseId:TESTAUTOAI-426
@AXAGC-1064

Feature: As a AMLO/Delegate (L3) I want to perform actions for CDD/ODD alerts

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_cdd_investigator"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "CDD__iCDDAlertDetailsSM_v48"
    And I assert that status of the alert is "New" on CDD Alert Details page
    When I click on "Assign to me" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    When I click on "Send for Review" action button on CDD Alert Details page
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I log out

  Scenario Outline: As a AMLO/Delegate(L3) I want to approve and reassign CDD - Customer Acceptance alerts
    When I log into NetReveal as "test_cdd_amlo"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "EIM_iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value             |
      | Date From       | 01/01/2000        |
      | Type/Sub-Type   | <Type/Sub-Type>   |
      | Active/Inactive | Active            |
      | Status          | Ready for review  |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "CDD__iCDDAlertDetailsSM_v48"
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    When I click on "Approve to L2" action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_Assign"
    When I search for "test_cdd_supervisor" on Alert Assign page
    And I click on matching user credentials from first row on Alert Assign page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "automated test" and submit on Action Comment section
    Then I assert that workflow action is completed successfully on CDD Alert Details page
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    When I click on Audit button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that elements are displayed on list table on Alert Audit Log page:
      | field        | value            |
      | Comment      | automated test   |
      | Performed By | Cdd Amlo_AT      |
      | Action       | Approve to L2    |
      | From Status  | Ready for review |
      | To Status    | Ready for review |
      | Reason       | Approved to L2   |
    When I click Alert Details button on Alert Audit Log page
    And I go to tab with label "Alert Management" on CDD Alert Details page
    Then I assert that alert is assigned to "Cdd Supervisor_AT" on Alert Management tab on CDD Alert Details page
    And I log out

    Examples:
      | Type/Sub-Type             |
      | CDD - Customer Acceptance |
#    TODO: uncomment below line when ticket AXAGC-1064 is finished by developers
#      | CDD - ODD                 |

  Scenario Outline: As a AMLO/Delegate(L3) I want to perform Re-work required action on Customer Acceptance alerts
    When I log into NetReveal as "test_cdd_amlo"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "EIM_iAlertsSearch"
    When I provide and submit a search criteria on All Alerts page:
      | field           | value            |
      | Date From       | 01/01/2000       |
      | Type/Sub-Type   | <Type/Sub-Type>  |
      | Active/Inactive | Active           |
      | Status          | Ready for review |
    And I click on first not locked alert id link on All Alerts page
    Then I assert that the screen ID of the page contains: "CDD__iCDDAlertDetailsSM_v48"
    And I assert that status of the alert is "Ready for review" on CDD Alert Details page
    When I click on "Re-work required" action button on CDD Alert Details page
    Then I assert that the screen ID of the page contains: "EIM_SelectReasonAndComment_Edit"
    When I enter a comment "automated test" and submit on Action Comment section
    Then I assert that the screen ID of the page contains: "CDD__iCDDAlertDetailsSM_v48"
    And I assert that status of the alert is "Under Investigation" on CDD Alert Details page
    When I click Audit button on WLM Alert Details Page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that elements are displayed on list table on Alert Audit Log page:
      | field        | value                             |
      | Comment      | automated test                    |
      | Performed By | Cdd Amlo_AT                       |
      | Action       | Re-work required                  |
      | From Status  | Ready for review                  |
      | To Status    | Under Investigation               |
      | Reason       | Additional investigation required |
    When I click Alert Details button on Alert Audit Log page
    And I go to tab with label "Alert Management" on CDD Alert Details page
    #TODO: uncomment below line when ticket AXAGC-1064 is finished by developers
#    Then I assert that alert is assigned to "Cdd Investigator_AT" on Alert Management tab on CDD Alert Details page
    And I log out

    Examples:
      | Type/Sub-Type             |
      | CDD - Customer Acceptance |
  #TODO: uncomment below line when ticket AXAGC-1064 is finished by developers
#      | CDD - ODD                 |
