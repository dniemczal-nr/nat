#mvn clean verify -Dtags="@40" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true


@Cases
@SubmitDisclosureForApprovalScreen
@AML
@Screens
@40
Feature: 40 Submit Disclosure For Approval Screen

  @40-1
  @Positive
  @Disclosures
  @DisclosureScreens
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: Verify that Submit Disclosure for Approval screen contains expected elements
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value          |
      | Disclosure Status | New Disclosure |
    And I open the first not locked case from matching disclosures on EIM Search Disclosures screen
    And I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    And I save first editable disclosure id on Case Details screen
    And I start to edit first disclosure in case on Case Details screen
    And I click "Recommend for Approval" on key action section on Edit Disclosure screen
    Then I assert that reason dropdown have following options on Approve Disclosure screen:
      | Approve Disclosure |
    And I can see label with text "Action:"
    And I can see label with text "Approve Disclosure"
    And I can see label with text "*Reason:"
    And I see Comment text area on Approve Disclosure screen
    And I can see label with text "*Comment:"
    And I see button with label: "Perform"
    And I see button with label: "Cancel"
    And I can see Performed By input field on Audit Log screen
    And I can see Performed Between From input field on Audit Log screen
    And I can see Performed Between To input field on Audit Log screen
    And I can see Action dropdown on Audit Log screen