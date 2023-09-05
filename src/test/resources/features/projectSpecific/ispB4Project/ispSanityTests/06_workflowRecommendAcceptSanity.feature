#mvn clean verify -Dcucumber.filter.tags="@IspOdd" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@IspSanity
@IspWorkflow
@IspDebugKD

Feature: ODD Workflow Sanity

  Background:
    Given I open NetReveal Environment

  Scenario: CDD - 002 - User can perform key action Recommend to accept
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with id "ODDKD_101"
    And I select the first available Customer on Customers Page
    And I click on CDD alert on the summary page
    And I select key action "Recommend to Accept" on CDD Alert Details Page
    And I add and save comment and additional comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page