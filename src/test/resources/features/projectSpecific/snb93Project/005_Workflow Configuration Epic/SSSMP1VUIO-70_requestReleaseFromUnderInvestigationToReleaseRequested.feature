#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-70 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-70
@snb_apps_93_1.0.0
#@snb_apps_93_005 - disabled as this transition is covered by NewToReleased.feature (SNB 4)

Feature: SSSMP1VUIO-70-Request to change status from 'Under Investigation' to 'Release Requested

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify if after logging in as admin the user can assign the alert in "Under Investigation" status and then select "Request Release" from key actions menu
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
#    And I reset result view on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value              |
      | Date From       | 01/05/2009         |
      | Alert ID        | %W%                |
      | Active/Inactive | Active             |
      | Status          | New                |
    And I wait for end of the processing
    And I filter results by "Type/Sub-Type" column with "Payment Operations" value
    Then I select the first not locked Wlm Alert on the All Alerts Page
    And I wait here for: "5" seconds
        #MAKING ASSIGN ACTION ON ALERT
    And I select key action type: "<Action>"
    And I search and select for "%_%" user in "Payment Operations Investigator Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
        #MAKING REQUEST RELEASE ACTION ON ALERT
    And I select key action type: "<Action1>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%_%" user in "Payment Operations Supervisor Group" group on the Search EIM User Page
    And I assert that Workflow completion success message is visible on Confirmation page
    When I go to the the Audit Log on Alert Details Page
    Then I assert that following action: "<Action1>" is present on Alert Audit Log page
    Then I assert that following reason: "<Reason1>" is present on Alert Audit Log page
    Then I assert that following from status: "<AuditFromStatus1>" is present on Alert Audit Log page
    Then I assert that following to status: "<AuditToStatus1>" is present on Alert Audit Log page
    And I assert that following domain: "<Domain1>" is present on Alert Audit Log page
    Then I am logging out

    Examples:
      | users | Action | Action1         | Reason1                                             | AuditFromStatus1    | AuditToStatus1        | Domain1            |
      | admin | Assign | Request Release | No concern after reviewing the provided information | Under Investigation | Release Requested	 | Payment Operations |
