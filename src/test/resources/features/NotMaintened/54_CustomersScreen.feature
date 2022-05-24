#mvn clean verify -Dtags="@54" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@54
@CustomersScreen
@NetReveal

Feature: 54 Customers Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @54-1
  @BasePlat
  @Screens
  @OrganizationUnit
  @Positive
  @Functional
  @P3
  @EBE000320-1520
  @EBE000320-3899
  Scenario: 54-1 Verify that all required Organization Units are available in the Organization Unit dropdown on the Customers screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    Then I assert that the following values are present in the Organization Unit dropdown on the Customers screen:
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

  @ignore
  @54-2
  @Screens
  @BasePlat
  @Positive
  @NetReveal
  @Permissions
  @P1
  Scenario Outline: Verify that <User> see only <Options> org units options on Customer search screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    Then I assert that I see only "<Options>" options in org unit dropdown on Customer search screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                             | Options                    |
      | L2 TSS Investigator DK group                     | Nordea Bank Denmark,Shared |
      | L2 TSS Trainee DK group                          | Nordea Bank Denmark,Shared |
      | L3 TSS Sanction Investigator DK group            | Nordea Bank Denmark,Shared |
      | L3 TSS Fraud Investigator DK group               | Nordea Bank Denmark,Shared |
      | L3 TSS Sanction Trainee DK group                 | Nordea Bank Denmark,Shared |
      | L3 TSS Fraud Trainee DK group                    | Nordea Bank Denmark,Shared |
      | L3 TSS International Units Investigator GB group | Nordea Bank Denmark,Shared |
      | L3 TSS International Units Investigator CN group | Nordea Bank Denmark,Shared |
