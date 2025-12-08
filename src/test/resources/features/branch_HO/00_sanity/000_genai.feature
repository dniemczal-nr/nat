#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_00_sanity_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@genai_verification

Feature: 00 Sanity - 01 - Login

  Background:
    Given I open NetReveal Environment

    @genai_verification
  Scenario: Check if a given user can sign in to netreveal
    When I log into NetReveal as "admin"
    Then Try adding note using genai
      