#mvn clean verify -Dtags="@7" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@100
Feature: 100 Scenario Manager - AML - Suspicious Activity Screen

  Background:
    Given I open NetReveal Environment

  Scenario: 1 Verify that logged user with AML Scenario Manager role can edit scenario and promote
    When I log into NetReveal as "AML Scenario Manager"
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
    And I choose production tab
    And I select in production and copy
    And I choose delvelopment tab
    Then I can edit
    And Ican promote
    And I am on Main Menu
    And I log out



 #      | AML Scenario Manager                   | Permission to edit Scenario's in Scenario Manager                  |                 |
#      | AML Scenario Manager                   | Permission to promote Scenario Manager configuration to production |                 |


  Scenario: 1 Verify that logged user with AML Scenario Manager role can edit scenario and promote
    When I log into NetReveal as "AML Scenario Manager"
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Shared Lists Management"
    And I select one configuration
    Then I see lists
    1
    2
    3
    And I am on Main Menu
    And I log out

  #      | Scenario Manager Lists - Denmark       | Access to Scenario Manager - AML Suspicious Activity->Shared Lists Management>Shared Lists->Info Lists in AML - Suspicious Activity
#      | Scenario Manager Lists - Denmark       | Access to Scenario Manager - AML Suspicious Activity->Shared Lists Management>Shared Lists->Monitoring Lists in AML - Suspicious Activity
#      | Scenario Manager Lists - Denmark       | Access to Scenario Manager - AML Suspicious Activity->Shared Lists Management>Shared Lists-> Customer Exempt Lists