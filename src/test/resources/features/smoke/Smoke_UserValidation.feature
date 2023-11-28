#mvn clean test -Dtags="@UserCreation" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do" -DgridURL="http://iedc1nkmdevv0644:4444/wd/hub"
#mvn clean test -Dtags="@UserCreation" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"
#mvn -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" clean test -Dtags="@searchWLMAlerts_1" -Denv="http://iedc1nkmdevv0630:9081/netreveal" -DgridURL="http://iedc1nkmdevv0644:4444/wd/hub"
@all
@smoke
@P1
@Smoke_UserValidation

Feature: [BASE][P1][DNBPLATMIG-34] User validation

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario: Create user
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Create User" to call screen
    And I generate random value in variable: "USER_NAME" with prefix: "test_user_"
    And I enter value: "[USER_NAME]" to text field: "LOGIN"
    And I enter value: "Password1" to text field: "PASSWORD"
    And I enter value: "Password1" to text field: "CONFIRM_PASSWORD"
    And I enter value: "test" to text field: "FIRST_NAME"
    And I enter value: "user" to text field: "LAST_NAME"
    And I click button with label: "Save"
    And I store value in field: "LOGIN"
    And I click element with label: "Roles"
    And I click icon button with hint: "Add New Role"
    And I select value: "Administration Role" from dropdown list with name: "ROLE_ID"
    And I select value: "Top Level" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_ID"
    And I click button with label: "Grant"
    And I logout from application
    And I log into application by login: "[LOGIN]" and password: "Password1"
    Then I logout from application

  @DNBPLATMIG-34
  Scenario: Create user with simple password
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Create User" to call screen
    And I generate random value in variable: "USER_NAME" with prefix: "test_user_"
    And I enter value: "[USER_NAME]" to text field: "LOGIN"
    And I enter value: "1234" to text field: "PASSWORD"
    And I enter value: "1234" to text field: "CONFIRM_PASSWORD"
    And I enter value: "test" to text field: "FIRST_NAME"
    And I enter value: "user" to text field: "LAST_NAME"
    And I click button with label: "Save"
    And I enter value: "Password1" to text field: "PASSWORD"
    And I enter value: "Password1" to text field: "CONFIRM_PASSWORD"
    And I click button with label: "Save"
    Then I logout from application

  @DNBPLATMIG-34
  Scenario: Failed login to a user who is disabled
    When I can not log into application by login: "test_disabled_user" and password: "Password1"

#  @DNBPLATMIG-34
#  Scenario: Failed login to a user who is deleted
#    When I can not log into application by login: "test_deleted_user" and password: "Password1"

  @DNBPLATMIG-34
  Scenario: Login to a user with 'Force Change Password' flag
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Create User" to call screen
    And I generate random value in variable: "USER_NAME" with prefix: "test_user_"
    And I enter value: "[USER_NAME]" to text field: "LOGIN"
    And I enter value: "Password1" to text field: "PASSWORD"
    And I enter value: "Password1" to text field: "CONFIRM_PASSWORD"
    And I enter value: "test" to text field: "FIRST_NAME"
    And I enter value: "user" to text field: "LAST_NAME"
    And I click on checkbox with name: "FORCE_CHG_PASSWORD"
    And I click button with label: "Save"
    And I store value in field: "LOGIN"
    And I click element with label: "Roles"
    And I click icon button with hint: "Add New Role"
    And I select value: "Administration Role" from dropdown list with name: "ROLE_ID"
    And I select value: "Top Level" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Group" from dropdown list with name: "ORGANIZATION_ID"
    And I click button with label: "Grant"
    And I logout from application
    And I log into application by login: "[LOGIN]" and password: "Password1"
    And I add comment to test: "I should be redirected to screen with change password"
    And I enter value: "Password1" to text field: "oldPassword"
    And I enter value: "Password2" to text field: "newPassword"
    And I enter value: "Password2" to text field: "confirmNewPassword"
    And I click button with label: "Save"
    And I log into application by login: "[LOGIN]" and password: "Password2"
    Then I logout from application
