#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=
#snb_qa1 -Dcucumber.filter.tags=@SNBv8_NetRevealLoginWithSanity

@SNBv8_1620_C1DeliveryDefects
@SNBv8_AddNumberACsFieldToAlertingSubjectsScreen


Feature: Add Number A/Cs field to Alerting Subjects Screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and logout test for user: "<user>"
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage

    @SNBv8_Sanity
    Examples:
      | user  |
      | admin |
