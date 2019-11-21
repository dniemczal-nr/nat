#mvn clean verify -Dtags="@AXAGC-51" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxa
@P1
@NoWLM
@Cdd

Feature: CDD Shared Lists Access

  Background:
    Given I open NetReveal Environment

  @FromAXAWithLove
  @FistfulOfCommits
  @TESTAUTOAI-286
  @AXAGC-51
  Scenario Outline: CDD Shared Lists Access - no org unit filtering (AXA GC)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Shared List Management"
    And I open production Configuration on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that ORGUNIT_CODE is restricted to one specific ORGUNIT on CDD Configuration details page
    And I am on Main Menu
    And I am logging out
    Examples:
      | List        |
      | CountryRisk |