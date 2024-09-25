#mvn clean verify -Dcucumber.filter.tags="@MBv9-84_RecreateMetroV7Rules" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MBv9-84_RecreateMetroV7Rules

Feature: Recreate Metro v7 WLM TF rules in Version 9

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and logout test for user: "<user>"
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    @OOTB_Sanity
    Examples:
      | user  |
      | admin |