#mvn clean verify -Dtags="@48" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@48
@AllDisclosuresScreen

Feature: 48 All Disclosures Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @48-1
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P2
  @EBE000320-1549
  Scenario Outline: 48-1 Verify that all required Organization Units are available in the Organization Unit dropdown on the All Disclosures screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I switch All Disclosures screen view to "<View>"
    Then I see the following values in the Organization Unit dropdown on the All Disclosures screen:
      | Nordea Bank Denmark                |
      | Nordea Bank Denmark - CBB          |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank Denmark - PeB          |
      | Nordea Bank Denmark - Wealth       |
      | Nordea Bank Denmark - Wholesale    |
      | Nordea Bank Estonia                |
      | Nordea Bank Estonia - Employee     |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - CBB          |
      | Nordea Bank Finland - Employee     |
      | Nordea Bank Finland - PeB          |
      | Nordea Bank Finland - Wealth       |
      | Nordea Bank Finland - Wholesale    |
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
      | Nordea Bank Norway - CBB           |
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Norway - PeB           |
      | Nordea Bank Norway - Wealth        |
      | Nordea Bank Norway - Wholesale     |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - CBB           |
      | Nordea Bank Sweden - Employee      |
      | Nordea Bank Sweden - PeB           |
      | Nordea Bank Sweden - Wealth        |
      | Nordea Bank Sweden - Wholesale     |
      | Nordea Group                       |
      | Shared                             |
    And I am on Main Menu
    And I log out

    Examples:
      | View    |
      | Generic |
      | FinCEN  |


  @48-2
  @Positive
  @Disclosures
  @DisclosureScreens
  @EBE000320-1893
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario Outline: Verify that Filled By input field filters data in matching disclosures section on All Disclosures screen
    When I log into NetReveal as "<login>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field    | value            |
      | Filed by | <User Full Name> |
    Then I can see all disclosures in matching disclosures are filled by "<User Full Name>" on Eim Search Disclosures screen
    Examples:
      | User Full Name | login |
      | admin lastname | admin |


  @48-2
  @Positive
  @Disclosures
  @DisclosureScreens
  @EBE000320-1893
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario Outline: Verify that Filled By input field with wildcards filters data in matching disclosures section on All Disclosures screen
    When I log into NetReveal as "<login>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field    | value                   |
      | Filed by | <User Wildcard Search > |
    Then I can see all disclosures in matching disclosures are filled by "<User Wildcard Search>" on Eim Search Disclosures screen
    Examples:
      | User Wildcard Search | login |
      | admin%               | admin |


