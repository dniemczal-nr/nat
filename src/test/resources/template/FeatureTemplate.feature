#This is a template of the feature file - it describe way of working with feature files and is a base for usage
#For more knowledge - here you can find more information about: http://docs.behat.org/en/v2.5/guides/1.gherkin.html

#Below (at the beginning of the feature file) you should specify tag associated to
# JIRA story in our (NetReveal) and client (Nordea) Jira project
#  @NORD_JIRA_XYZ - tag for our jira XYZ task
#  @NORD_CLIENT_JIRA_XYZ - tag for client XYZ task

# If your feature is dedicated for NetReveal version - you should specify also tag with this version
#  @NetReveal_X.Y

#Also tag for apps version of NetReveal should be specified in tag
# @apps_version_4.8 - this is the information about apps version

#if you need more tags associated to whole feature file you may define it also
#  @MyTag

#  if your feature (from some reason) is not yet ready,  you should use tag
#  ~@ignore

#  Tags are a great way to organize your features and scenarios

#examples
@NORD_JIRA_1234
@NORD_CLIENT_JIRA_345
@NetReveal_7.6
@apps_version_4.8
@SanityTest
@WLM
@SWIFT
@SEPA
#Feature title (file name should be similar in camel case)
#in the title you should describe (in one sentence) what feature is related on
Feature: NetReveal sanity tests for version 7.6

  #Feature file description - should be associated with the story in agile approach
  # < to achieve some goal >
  # As a < type of user >, I want < some goal > so that < some reason >.

  To be sure that NetReveal environment is up and running
  As a Nordea project I would like to check login/logout functionality
  so that I can start my work with those framework

  #Here is background definition - it is a place where you can put all steps, that should be run with all scenarios
  #thanks to background you don't have to specify this steps in each scenario separately
  Background:
    Given I open NetReveal Environment

 #Scenario - set of defined steps that describe one, separated Test case.
 #You can also use tags here - for example TC-ID, group of functionality, priority
 # @TC-1234 @login, @SanityTest, @High

  #At the beginning - you should describe what is scenario scope/definition
  Scenario: A test for NetReveal Login and Logout
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    And I am logging out
    Then I assert that I am on the NetReveal LoginPage

 #Scenario with steps with multiline arguments - sometimes you have to define steps with many parameters
 # it is easier to create it with multiline arguments than to write those parameters in one line
  Scenario: An example scenario with steps with multi line arguments/params
    Given the following people exist:
      | name  | surname  | email           | phone |
      | Mike  | Oldfield | aslak@email.com | 123   |
      | John  | Deer     | joe@email.com   | 234   |
      | Bryan | Adams    | bryan@email.org | 456   |

#Scenario outline - when you know that you have the same test scenario but you use different parameters, you may use scenario outline
  Scenario Outline: A test for Net reveal Login and Logout for few users with different level of access
    When I log into NetReveal application by login: "<user>" and password: "<password>"
    And I am on Main Menu
    And I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user  | password   |
      | admin | password   |
      | user1 | myPassword |
