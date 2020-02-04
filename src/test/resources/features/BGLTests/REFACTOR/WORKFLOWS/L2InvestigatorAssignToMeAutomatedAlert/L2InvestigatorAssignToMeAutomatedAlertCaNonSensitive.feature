#mvn clean verify -Dtags="@L2InvestigatorAssignToMeAutomatedAlertCaNonSensitiveNoEOBCustomer" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorAssignToMeAutomatedAlertCaNonSensitiveNoEOBCustomer
@L2InvestigatorAssignToMeAutomatedAlert
@EBE000407-213
@EBE000407-214
@EBE000407-218
@BGL
@WORKFLOWS

Feature: L2 Investigator, 'assign to me' automated alert (ca non sensitive, noEOB customer)

  Background:
    Given I open NetReveal Environment

  Scenario: L2 Investigator, 'assign to me' alert  (ca non sensitive, noEOB customer)
    When I find in database alert:
      | If user has made any actions on alert | No                 |
      | Source                                | SM                 |
      | Org Unit                              | Retail Banking     |
      | Type/sub-type                         | CA - Non Sensitive |
      | Customer has any ongoing case         | Yes                |
    And I log into NetReveal as "l2_investigator_retail_banking"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    And I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I see success label
    And I assert that the alert properties are correct:
      | status        | Escalated                                     |
      | assigned To   | Demo BGL group L2 Investigator Retail Banking |
      | Type/sub-type | CA - Non Sensitive                            |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to me                                  |
      | PerformedBy | Demo BGL group L2 Investigator Retail Banking |
      | FromStatus  | Escalated                                     |
      | ToStatus    | Escalated                                     |
      | AssignedTo  | Demo BGL group L2 Investigator Retail Banking |
    When I am on Main Menu
    And I open menu item: "Home Page"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Automated Alerts L2 | Not Visible |
      | My Active Alerts                  | Visible     |
    When I am on Main Menu
    And I am logging out
















