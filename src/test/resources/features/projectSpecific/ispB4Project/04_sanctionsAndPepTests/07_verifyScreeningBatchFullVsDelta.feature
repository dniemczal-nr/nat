#clean verify -Dcucumber.filter.tags=@07WLMSP -Dbrowser=chrome -Dapplication.environment=QA4 -Dapplication.hostname=ui-lb.qa4.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspWlmSP
@07WLMSP

Feature: 07 Verify if customer has relevant match against full checks

  Scenario Outline: 07 Verify if customer has relevant match against full checks
    When I fetch the number of reasons for "<customer>" and "<reasonGroup>" and store it
    Then I assert that the number of reasons stored is higher or equal "<expected>"

    Examples:
      | customer            | reasonGroup                                         | expected |
      | NAT_6_3_1_3_P01_SLO | FULL SUBJECT NAME AGAINST WC APPLICABLE SANCTIONS   | 1        |
      | NAT_6_3_1_4_P01_SLO | FULL SUBJECT NAME AND DOBS AGAINST WC APP SANCTIONS | 1        |
      | NAT_6_3_1_4_P02_SLO | FULL SUBJECT NAME AND DOBS AGAINST WC APP SANCTIONS | 1        |

  Scenario Outline: 07 Verify that the customer does not have a match against specific full check
    When I fetch the number of reasons for "<customer>" and "<reasonGroup>" and store it
    Then I assert that the number of reasons stored is equal zero

    Examples:
      | customer            | reasonGroup                                         |
      | NAT_6_3_1_3_N01_SLO | FULL SUBJECT NAME AGAINST WC APPLICABLE SANCTIONS   |
      | NAT_6_3_1_4_N01_SLO | FULL SUBJECT NAME AND DOBS AGAINST WC APP SANCTIONS |
      | NAT_6_3_1_4_N02_SLO | FULL SUBJECT NAME AND DOBS AGAINST WC APP SANCTIONS |
