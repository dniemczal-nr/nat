#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@NetRevealLogin
@OOTB_Sanity
@AbSanity
@AbLogin

Feature: 01 NetReveal login permission procedure tests per user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and logout test for user: "<user>"
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    Examples:
      | user                         |
      | admin                        |
      | isp_alexbankcb_l1_analyst    |
      | isp_alexbankcb_l2_analyst    |
      | isp_alexbankcb_l1_supervisor |
      | isp_alexbankcb_l2_supervisor |
      | isp_alexbankmt_l1_analyst    |
      | isp_alexbankmt_l2_analyst    |
      | isp_alexbankmt_l1_supervisor |
      | isp_alexbankmt_l2_supervisor |
      | isp_alexbankem_l1_analyst    |
      | isp_alexbankem_l2_analyst    |
      | isp_alexbankem_l1_supervisor |
      | isp_alexbankem_l2_supervisor |