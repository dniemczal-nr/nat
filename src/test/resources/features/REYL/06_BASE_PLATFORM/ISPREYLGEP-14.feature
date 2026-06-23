#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-14 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# [Base Platform] Create user groups, https://netreveal.atlassian.net/browse/ISPREYLGEP-14
@REYL_BASE_PLATFORM
Feature: Test the user groups configuration

  Background:
    Given I open NetReveal Environment

  @ISPREYLGEP-14
  @TC-055
  Scenario: Verify existence of required user groups
    Then I verify the following user groups exist
      | Group                         |
      | CDD CC Switzerland            |
      | CDD CC Dubai                  |
      | CDD AFC Analyst Switzerland   |
      | CDD AFC Analyst Dubai         |
      | CDD AFC Manager Switzerland   |
      | CDD AFC Manager Dubai         |
      | CDD QA Switzerland            |
      | CDD QA Dubai                  |
      | WLM CC Switzerland            |
      | WLM CC Dubai                  |
      | WLM AFC Analyst Switzerland   |
      | WLM AFC Analyst Dubai         |
      | WLM AFC Manager Switzerland   |
      | WLM AFC Manager Dubai         |
      | WLM HR Switzerland            |
      | WLM HR Dubai                  |
      | WLM Procurement Switzerland   |
      | WLM Procurement Dubai         |
      | AFC Governance                |
      | Mail Central File Switzerland |
      | Mail Central File Dubai       |

  @ISPREYLGEP-14
  @ISPREYLGEP-72
  @TC-056
  Scenario: Verify user groups configuration
    Then I verify the user groups configuration
      | Group                         | Role                    | Domain    | Organization Unit | Email |
      | CDD CC Switzerland            | CC KYC Switzerland      | CDD       | Switzerland       |       |
      | CDD CC Dubai                  | CC KYC Dubai            | CDD       | Dubai             |       |
      | CDD AFC Analyst Switzerland   | AFC Analyst Switzerland | CDD       | Switzerland       |       |
      | CDD AFC Analyst Dubai         | AFC Analyst Dubai       | CDD       | Dubai             |       |
      | CDD AFC Manager Switzerland   | AFC Manager Switzerland | CDD       | Switzerland       |       |
      | CDD AFC Manager Dubai         | AFC Manager Dubai       | CDD       | Dubai             |       |
      | CDD QA Switzerland            | KYC QA Switzerland      | CDD       | Switzerland       |       |
      | CDD QA Dubai                  | KYC QA Dubai            | CDD       | Dubai             |       |
      | WLM CC Switzerland            | CC KYC Switzerland      | WLM       | Switzerland       |       |
      | WLM CC Dubai                  | CC KYC Dubai            | WLM       | Dubai             |       |
      | WLM AFC Analyst Switzerland   | AFC Analyst Switzerland | WLM       | Switzerland       |       |
      | WLM AFC Analyst Dubai         | AFC Analyst Dubai       | WLM       | Dubai             |       |
      | WLM AFC Manager Switzerland   | AFC Manager Switzerland | WLM       | Switzerland       |       |
      | WLM AFC Manager Dubai         | AFC Manager Dubai       | WLM       | Dubai             |       |
      | WLM HR Switzerland            | HR Switzerland          | WLM       | HR Swiss          |       |
      | WLM HR Dubai                  | HR Dubai                | WLM       | HR Dubai          |       |
      | WLM Procurement Switzerland   | Procurement Switzerland | WLM       | Procurement Swiss |       |
      | WLM Procurement Dubai         | Procurement Dubai       | WLM       | Procurement Dubai |       |
      | AFC Governance                | AFC Governance          | Top Level | Swiss             |       |
      | AFC Governance                | AFC Governance          | Top Level | Dubai             |       |
      | Mail Central File Switzerland |                         |           |                   |       |
      | Mail Central File Dubai       |                         |           |                   |       |

  @ISPREYLGEP-18
  @TC-057
  Scenario: Verify existence of required user groups
    Then I verify the following user groups exist
      | Group            |
      | IT Administrator |

  @ISPREYLGEP-18
  @TC-058
  Scenario: Verify user groups configuration
    Then I verify the user groups configuration
      | Group            | Role             | Domain    | Organization Unit | Email |
      | IT Administrator | IT Administrator | Top Level | Group             |       |
