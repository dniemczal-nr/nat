#mvn clean verify -Dtags="@41" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cases
@AML
@Screens
@41
Feature: 41 Audit Log Screen

  Background:
    Given I open NetReveal Environment

  @41-1
  @Positive
  @Disclosures
  @AuditLogScreen
  @DisclosureScreens
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: 41-1 Verify that Audit Log screen contains expected elements
    When I log into NetReveal as "AML Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value               |
      | Disclosure Status | Disclosure Approved |
    And I click on link with text: "Audit Log"
    And I provide and submit a search criteria on EIM Audit Log Search screen:
      | field                  | value      |
      | Performed Between From | 01/05/2020 |
    Then I assert that I can see following columns in Audit Log table on Audit Log screen:
      | Date         |
      | Action       |
      | Performed By |
      | From Status  |
      | To Status    |
      | Comment      |
      | Reason       |
    And I assert that I see button with label: "Clear"
    And I assert that I see button with label: "Search"
    And I assert that I can see label with text "Performed By:"
    And I assert that I can see label with text "Action"
    And I assert that I can see label with text "Performed Between:"
    And I assert that I can see Performed By input field on Audit Log screen
    And I assert that I can see Performed Between From input field on Audit Log screen
    And I assert that I can see Performed Between To input field on Audit Log screen
    And I assert that I can see Action dropdown on Audit Log screen
    And I assert that I can see following actions in action dropdown on Audit Log screen:
      | Approve Disclosure     |
      | Decline Disclosure     |
      | Delete Disclosure      |
      | File Disclosure        |
      | Recommend for Approval |
      | Rework Disclosure      |
      | Update Narrative       |
    And I am on Main Menu
    And I log out

  @41-2
  @Positive
  @Disclosures
  @DisclosureScreens
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  @EBE000320-1871
  Scenario: 41-2 Verify that comments with technical strings are not visible on audit log for case
    When I log into NetReveal as "AML Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value     |
      | Disclosure Status | Disclosed |
    And I open the first not locked case from matching disclosures on EIM Search Disclosures screen
    And I click on link with text: "Audit"
    And I provide and submit a search criteria on EIM Audit Log Search screen:
      | field                  | value      |
      | Performed Between From | 01/05/2020 |
    Then I assert that I don't see following comments on EIM Audit Log Search screen:
      | workflow-action-function.DISC_FileChangeCase.auditComment               |
      | workflow-action-function.DISC_SubmitDisclosureForApproval4.auditComment |
      | workflow-action-function.DISC_CreateDisclosure8.auditComment            |
      | workflow-action-function.DISC_ReworkChangeCase.auditComment             |
    And I am on Main Menu
    And I log out

  @41-3
    @Positive
    @AuditLogScreen
    @Functional
    @ignore
    @P3
    @EBE000320-3592
  Scenario Outline: 41-3 Verify that Audit Log comment on AML alert for close action is equal to comment provided while closing Alert
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Type/Sub-Type          | AML        |
      | Created Between (From) | 01/01/2018 |
      | Active/Inactive        | Active     |
      | Status                 | New        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Assign" button on Alert Details screen
    And I add comment in Action Comment Section and click Save button
    And I search for "admin lastname" Name in Find User section on EIM Search User screen
    And I select "admin lastname" from search results list in Matching Users section on EIM Search User screen
    And I go to EIM: screen by clicking on "<Close Action>" button on Alert Details screen
    And I add comment: "<Comment>" in Action Comment Section with "Stay on this alert" action and click Save button on Eim Action Screen
    And I open "AML Alerts" tab without maximizing section on Alert Details screen
    Then I assert that "Comment" column contains "<Comment>" on "AML Alerts" tab on AML Alerts Details screen
    When I open "Audit" tab on Alert Details screen
    And I provide and submit a search criteria on EIM Audit Log Search screen:
      | field                  | value      |
      | Performed Between From | 03/02/2021 |
    Then I assert that audit log contains following data on Eim Audit Log Search screen:
      | Action         | Comment   | Performed By   |
      | <Close Action> | <Comment> | admin lastname |
    And I am on Main Menu
    And I log out

    Examples:
      | Close Action            | Comment                                         |
      | Close as Non Suspicious | [TestAuto] Closing alert and its not Suspicious |
      | Close Suspicious        | [TestAuto] Closing alert very Suspicious        |

  @41-4
    @Positive
    @AuditLogScreen
    @Functional
    @ignore
    @P3
    @EBE000320-3592
  Scenario Outline: 41-4 Verify that Audit Log comment on AML alert for close action is equal to comment provided while closing Alert
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Type/Sub-Type          | AML        |
      | Created Between (From) | 01/01/2018 |
      | Active/Inactive        | Active     |
      | Status                 | New        |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Link to New Case" button on Alert Details screen
    And I add comment in Action Comment Section without changing Action on Save and click Save button
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | <CaseName>                |
      | Description       | Desc                      |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    And In Key Actions section I click on "Close" button on Case Details screen
    And I add comment: "<Comment>" in Action Comment Section and click Save button
    And I go to the previous screen by clicking Back button
    Then I assert that I see alert in status "Linked Closed" on Alert Details screen
    When I open "AML Alerts" tab without maximizing section on Alert Details screen
    Then I assert that "Comment" column contains "<Comment>" on "AML Alerts" tab on AML Alerts Details screen
    When I open "Audit" tab on Alert Details screen
    And I provide and submit a search criteria on EIM Audit Log Search screen:
      | field                  | value      |
      | Performed Between From | 03/02/2021 |
    Then I assert that audit log contains following data on Eim Audit Log Search screen:
      | Action         | Comment   | Performed By   |
      | <Close Action> | <Comment> | admin lastname |
    And I am on Main Menu
    And I log out

    Examples:
      | Case Name             | Close Action  | Comment                                         |
      | [EBE000320-3592] Case | Linked Closed | [TestAuto] Closing alert and its not Suspicious |
