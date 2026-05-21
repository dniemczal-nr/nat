#mvn clean verify -Dcucumber.filter.tags=@REYL_SMOKE_03 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_SMOKE
@REYL_SMOKE_03
@TC-003

Feature: 01 Smoke - 03 - User login verification

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify user "<user>" can log in and log out
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user  |
      | admin |

  Scenario Outline: Verify user with invalid credentials cannot log in
    When I can not log into application by login: "<login>" and password: "<password>"
    Then I am on login page

    Examples:
      | login                | password          |
      | invalid_reyl_user_01 | invalidPass#123   |
      | admin                | invalidAdmin#123  |
      | login                | password         |
      | invalid_reyl_user_01 | invalidPass#123  |
      | admin                | invalidAdmin#123 |
