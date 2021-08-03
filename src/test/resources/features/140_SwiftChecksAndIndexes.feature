#mvn clean verify -Dtags="@140-1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@140
@NetReveal
@SWIFT
@Checks
@Indexes
@WLM

Feature: 140 SWIFT Checks and Indexes

  @140-1
    @Positive
    @Functional
    @ignore
    @P2
    @Checks
    @Indexes
    @api
  Scenario Outline: Verify that SWIFT message hit <Check> and <Index> on "<Match Data>" data
    Then I assert that SWIFT message "<Message Id>" hit "<Check>" check on "<Index>" on "<Match Data>" data

    Examples:
      | Message Id                    | Check                                          | Index               | Match Data                     |
      | SWIFT_RT_L3-AI_1-SANC_NO_01#1 | 59_na against Global Sanctions Individual Name | tss_g_sanc_ind_name | Francesco Bidognetti           |
      | TEST#SWIFT#1                  | 59_na against Global Sanctions Entity Name     | tss_g_sanc_ent_name | Swiss Management Services Sarl |