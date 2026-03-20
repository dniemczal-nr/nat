#mvn clean verify -Dtags="@89" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@NetReveal
@89

Feature: 89 Verify that match data is displayed correctly in the All Matches Section and alert is in correct status

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @89-1
    @Sanity89-1
    @Sanity
    @Positive
    @Sanity95
    @Sanity95_WLM
  Scenario Outline: 89 Verify that match data is displayed correctly in the All Matches Section and alert is in correct status
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Message ID             | <Msg Id>               |
      | Type/Sub-Type          | Filtering Transactions |
      | Data Source            | SWIFT_MX               |
      | Alert Source           | Real Time              |
      | Created Between (From) | 01/01/2025             |
      | Active/Inactive        | <Active/Inactive>      |
      | Status                 | <Status>               |
    And I open first alert from search results list on All Alerts screen
    And I maximize All Matches section on WLM SEPA Alert Details screen
    Then I see a match in All Matches section with Check Name "<Check Name>" that Match Data column contains "<Match Data>" on Alert Details screen
    And I see a match in All Matches section with Check Name "<Check Name>" that Match Exclusion column equals "<Match Exclusion>" on Alert Details screen
    And I see a match in All Matches section with Check Name "<Check Name>" that Score column equals "<Score>" on Alert Details screen
    And I see a match in All Matches section with Check Name "<Check Name>" that Match Reason column equals "<Match Reason>" on Alert Details screen

    And I am on Main Menu
    And I log out
    Examples:
      | Active/Inactive | Status      | Msg Id                                         | Match Data                                                                                       | Score | Check Name                                                             | Match Exclusion | Match Reason             |
      | Active          | L1 New      | pacs.008.001.08#TC1_IND                        | header_instructed_reimb_agent_country = IQ Restrictive Exact Match IQ                            | 100%  | Header Instructed Reimb Agent Country against Location ISO             | N               | tss_sanc_loc_n_iso       |
      #      | Active          | L1 New      | pacs.008.001.08#TC1_IND                        | debtor_name = MohammadNaim Concatenated Free Text Match >= 87% Mohammad Naim                     | 99%   | Debtor Name against Global Sanctions Individual Name                   | Y               | tss_g_sanc_ind_alt_low   |
      #      | Active          | L1 New      | pacs.008.001.08#TC2.1_tss_g_sanc_ind_name_high | header_instructed_reimb_agent_country = IQ Restrictive Exact Match IQ                            | 100%  | Header Instructed Reimb Agent Country against Location ISO             | N               | tss_sanc_loc_n_iso       |
      #      | Active          | L1 New      | pacs.008.001.08#TC2.1_tss_g_sanc_ind_name_high | creditor_name = Abdul Mansoor Concatenated Free Text Match >= 99% Abdul Mansoor                  | 100%  | Creditor Name against Global Sanctions Individual Name                 | Y               | tss_g_sanc_ind_name_high |
      #      | Active          | L1 New      | pacs.008.001.08#TC2.1_tss_g_sanc_ind_name_high | debtor_name = Abdul Mansoor Concatenated Free Text Match >= 99% Abdul Mansoor                    | 100%  | Debtor Name against Global Sanctions Individual Name                   | Y               | tss_g_sanc_ind_name_high       |
      #      | Active          | L1 New      | pacs.008.001.08#TC3.1_IND                      | debtor_name = Mohammad Naim Concatenated Free Text Match >= 87% Mohammad Naim                    | 100%  | Debtor Name against Global Sanctions Individual Name                   | N               | tss_g_sanc_ind_alt_low   |
      #      | Active          | L1 New      | pacs.008.001.08#TC3.1_IND                      | header_instructed_reimb_agent_country = IQ Restrictive Exact Match IQ                            | 100%  | Header Instructed Reimb Agent Country against Location ISO             | N               | tss_sanc_loc_n_iso       |
      #      | Inactive        | L1 Released | pacs.008.001.08#TC4                            | debtor_name = MohammadNaim Concatenated Free Text Match >= 87% Mohammad Naim                     | 99%   | Debtor Name against Global Sanctions Individual Name                   | Y               | tss_g_sanc_ind_alt_low   |
      #      | Inactive        | L1 Released | pacs.008.001.08#TC4                            | remittance_information_unstructured = MiamiPride Concatenated Free Text Match >= 85% Miami Pride | 99%   | Remittance Information Unstructured against Global Sanctions Ship Name | Y               | tss_g_sanc_ship_name     |


