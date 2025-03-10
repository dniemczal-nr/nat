#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=


@release_c2.7.0.0

Feature: VMNRUPGRX-4745555 - NetReveal login permission procedure tests per user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and logout test for user: "<user>"
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    @VMUv8_Sanity
    Examples:
      | user  |
      | admin |

    @VMUv8_NetRevealLogin
    Examples:
      | user                      |
      | test_live_fraudtech       |
      | test_live_inv             |
      | test_live_mgr             |
      | test_live_risksysmgr      |
      | test_live_snrinv          |
      | test_live_supr            |
      | test_lpe_fraudtech        |
      | test_lpe_inv              |
