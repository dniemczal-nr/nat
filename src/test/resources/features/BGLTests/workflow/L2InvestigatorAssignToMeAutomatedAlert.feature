#mvn clean verify -Dtags="@L2InvestigatorAssignToMeAutomatedAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L2InvestigatorAssignToMeAutomatedAlert
@EBE000407-213
@EBE000407-214
@EBE000407-218
@BGL
@WORKFLOWS
@todo
  #todo: wkow - poprawić, zweryfikować sprawdzić czy działa

Feature: L2 Investigator, 'assign to me' automated alert
  Alert requirements for EBE000407-213: CA Sensitive, customer has no ongoing case customer case,
  no Fs incident customer, no employee of the bank customer(noEOB customer)
  Alert requirements for EBE000407-214: CA Sensitive, customer has no ongoing case customer case,
  no Fs incident customer, employee of the bank customer(EoB customer)
  Alert requirements for EBE000407-218: CA Non Sensitive, customer has no ongoing case customer case,
  no Fs incident customer,no employee of the bank customer(noEOB customer)

  Background:
    Given I open NetReveal Environment

  Scenario: L2 Investigator, 'assign to me' alert (ca sensitive, noEOB customer)
    When I find in database alert: ca sensitive, automated, customer; no ongoing cases, with Fs incident no employee of a bank
    And I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    And I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I see success label
    And I assert that the alert properties are correct:
      | status        | Escalated                                 |
      | assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/Sub-Type | CA Sensitive                              |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to Me                              |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Escalated                                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I open menu item: "Home Page"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Automated Alerts L2 | Not Visible |
      | My Active Alerts                  | Visible     |
    When I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator, 'assign to me' alert (ca sensitive, EOB customer)
    When I find in database alert: ca sensitive, automated, customer; no ongoing cases, with Fs incident no employee of a bank
    And I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    And I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I see success label
    And I assert that the alert properties are correct:
      | status        | Escalated                                 |
      | assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/Sub-Type | CA Sensitive                              |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to Me                              |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Escalated                                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I open menu item: "Home Page"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Automated Alerts L2 | Not Visible |
      | My Active Alerts                  | Visible     |
    When I am on Main Menu
    And I am logging out

  Scenario: L2 Investigator, 'assign to me' alert  (ca non sensitive, noEOB customer)
    When I find in database alert: ca non sensitive, automated, customer; no ongoing cases, with Fs incident no employee of a bank
    And I log into NetReveal as "l2_investigator_commercial"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    And I am on Alert Details Page and I assign the alert to myself
    Then I am on Alert Details Page and I see success label
    And I assert that the alert properties are correct:
      | status        | Escalated                                 |
      | assigned To   | Demo BGL group L2 Investigator Commercial |
      | Type/Sub-Type | CA Sensitive                              |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign to Me                              |
      | PerformedBy | Demo BGL group L2 Investigator Commercial |
      | FromStatus  | Escalated                                 |
      | ToStatus    | Escalated                                 |
      | AssignedTo  | Demo BGL group L2 Investigator Commercial |
    When I am on Main Menu
    And I open menu item: "Home Page"
    Then I assert that the alert is correctly displayed on Home Page Sections:
      | New Escalated Automated Alerts L2 | Not Visible |
      | My Active Alerts                  | Visible     |
    When I am on Main Menu
    And I am logging out
















