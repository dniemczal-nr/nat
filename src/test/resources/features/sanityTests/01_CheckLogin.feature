#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin

Feature: NetReveal login permission procedure tests per user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for NetReveal Login and Logout
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user                        |
      | admin                       |
      | test_master_1l_investigator |
      | test_master_2l_compliance   |
      | test_fcrs_superadmin        |
      | test_fcrs_admin             |
      | test_fcrs_techteam          |
      | test_fcrs_supportteam       |
      | test_master_adhoc_lookup    |