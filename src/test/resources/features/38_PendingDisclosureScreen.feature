#mvn clean verify -Dtags="@38" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cases
@EditDisclosureScreen
@AML
@Screens
@Workflows
Feature: 37 Edit Disclosure Screen

  @38-1
  @Positive
  @Disclosures
  @EditDisclosure
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218

  Background:
    Given I open NetReveal Environment

  Scenario: Verify that user with role AML Supervisor is able to perform 'Rework' mass action on Pending Disclosures
    When I log into NetReveal as "AML Supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value                       |
      | Disclosure Status | Disclosure Pending Approval |
