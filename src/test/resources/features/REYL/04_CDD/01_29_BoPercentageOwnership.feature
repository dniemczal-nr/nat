#mvn clean verify -Dcucumber.filter.tags=@REYL_CDD -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_CDD

@ISPREYLGEP-29
Feature: 02 Bo Percentage Ownership tests

  Background:
    Given I open NetReveal Environment
    Given CDD risk-factor scenarios are ready for testing

  @TC-007
  Scenario: I verify the customer link types relevant for KYC
    When I verify that the following customer link types are present in lookup table
      | name                                              | range_min | range_max |
      | Account Holder                                    | 0         | 100       |
      | Account holfer (no sub-type)                      | 0         | 100       |
      | Co-Account Holder                                 | 0         | 100       |
      | Beneficial Owner                                  | 0         | 100       |
      | Controlling Person K                              | 0         | 100       |
      | Policy Insurance holder                           | 0         | 100       |
      | Beneficiary                                       | 0         | 100       |
      | Premium Payer                                     | 0         | 100       |
      | Settlor/Founder                                   | 0         | 100       |
      | Investisseur/Investor                             | 0         | 100       |
      | Policy insurance holder & Premium Payer           | 0         | 100       |
      | Beneficiary owner (no sub-type)                   | 0         | 100       |
      | Power of attorney                                 | 0         | 100       |
      | Power of Attorney Limited to Management of Assets | 0         | 100       |
      | Authorised signatory - Operational                | 0         | 100       |
      | Curator                                           | 0         | 100       |
      | Executor of a will                                | 0         | 100       |
      | Liquidator                                        | 0         | 100       |
      | Legal representative                              | 0         | 100       |
      | Power of Administration                           | 0         | 100       |
      | Foundation                                        | 0         | 100       |
      | Trustee                                           | 0         | 100       |
      | Protector                                         | 0         | 100       |
      | Settlor                                           | 0         | 100       |
      | Investor                                          | 0         | 100       |

    ########### FUNCTIONAL TEST CASES ############
  # The order in description matches CCL file order and is based on the following logic:
  # CUSTOMERS IN SCOPE: C3, C6, C7, C9, C11, C13, C15, C17
  # CUSTOMERS OUT OF SCOPE: C1, C2, C4, C5, C8, C10, C12, C14, C16, C18
  # P1 C1 not in scope, C2 not in scope, Link type Investor, 100% ownership -> not in scope
  # P2 C3 in scope, C4 not in scope, Link type Investor, 100% ownership > both in scope
  # P3 C5 not in scope, C6 in scope, Link type Investor, 100% ownership > Only C6 in scope
  # P2A C7 in scope, C8 not in scope, Link type Dementor, 100% ownership, invalid link type -> only C7 in scope
  # P2B C9 in scope, C10 not in scope, Link type Investor, 0% ownership -> both in scope as range 0-100% includes 0%
  # P2C C11 in scope, C12 not in scope, Link type Investor, 100% ownership -> both in scope as range 0-100% includes 100%, it's a duplicate of P2
  # P2D C13 in scope, C14 not in scope, Link type Investor, -1% ownership -> Only C13 in scope as range 0-100% does not include -1%
  # P2E C15 in scope, C16 not in scope, Link type Investor, 101% ownership -> Only C15 in scope as range 0-100% does not include 101%
  # P2F C17 in scope, C18 not in scope, Link type Investor, 100% ownership, to_timestamp different than default -> Only C15 in scope as relationship terminated

  @TC-008
  Scenario Outline: I verify that the given customers with "<linkType>" are visible in the inScope view
    Given I stop odd processing
    When I insert a customer customer link with given type and percentage ownership
      | customer1   | customer2   | linkType   | percentageOwnership   | toTimestamp   |
      | <customer1> | <customer2> | <linkType> | <percentageOwnership> | <toTimestamp> |
    Then I verify that the customers are visible in the inScope view
      | <inScopeCustomer1> |
      | <inScopeCustomer2> |
    Then I start odd processing
    And I wait for the scoring to finish
    And I verify that the worst connected party risk contribution is propagated
      | checkName          | expectedContribution       | expectedInfo              | propagationRequired   |
      | <propagationCheck> | <expectedPropagationValue> | <expectedPropagationInfo> | <propagationRequired> |

    Examples:
      | customer1         | customer2         | linkType | percentageOwnership | inScopeCustomer1 | inScopeCustomer2 | toTimestamp    | propagationCheck           | expectedPropagationValue | expectedPropagationInfo                               | propagationRequired | Purpose                                     |
      | CUSTOMER_01_29_C1 | CUSTOMER_01_29_M1 | Investor | 100                 | FALSE            | TRUE             | 99991231000000 | Worst Connected Party Risk | 0                        | Connected Party with the highest risk: (<customer1>). | TRUE                | Spec-compliant direction, relevant link     |
      | CUSTOMER_01_29_C2 | CUSTOMER_01_29_M2 | Dementor | 100                 | FALSE            | TRUE             | 99991231000000 | Worst Connected Party Risk | 0                        | Connected Party with the highest risk: (<customer1>). | FALSE               | Spec-compliant direction, non-relevant link |
      | CUSTOMER_01_29_M3 | CUSTOMER_01_29_C3 | Investor | 100                 | FALSE            | TRUE             | 99991231000000 | Worst Connected Party Risk | 0                        | Connected Party with the highest risk: (<customer1>). | FALSE               | Reverse direction, relevant link            |
      | CUSTOMER_01_29_M4 | CUSTOMER_01_29_C4 | Dementor | 100                 | FALSE            | TRUE             | 99991231000000 | Worst Connected Party Risk | 0                        | Connected Party with the highest risk: (<customer1>). | FALSE               | Reverse direction, non-relevant link        |
