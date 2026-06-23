#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-13 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# [Base Platform] Create user roles, https://netreveal.atlassian.net/browse/ISPREYLGEP-13
@REYL_BASE_PLATFORM
Feature: Test the roles configuration

  Background:
    Given I open NetReveal Environment

  @ISPREYLGEP-13
  @TC-053
  Scenario: Roles verification
    Then I verify the roles configured
      | Role Name               |
      | CC KYC Switzerland      |
      | CC KYC Dubai            |
      | AFC Analyst Switzerland |
      | AFC Analyst Dubai       |
      | AFC Manager Switzerland |
      | AFC Manager Dubai       |
      | KYC QA Switzerland      |
      | KYC QA Dubai            |
      | CC KYC Switzerland      |
      | CC KYC Dubai            |
      | AFC Analyst Switzerland |
      | AFC Analyst Dubai       |
      | AFC Manager Switzerland |
      | AFC Manager Dubai       |
      | HR Switzerland          |
      | HR Dubai                |
      | Procurement Switzerland |
      | Procurement Dubai       |
      | AFC Governance          |

  @ISPREYLGEP-17
  @TC-054
  Scenario: IT Administrator role verification
    Then I verify the roles configured
      | Role Name        |
      | IT Administrator |
