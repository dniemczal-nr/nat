#mvn clean verify -Dtags="@48" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@48
@AllDisclosuresScreen
@NetReveal
Feature: 48 All Disclosures Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @48-1
  @BasePlat
  @Screens
  @OrganizationUnit
  @Positive
  @Functional
  @P3
  @EBE000320-1520
  @EBE000320-3899
  Scenario: 48-1 Verify that all required Organization Units are available in the Organization Unit dropdown on the All Disclosures screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    Then I assert that the following values are present in the Organization Unit dropdown on the All Disclosures screen:
      | Nordea Bank Denmark                |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank FCIIA                  |
      | Nordea Bank FCIIA - Employee       |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - Employee     |
      | Nordea Bank Frankfurt              |
      | Nordea Bank Frankfurt - Employee   |
      | Nordea Bank Frankfurt - Wholesale  |
      | Nordea Bank London                 |
      | Nordea Bank London - Employee      |
      | Nordea Bank London - Wholesale     |
      | Nordea Bank Luxembourg             |
      | Nordea Bank Luxembourg - Employee  |
      | Nordea Bank Luxembourg - Wholesale |
      | Nordea Bank Norway                 |
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - Employee      |
      | Nordea Group                       |
      | Shared                             |
      | XXDEDUP                             |
    And I am on Main Menu
    And I log out

#  @48-2
#  @Positive
#  @Disclosures
#  @DisclosureScreens
#  @EBE000320-1893
#  @Functional
#  @ignore
#  @NetReveal
#  @P2
#  Scenario Outline: 48-2 Verify that Filed By input field filters data in matching disclosures section on All Disclosures screen
#    When I log into NetReveal as "<login>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Disclosures"
#    And I provide and submit a search criteria on EIM Search Disclosures screen:
#      | field    | value      |
#      | Filed by | <Username> |
#    Then I assert that I can see all disclosures in matching disclosures are filled by "<Username>" on Eim Search Disclosures screen
#
#    Examples:
#      | Username       | login |
#      | admin lastname | admin |
