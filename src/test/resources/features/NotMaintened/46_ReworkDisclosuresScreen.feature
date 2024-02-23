#mvn clean verify -Dtags="@46" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# do not work
@Cases
@ReworkDisclosureScreen
@AML
@Screens
@46
Feature: 46 Rework Disclosures Screen

  Background:
    Given I open NetReveal Environment

  @46-1
  @Positive
  @Disclosures
  @DisclosureScreens
  @Permissions
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  @EBE000320-3402Regression
  Scenario: 46-1 Verify that Approve Disclosure screen contains expected elements
    When I log into NetReveal as "MLRO"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Pending"
    And I start editing the first not locked disclosure My Pending Disclosures screen
    And I click "Rework Disclosure" on key action section on Edit Disclosure screen
    Then I assert that I can see link with text "Rework"
    And I assert that reason dropdown have following options on Approve Disclosure screen:
      | Missing/Incorrect Information |
      | Spelling                      |
      | Formatting                    |
      | Transaction Information       |
      | Repeat Rework                 |
    And I assert that I can see label with text "Action:"
    And I assert that I can see label with text "Rework Disclosure"
    And I assert that I can see label with text "*Reason:"
    And I assert that I can see label with text "*Comment:"
    And I assert that I see Comment text area on Rework Disclosure screen
    And I assert that I see button with label: "Cancel"
    And I am on Main Menu
    And I log out

  @46-2
  @Negative
  @Disclosures
  @DisclosureScreens
  @Permissions
  @Functional
  @ignore
  @NetReveal
  @EBE000320-1218
  @EBE000320-3402Regression
  @P2
  Scenario: 46-2 Verify that Rework Disclosure is not available for a user with Investigator permissions
    When I log into NetReveal as "AML Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value                       |
      | Disclosure Status | Disclosure Pending Approval |
    And I open the first not locked case from matching disclosures on EIM Search Disclosures screen
    And I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    Then I assert that I don't see any link on "Action" column in Disclosure Table on Case Details screen
    And I am on Main Menu
    And I log out