#mvn clean verify -Dtags="@SanityTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SanityTest
@NetReveal
@NetRevealIsp
@NetRevealSanity

Feature: NetReveal sanity tests per user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for NetReveal Login and Logout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I am logging out
    Then I am on the NetReveal LoginPage

    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | aml_governance                 |
      | reviewer                       |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |
      | aml_governance2                |
      | group_delegate                 |
      | quality_assurance              |