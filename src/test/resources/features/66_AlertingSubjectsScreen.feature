#mvn clean verify -Dtags="@66" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@66
@AlertingSubjectsScreen

Feature: 66 Alerting Subjects Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @66-1
  @BasePlat
  @Screens
  @Visibility
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P3
  @EBE000320-1520
  Scenario: 66-1 Verify that filtering by given Organization Unit works correctly in the Alerting Subjects section on the Alerting Subjects screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Alerting Subjects"
    Then I filter the search results by given Organization Unit and I see corresponding subjects on the Alerting Subjects screen:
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