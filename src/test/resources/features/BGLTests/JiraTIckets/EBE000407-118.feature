#mvn clean verify -Dtags="@EBE000407-118" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-118

Feature: EBE000407-118
  Description: The GET NEXT functionality at Level 2 does not work correctly.
  It seems that the system favours manual alerts and doing so abandons the logic applied.

  Background:
    Given I open NetReveal Environment

  Scenario: Check GET NEXT button functionality at level 2
    When I log into NetReveal as "L2_Investigator"
    And At Home Page I switch to "New Escalated Alerts L2" tab
