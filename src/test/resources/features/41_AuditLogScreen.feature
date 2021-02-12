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
  @EBE000320-3402Regression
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
      | Date  1      |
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
  @EBE000320-3402Regression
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