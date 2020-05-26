#mvn clean verify -Dtags="@44" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@44
@Cases
@MyPendingDisclosuresScreen
@AML
@Screens
Feature: 44 Previous Disclosures Screen

  Background:
    Given I open NetReveal Environment

  @44-1
  @Positive
  @Disclosures
  @DisclosureScreens
  @Permissions
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: Verify that Previous Disclosures screen contains expected elements
    When I log into NetReveal as "AML Supervisor"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Previous"
    Then I can see following columns in disclosures table on EIM My Disclosures screen:
      | Disclosure ID |
      | Date Created  |
      | Main Subject  |
      | Date Filed    |
      | Case Name     |
      | Decision      |
      | Decision Date |
      | Status        |
      | Created By    |
      | Last Update   |
      | Form          |
      | View          |
    And I can see link with text "Search Disclosures"


  @44-2
  @Negative
  @Disclosures
  @DisclosureScreens
  @Permissions
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: Verify that Previous Disclosures is not available for a user with Investigator permissions
    When I log into NetReveal as "AML Investigator"
    And I am on Main Menu
    Then I cannot open menu item: "My Work->My Disclosures"
