#mvn clean verify -Dcucumber.filter.tags=@T3_04_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3BasePlatform
@T3_04_02

Feature: 04 Base platform - 02 - Groups configuration

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if a given user can sign in to netreveal
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I check for presence of the "<Group name>" group
    And I click on the first group displayed
    And I navigate to "Roles" tab on the group screen
    Then I check for presence of the following role
      | <Role> | <Domain> | <Orgunit> |

    Examples:
      | Group name                   | Domain                    | Orgunit | Role                       |
      | 80030 L1 Analyst Group       | AML                       | BIH     | AML L1 Analyst             |
      | 00038 CDD AML Function Group | CDD - Customer Acceptance | BIB     | CDD AML Function           |
      | 00038 CDD AML Function Group | Sanctions & PEP           | BIB     | CDD AML Function           |
      | 00038 CDD AML Function Group | WLM                       | BIB     | WLM Watchlists Access Role |
