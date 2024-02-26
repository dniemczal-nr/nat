#mvn clean verify -Dtags="@44" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@44
@Cases
@MyPendingDisclosuresScreen
@AML
@Screens
Feature: 44 Previous Disclosures Screen

  Background:
    Given I open NetReveal Environment

#  @44-1
#  @Positive
#  @Disclosures
#  @DisclosureScreens
#  @Permissions
#  @Functional
#  @ignore
#  @NetReveal
#  @P2
#  @EBE000320-1218
#  @EBE000320-3402Regression
#  Scenario: 44-1 Verify that Previous Disclosures screen contains expected elements
#    When I log into NetReveal as "MLRO"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Disclosures->Previous"
#    Then I assert that I can see following columns in disclosures table on EIM My Disclosures screen:
#      | Disclosure ID   |
#      | Date Created  1 |
#      | Customer Name   |
#      | Date Filed      |
#      | Case Name       |
#      | Decision        |
#      | Decision Date   |
#      | Status          |
#      | Created By      |
#      | Last Updated    |
#      | Form            |
#      | View            |
#    And I assert that I can see link with text "Search Disclosures"
#    And I am on Main Menu
#    And I log out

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
  @EBE000320-3402Regression
  Scenario: 44-2 Verify that Previous Disclosures is not available for a user with Investigator permissions
    When I log into NetReveal as "AML Investigator"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "My Work->My Disclosures"
    And I log out

#  @44-3
#  @Positive
#  @Disclosures
#  @DisclosureScreens
#  @EBE000320-1901
#  @Functional
#  @ignore
#  @NetReveal
#  @P2
#  @EBE000320-1936
#  Scenario: Verify that default sort order is asc by 'CREATE_DATE' on My Previous Disclosures
#    When I log into NetReveal as "mlro"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Disclosures->Previous"
#    Then I assert that I see that disclosures are in asc order by "Date Created" column on My Previous Disclosures screen
#    And I am on Main Menu
#    And I log out