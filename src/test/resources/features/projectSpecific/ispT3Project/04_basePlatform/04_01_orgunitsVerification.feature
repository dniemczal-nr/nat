#mvn clean verify -Dcucumber.filter.tags=@T3_04_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3BasePlatform
@T3_04_01

Feature: 05 Base platform - 01 - Orgunit configuration

  Background:
    Given I open NetReveal Environment

  Scenario: Check if a given user can sign in to netreveal
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Organizational Units"
    Then I check for presence of the following orgunits
      | SHA   | Shared | Shared organization - accessible to all orgs (child of all children) |
      | GROUP | Group  | Shared organization - accessible to all orgs (child of all children) |
