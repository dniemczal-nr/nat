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
      | user                  |
      | admin                 |
#      | test_b2bc_aml_a_01    |
#      | test_b2bc_aml_cbac_01 |
#      | test_b2bc_aml_cbam_01 |
#      | test_b2bc_aml_co_01   |
#      | test_b2bc_aml_m_01    |
#      | test_b2bc_aml_qa_01   |
#      | test_b2bc_aml_ro_01   |
      | test_b2bc_cba_01      |
      | test_b2bc_qa_01       |
      | test_b2bc_ro_01       |
      | test_b2bc_sa_01       |
      | test_b2bc_sa_02       |
      | test_b2bc_sm_01       |
      | test_b2bc_sm_02       |
      | test_vpl_ba_01        |
      | test_vpl_cba_01       |
      | test_vpl_qa_01        |
      | test_vpl_ro_01        |
      | test_vpl_sa_01        |
      | test_vpl_sa_02        |
      | test_vpl_sm_01        |
      | test_vpl_sm_02        |