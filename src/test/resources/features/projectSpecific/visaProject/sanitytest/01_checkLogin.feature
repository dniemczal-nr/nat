#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@Visa_Sanity
@Visa_Login
Feature: NetReveal login permission procedure tests per user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and logout test for user: "<user>"
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user  |
      | admin |

    Examples:
      | user                  |
      | test_admin_wfa_all_01 |
      | test_admin_wfa_all_02 |
      | test_admin_wfa_all    |
      | test_admin_wfa_none   |