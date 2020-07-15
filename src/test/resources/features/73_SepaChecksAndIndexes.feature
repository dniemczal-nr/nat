#mvn clean verify -Dtags="@73" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@73
@NetReveal
@SEPA
@Checks
@Indexes
@WLM

Feature: 73 SEPA Checks and Indexes

  @73-1
  @Positive
  @Functional
  @ignore
  @P2
  Scenario Outline: Verify that SEPA message hit <Check> and <Index>
    Given SEPA message with id "<Message Id>" was send and have create an alert
    Then I assert that SEPA message "<Message Id>" hit "<Check>" check on "<Index>" index

    Examples:
      | Message Id                      | Check                                      | Index                 |
      | 321-CdtrAcct-tss_g_fraud_bban#1 | Creditor Account against Global Fraud BBAN | tss_global_fraud_bban |


