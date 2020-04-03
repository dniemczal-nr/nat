#mvn clean verify -Dtags="@AWorkflow_40" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@PnC
@AWorkflow
@AddCommentary
@AWorkflow_40
Feature: Add Commentary - Adding note, sending email, send notification to alert

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"

  @AWorkflow_40_1
  @AddNote
  Scenario Outline: Add Note - Adding note to alert - KA
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I am searching default alerts
    And I open first not locked alert on All Alerts Page
    And I click on Commentary on Alert Details Page
    And I perform commentary action "add note"
    And I wait for Add Note dialog to be visible
    And I enter note less then max chars to alert
    And I click on Save button on Note dialog box
    And I save date to CommonContainer
    Then Success prompt is displayed on Any Page
    And I perform commentary action "add note"
    And I wait for Add Note dialog to be visible
    And I add note more then max chars to alert
    And I click on Save button on Note dialog box
    Then Error validation prompt is displayed on All Alert Page
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "<performedBy>" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert field comment "<comment>" saved in "Alert" Audit Log
#    Date not working time difference between users
#    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | keyAction   | reason   | comment    | performedBy       |
      | Add Note    | Other    | Added note | admin lastname    |

  @AWorkflow_40_2
  @SendNotification
  Scenario Outline: Send Notification - Send Notification to alert - KA
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I am searching default alerts
    And I open first not locked alert on All Alerts Page
    And I click on Commentary on Alert Details Page
    And I perform commentary action "send notification"
    And I search for user "admin lastname" on Assign Alert Screen
    And I fill text field with default text on Notification Page
    And I send notification for selected user on selected alerts
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "<performedBy>" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert field comment "<comment>" saved in "Alert" Audit Log
    #    Date not working time difference between users
#    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | keyAction         | reason                  | comment    | performedBy              |
      | Send Notification | Communication required  | -          | admin lastname           |

  @AWorkflow_40_3
  @SendEmail
  Scenario Outline: Send Email - Send Email to alert - KA
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2010   |
    And I am searching default alerts
    And I open first not locked alert on All Alerts Page
    And I click on Commentary on Alert Details Page
    And I perform commentary action "send email"
#
    And I fill all information for email form:
    | field         |  value            |
    | Subject       | Generated subject |
    | Email address | email@email.com   |
    And I add default email message to email
    And I send email to user
#
    And I click on Audit Log on Alert Detail section
    And I sort the results of Audit Log by date
    And I wait for result of Audit Log to be visible
    Then I assert field action "<keyAction>" saved in "Alert" Audit Log
    And I assert field performed by "<performedBy>" saved in "Alert" Audit Log
    And I assert field reason "<reason>" saved in "Alert" Audit Log
    And I assert field comment "<comment>" saved in "Alert" Audit Log
    #    Date not working time difference between users
#    And I assert date from Audit Log with date saved to temporary container
    When I am on Main Menu
    Then I am logging out

    Examples:
      | keyAction         | reason                  | comment    | performedBy              |
      | Send Email        | Communication required  | Sent email | admin lastname           |
