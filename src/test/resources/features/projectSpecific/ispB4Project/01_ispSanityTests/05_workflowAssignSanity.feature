#mvn clean verify -Dcucumber.filter.tags="@IspOdd" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@IspSanity
@IspWorkflow

Feature: 05 ODD Workflow Sanity

  Background:
    Given I open NetReveal Environment

  Scenario: CDD - 001 - User can perform key action assign
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with id "ODDKD_101"
    And I select the first available Customer on Customers Page
    And I click on "New" CDD alert on the summary page
    And I select key action "Assign" on CDD Alert Details Page
    Then I assert that the title of the page contains: "Search EIM User"
    When I search for "System User" user and select it in group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is "Under Investigation"