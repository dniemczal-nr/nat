#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=
#vm_qa28 -Dcucumber.filter.tags=@jc_testing

@jc_testing
@wlm_regression

Feature: [VMNRUPGRX-3266] VM WLM Adhoc Lookup Screening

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