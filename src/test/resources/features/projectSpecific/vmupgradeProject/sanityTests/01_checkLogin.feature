#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=
#snb_qa1 -Dcucumber.filter.tags=@SNBv8_NetRevealLoginWithSanity

@VMUv8_NetRevealLoginWithSanity
@jc_testing

Feature: NetReveal login permission procedure tests per user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and logout test for user: "<user>"
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    @jc_testing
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
      | test_lpe_mgr              |
      | test_lpe_risksysmgr       |
      | test_lpe_snrinv           |
      | test_lpe_supr             |
      # The following accounts exists on QA but they are disabled. Will leave them commented.
      #| tfinvestigator            |
      #| tfseniorinvestigator      |
      #| tfsupervisor              |
      #| wlmadministrator          |
      #| wlminvestigator           |
      #| wlmsupervisor             |
      #| wlmvalidation             |
