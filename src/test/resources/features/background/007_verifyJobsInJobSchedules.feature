#mvn clean verify -Dcucumber.filter.tags="@VerifyJobSchedules" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# Author: Bartosz Galazka (Poznan Office)

@Background
@VerifyNetRevealJobSchedules

Feature: Check if jobs are properly configured in JOB Schedules in NetReveal

  Background:
    Given I open NetReveal Environment

  @VerifyEIMAutomatedWorkflowJob
  Scenario Outline: Check if EIMAutomatedWorkflowJob is properly configured in Job Schedules
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Scheduler->Job Schedules"
    And I click on JOB with name "EIMAutomatedWorkflowJob" on Job Schedules Page
    Then I assert that Server Name in Job Configuration is "BATCH_1" on Job Schedules Page

    Examples:
      | user  |
      | admin |