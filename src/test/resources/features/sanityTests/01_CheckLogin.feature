#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity

Feature: NetReveal login permission procedure tests per user

  Background:
    Given I open NetReveal Environment

  @NetRevealLogin
  Scenario Outline: A test for NetReveal Login and Logout
    When I log into NetReveal as "<user>"
    And I am on Main Menu

    Examples:
      | user                        |
      | admin                       |
      | test_master_1l_investigator |
      | test_master_2l_compliance   |
      | test_fcrs_supperadmin       |
      | test_fcrs_admin             |
      | test_fcrs_techteam          |
      | test_fcrs_supportteam       |
      | test_master_adhoc_lookup    |