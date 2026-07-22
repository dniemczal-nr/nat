@BP @Positive_Scenario @JIRA-VSAML-506 @Visa_Regression_Small

Feature: Base platform - Domains configuration

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if the specific domain is configured
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Domains"
    Then I open the expected "<Domain>"
    And I check for presence of the following domain with its parent on edit domain screen
      | <ParentDomain> | <Domain> | <Code> |

    Examples:
      | Domain                         | ParentDomain | Code                     |
      | Top Level                      | -            | Top Level                |
      | AML                            | Top Level    | AML                      |
      | AML - Suspicious Activity      | AML          | SUSPICIOUS_ACTIVITY      |
      | AML - Suspicious Activity B2BC | AML          | SUSPICIOUS_ACTIVITY_B2BC |
      | AML - Suspicious Activity VPL  | AML          | SUSPICIOUS_ACTIVITY_VPL  |
      | AML - Suspicious Activity CC   | AML          | SUSPICIOUS_ACTIVITY_CC   |
      #| CDD - Customer Acceptance      | Top Level    | CDD_TL                   |
      #| CDD - Customer Acceptance      | CDD          | CDD                      |
      | CDD - ODD                      | CDD          | ODD                      |
      | CDD - Customer Acceptance B2BC | CDD          | CDD_B2BC                 |
      | CDD - Customer Acceptance VPL  | CDD          | CDD_VPL                  |
      | CDD - Customer Acceptance CC   | CDD          | CDD_CC                   |
      | WLM                            | Top Level    | WLM                      |
      | Sanctions & PEP                | WLM          | WLM_PEP                  |
      | Transaction Filtering          | WLM          | WLM_TRA                  |
      | Fraud                          | Top Level    | FRAUD                    |
      | Fraud - Payment                | Fraud        | EPF                      |
      | Fraud - Payment B2BC           | Fraud        | PF_B2BC                  |
      | Fraud - Payment VPL            | Fraud        | PF_VPL                   |
      | Fraud - Payment CC             | Fraud        | PF_CC                    |

  @Visa_Regression @Visa_Smoke
  Scenario Outline: Check if the specific domain is configured
    When I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Domains"
    Then I open the expected "<Domain>"
    And I check for presence of the following domain with its parent on edit domain screen
      | <ParentDomain> | <Domain> | <Code> |

    Examples:
      | Domain                | ParentDomain | Code    |
      | WLM                   | Top Level    | WLM     |
      | Sanctions & PEP       | WLM          | WLM_PEP |
      | Transaction Filtering | WLM          | WLM_TRA |
      | Fraud                 | Top Level    | FRAUD   |
      | Fraud - Payment       | Fraud        | EPF     |
      | Fraud - Payment B2BC  | Fraud        | PF_B2BC |
      | Fraud - Payment VPL   | Fraud        | PF_VPL  |
      | Fraud - Payment CC    | Fraud        | PF_CC   |
