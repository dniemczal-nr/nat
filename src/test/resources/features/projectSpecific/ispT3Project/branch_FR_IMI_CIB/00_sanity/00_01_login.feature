#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ISPT3_branch_FR_IMI_CIB_00_sanity
@ISPT3_branch_FR_IMI_CIB_00_sanity_01

Feature: 00 Sanity - 01 - Login

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if a given user can sign in to netreveal
    When I log into NetReveal as "<user>"
    And I assert that Home header is available
    Then I am logging out
    And I assert that I am on the NetReveal LoginPage

    Examples:
      | user  |
      | admin |