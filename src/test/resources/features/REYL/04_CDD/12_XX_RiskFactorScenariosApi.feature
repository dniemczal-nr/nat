@REYL_CDD
@ISPREYLGEP-XX
  @ignore
Feature: 12 CDD - XX - Risk factor scenarios via onboarding API (REYL)
  Tests cover:
  - Onboarding API ingestion of dedicated CDD test customers
  - Verification of single risk-factor contribution per example via DB
  - Randomized customer id (max 32 chars), one customer per example

  ###########################################################################
  # PEP RISK FACTOR (API)
  ###########################################################################

  @TC-PEP-API
  Scenario Outline: PEP risk factor contributions are calculated as expected via API
    Given I build and store customer msg "<templateKey>"
    When I send the message to kafka ""
    Then I verify the following CDD risk-factor contribution is present for this customer within 1 minute:
      | riskFactorName           | expectedContribution |
      | PEP Ingested Status Risk | <pepContribution>    |

    Examples:
      | templateKey               | pepContribution |
      | data_payload_example.xml  | 55000           |
      | data_payload_example.xml  | 55000           |
