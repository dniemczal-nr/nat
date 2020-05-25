#mvn clean verify -Dtags="@41" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true


@Cases
@AML
@Screens
@41
Feature: 41 Audit Log Screen

  @41-1
  @Positive
  @Disclosures
  @DisclosureScreens
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: Verify that Audit Log screen contains expected elements
    Given I open NetReveal Environment
    And I log into NetReveal as "AML Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value               |
      | Disclosure Status | Disclosure Approved |
    And I click on link with text: "Audit Log"
    Then I assert that Audit Log List contains column with name "Date 1" on Audit Log screen
    And I assert that Audit Log List contains column with name "Action" on Audit Log screen
    And I assert that Audit Log List contains column with name "Performed By" on Audit Log screen
    And I assert that Audit Log List contains column with name "From Status" on Audit Log screen
    And I assert that Audit Log List contains column with name "To Status" on Audit Log screen
    And I assert that Audit Log List contains column with name "Comment" on Audit Log screen
    And I assert that Audit Log List contains column with name "Reason" on Audit Log screen
    And I see button with label: "Clear"
    And I see button with label: "Search"
    And I can see label with text "Performed By:"
    And I can see label with text "Action"
    And I can see label with text "Performed Between:"
