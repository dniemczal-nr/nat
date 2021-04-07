#mvn clean verify -Dtags="@59" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@59
@UserDetailsScreen
@NetReveal

Feature: 59 User Details Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @59-1
  @BasePlat
  @Screens
  @OrganizationUnit
  @Positive
  @Functional
  @P3
  @EBE000320-1520
  @EBE000320-3899
  Scenario: 59-1 Verify that all required Organization Units are available in the Organization Unit dropdown in the Add New Role form on the User Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I select the first User from the Users list on the Users screen
    And I open the Roles tab
    And I click on the "Add New Role" button on the User Details screen
    Then I assert that the following values are present in the Org Unit dropdown in the Add New Role form on the User Details screen:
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
    And I click on the "Cancel" button on the User Details screen
    And I am on Main Menu
    And I log out

#  59-2 TEMPORARILY NOT FOR TESTING DUE TO LACK OF TEST DATA
  @ignore
  @59-2
  @BasePlat
  @Screens
  @Visibility
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P3
  @EBE000320-1520
  Scenario: 59-2 Verify that filtering by given Organization Unit works correctly in the Roles tab on the User Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I select an user with login: "admin" on the Users screen
    Then I filter the search results by given Organization Unit and I see corresponding roles on the User Details screen:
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
    And I am on Main Menu
    And I log out