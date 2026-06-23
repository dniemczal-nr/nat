#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-71 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# [Base Platform] Align domains, https://netreveal.atlassian.net/browse/ISPREYLGEP-71
@ISPREYLGEP-71
@REYL_BASE_PLATFORM
Feature: Test the domains configuration

  Background:
    Given I open NetReveal Environment

  @TC-079
  Scenario: Orgunit verification
    Then I verify the domains configured
      | Domain Name               |
      | Top Level                 |
      | CDD                       |
      | CDD - Customer Acceptance |
      | CDD - ODD                 |
      | WLM                       |
      | Sanctions & PEP           |

  @TC-080
  Scenario: I verify the domain hierarchy
    When I read the domain hierarchy
    Then I verify the domain hierarchy contains
      | child name                   | child code | parent name | parent code |
      | Top Level                    | Top Level  |             |             |
      | CDD                          | CDD_TL     | Top Level   | Top Level   |
      | WLM                          | WLM        | Top Level   | Top Level   |
      | CDD - Customer Acceptance    | CDD        | CDD         | CDD_TL      |
      | CDD - ODD                    | ODD        | CDD         | CDD_TL      |
      | CDD - Automated Alert Triage | CDDAAT     | CDD         | CDD_TL      |
      | Sanctions & PEP              | WLM_PEP    | WLM         | WLM         |
      | Transaction Filtering        | WLM_TRA    | WLM         | WLM         |