#mvn clean verify -DjiraURL=https://engineering/jira/projects/ISPSYD -DjiraUsername=maciej.turon -DjiraPassword=JW1GHOi2222222 -DresultVersion="Version 2.14.8" -Dtags="@Sanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealIsp
@Sanity


@TestCaseId:ISPSYD-722
Feature: NetReveal login permission procedure tests per user

  Background:
    Given I open NetReveal Environment

  @LoginPermissionPerUserISP
  Scenario Outline: A test for NetReveal Login and Logout
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu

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