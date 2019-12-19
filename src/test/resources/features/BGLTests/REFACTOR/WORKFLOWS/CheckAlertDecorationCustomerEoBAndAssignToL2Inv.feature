#mvn clean verify -Dtags="@AlertDecorationRuleEoBAssignAlertToL2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AlertDecorationRuleEoBAssignAlertToL2
@BGL
@BGLN
@WORKFLOWS
@EBE000407-214
@ok

Feature: Check alert decoration rule for customer who is empolyee of a bank and assign alert to L2 Inv

  Background:
    Given I open NetReveal Environment

  Scenario: L2 Investigator, 'assign to me' alert (ca sensitive,EoB customer)
    When I log into NetReveal as "demo.l2investigatoremployee"
    And I find in database alert:
      | Assigned to                   | Tech L2 Investigator |
      | Org Unit                      | Employee             |
      | Employee of bank              | Yes                  |
      | Type/sub-type                 | CA - Sensitive       |
      | Fs flag                       | No                   |
      | customer has any ongoing case | No                   |
      | Status                        | Escalated            |
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    And I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I see success label
    And I assert that the alert properties are correct:
      | status        | Escalated                               |
      | assigned To   | Demo BGL group L2 Investigator Employee |
      | Type/Sub-Type | CA - Sensitive                          |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                            |
      | PerformedBy | Demo BGL group L2 Investigator Employee |
      | FromStatus  | Escalated                               |
      | ToStatus    | Escalated                               |
      | AssignedTo  | Demo BGL group L2 Investigator Employee |
    When I am on Main Menu
    And I open menu item: "Home Page"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Automated Alerts L2 | Not Visible |
      | My Active Alerts                  | Visible     |
    When I am on Main Menu
    And I am logging out
















