#mvn clean verify -Dcucumber.filter.tags=@REYL_SMOKE_04 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_SMOKE
@REYL_SMOKE_04
@TC-004

Feature: 01 Smoke - 04 - Critical menu items availability

  Background:
    Given I open NetReveal Environment

  Scenario: Admin can access selected critical menu paths
    When I log into NetReveal as "admin"
    And I am on Main Menu
    Then I assert that menu item: "My Work->Home" "is" available
    And I assert that menu item: "Group Work->All Alerts" "is" available
    And I assert that menu item: "Back Office->Subjects->Customers" "is" available
    And I assert that menu item: "Administration->Operations->Server States" "is" available
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage
