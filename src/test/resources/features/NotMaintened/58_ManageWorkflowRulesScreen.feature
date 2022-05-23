#mvn clean verify -Dtags="@58" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@58
@ManageWorkflowRulesScreen
@NetReveal

Feature: 58 Manage Workflow Rules Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @58-1
  @BasePlat
  @Screens
  @OrganizationUnit
  @Positive
  @Functional
  @P3
  @EBE000320-1520
  @EBE000320-3899
  Scenario: 58-1 Verify that all required Organization Units are available in the Organization Unit dropdown on the Manage Workflow Rules screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Workflow Rules"
    Then I assert that the following values are present in the Organization Unit dropdown on the Manage Workflow Rules screen:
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