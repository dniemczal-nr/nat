#mvn clean verify -Dtags="@38" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0422

@38
@Cases
@EditDisclosureScreen
@AML
@Screens
@Workflows

Feature: 38 Pending Disclosures Screen

  Background:
    Given I open NetReveal Environment

  @38-1
  @Positive
  @Disclosures
  @EditDisclosure
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218

  Scenario: Verify that user with role AML Supervisor is able to perform 'Rework' mass action on Pending Disclosures
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I select "Disclosure Pending Approval" from Disclosure Status dropdown on Search Disclosures screen
    And I click Search button on Search Disclosures screen
    And I open the first not locked case from the search results list on Search Disclosures screen
    And I am on Main Menu
    And I log out