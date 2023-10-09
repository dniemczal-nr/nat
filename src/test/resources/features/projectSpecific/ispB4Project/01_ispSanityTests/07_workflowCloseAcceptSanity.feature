#mvn clean verify -Dcucumber.filter.tags="@IspOdd" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@IspSanity
@IspWorkflow

Feature: 07 ODD Workflow Sanity

  Background:
    Given I open NetReveal Environment

  Scenario: CDD - 003 - User can perform key action Close accept
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with id "ODDKD_101"
    And I select the first available Customer on Customers Page
    And I click on "Recommend" CDD alert on the summary page
    And I select key action "Close Accept" on CDD Alert Details Page
    And I add and save comment and additional comment on the Reason and Comment page staying on the current Alert
    And I assert that Workflow completion success message is visible on Alert Details Page