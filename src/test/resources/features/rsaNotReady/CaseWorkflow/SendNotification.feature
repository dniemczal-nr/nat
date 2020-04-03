#mvn clean verify -Dtags="@CWorkflow_28" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@SendNotification
Feature: Send Notification on Case

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"

  @CWorkflow_28
  Scenario Outline: Send Notification - MA
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am providing and submitting a search criteria on All Cases:
      | field                | value        |
      | Active/Inactive      | Active       |
      | Created between from | 01/01/2010   |
    And I check more then one not lock case on all cases page
    And I perform mass action "<keyAction>" on All Cases Page
    And I search for user "admin lastname" on Assign Case Screen
    And I fill text field with default text on Notification Page
    And I send notification for selected user on selected alerts
    Then Success prompt is displayed on Any Page
    #    first alert
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for case with ID "case_1" on all case page
    And I click on search at All Cases
    And I open first Case on All Cases List
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert that status did not changed
    And I assert field comment "Notification created and linked to case" saved in "Case" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Case" Audit Log
#second case
    When I am on Main Menu
    And I open menu item: "<path>"
    And I am searching for case with ID "case_2" on all case page
    And I click on search at All Cases
    And I open first Case on All Cases List
    When I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "Motor Claim Investigator" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert that status did not changed
    And I assert field comment "Notification created and linked to case" saved in "Case" Audit Log
    And I assert field date with dated added to comment at moment of action saved in "Case" Audit Log
    When I am on Main Menu
    Then I am logging out

    Examples:
      | keyAction         | reason                  | path                   |
      | Send Notification | Communication required  | Group Work->All Cases  |
