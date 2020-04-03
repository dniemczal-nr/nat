#mvn clean verify -Dtags="@AWorkflow" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PnC
@CWorkflow
@AddCommentary
@CWorkflow_35
Feature: Add Commentary - Adding note, sending email, send notification to alert

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I click on search at All Cases
    And I open first not locked case on All Cases Page
    And I click on Commentary on Case Details Page

  @CWorkflow_35_1
  Scenario Outline: Add Note - Adding note to case - KA
    When I perform commentary action "add note" on Case Commentary Page
    And I wait for Add Note dialog to be visible
    And I enter note less then max chars to alert
    And I click on Save button on Note dialog box
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    And I perform commentary action "add note" on Case Commentary Page
    And I wait for Add Note dialog to be visible
    And I add note more then max chars to alert
    And I click on Save button on Note dialog box
    Then Error validation prompt is displayed on All Cases Page
    And I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "<performedBy>" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert field comment "<comment>" saved in "Case" Audit Log
#    Date not working time difference between users
#    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | keyAction   | reason   | comment                        | performedBy       |
      | Add Note    | Other    | note less than 4000 characters | admin lastname    |

  @CWorkflow_35_2
  Scenario Outline: Send Notification - Send Notification to case - KA
    When I perform commentary action "send notification" on Case Commentary Page
    And I search for user "admin lastname" on Assign Alert Screen
    And I fill text field with default text on Notification Page
    And I send notification for selected user on selected alerts
    Then Success prompt is displayed on Any Page
    And I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "<performedBy>" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert field comment "<comment>" saved in "Case" Audit Log
    #    Date not working time difference between users
#    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | keyAction         | reason                  | comment              | performedBy              |
      | Send Notification | Communication required  | Notification created | admin lastname           |

  @CWorkflow_35_3
  Scenario Outline: Send Email - Send Email to case - KA
    When I perform commentary action "send email" on Case Commentary Page
    And I fill all information for email form:
    | field         |  value            |
    | Subject       | Generated subject |
    | Email address | email@email.com   |
    And I add default email message to email
    And I send email to user
    Then Success prompt is displayed on Any Page
    And I click on Audit Log on Case Detail section on Case Page
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Case" Audit Log
    And I assert field performed by "<performedBy>" saved in "Case" Audit Log
    And I assert field reason "<reason>" saved in "Case" Audit Log
    And I assert field comment "<comment>" saved in "Case" Audit Log
    #    Date not working time difference between users
#    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | keyAction         | reason                  | comment        | performedBy              |
      | Send Email        | Communication required  |  Email to case | admin lastname           |