#mvn clean verify -Dtags="@73" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@73
@NetReveal
@SEPA
@Checks
@Indexes
@WLM

Feature: 73 SEPA Checks and Indexes

    @73-2
    @Positive
    @Functional
    @ignore
    @Checks
    @Indexes
    @api
  Scenario Outline: Verify that SEPA message hit <Check> and <Index> on "<Match Data>" data
#    Given SEPA message with id "<Message Id>" was sent and have created an alert within "10" seconds
    Then I assert that SEPA message "<Message Id>" hit "<Check>" check on "<Index>" on "<Match Data>" data

    @EBE000320-2509
    Examples:
      | Message Id                                | Check                                                                  | Index               | Match Data |
      | EBE000320-2625#p4#Concatenated_local#001  | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#Concatenated_local#001  | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p4#Concatenated_local#001  | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#Concatenated_local#001  | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p4#Concatenated_local#001  | Return Reason Additional Information against Local Sanctions Ship IMO  | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#Concatenated_local#001  | Return Reason Additional Information against Local Sanctions Ship IMO  | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p8#Concatenated_local#002  | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p8#Concatenated_local#002  | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p3#Concatenated_local#005  | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#Concatenated_local#005  | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p3#Concatenated_local#005  | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#Concatenated_local#005  | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p3#Concatenated_local#005  | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#Concatenated_local#005  | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p4#Concatenated_global#003 | Remittance Additional Information against Global Sanctions Ship IMO    | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#Concatenated_global#003 | Remittance Additional Information against Global Sanctions Ship IMO    | tss_g_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p4#Concatenated_global#003 | Remittance Creditor Reference against Global Sanctions Ship IMO        | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#Concatenated_global#003 | Remittance Creditor Reference against Global Sanctions Ship IMO        | tss_g_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p4#Concatenated_global#003 | Return Reason Additional Information against Global Sanctions Ship IMO | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#Concatenated_global#003 | Return Reason Additional Information against Global Sanctions Ship IMO | tss_g_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p8#Concatenated_global#004 | Remittance Information Unstructured against Global Sanctions Ship IMO  | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p8#Concatenated_global#004 | Remittance Information Unstructured against Global Sanctions Ship IMO  | tss_g_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p3#Concatenated_global#006 | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#Concatenated_global#006 | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p3#Concatenated_global#006 | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#Concatenated_global#006 | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p3#Concatenated_global#006 | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#Concatenated_global#006 | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p4#blank_space_local#007   | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#blank_space_local#007   | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p4#blank_space_local#007   | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 8518780    |
      | EBE000320-2625#p4#blank_space_local#007   | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#blank_space_local#007   | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p4#blank_space_local#007   | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 8518780    |
      | EBE000320-2625#p4#blank_space_local#007   | Return Reason Additional Information against Local Sanctions Ship IMO  | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#blank_space_local#007   | Return Reason Additional Information against Local Sanctions Ship IMO  | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p4#blank_space_local#007   | Return Reason Additional Information against Local Sanctions Ship IMO  | tss_l_sanc_ship_imo | 8518780    |
      | EBE000320-2625#p8#blank_space_local#008   | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p8#blank_space_local#008   | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p8#blank_space_local#008   | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 8518780    |
      | EBE000320-2625#p3#blank_space_local#011   | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#blank_space_local#011   | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p3#blank_space_local#011   | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 8518780    |
      | EBE000320-2625#p3#blank_space_local#011   | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#blank_space_local#011   | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p3#blank_space_local#011   | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 8518780    |
      | EBE000320-2625#p3#blank_space_local#011   | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#blank_space_local#011   | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p3#blank_space_local#011   | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 8518780    |
      | EBE000320-2625#p4#blank_space_global#009  | Remittance Additional Information against Global Sanctions Ship IMO    | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#blank_space_global#009  | Remittance Additional Information against Global Sanctions Ship IMO    | tss_g_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p4#blank_space_global#009  | Remittance Additional Information against Global Sanctions Ship IMO    | tss_g_sanc_ship_imo | 9165786    |
      | EBE000320-2625#p4#blank_space_global#009  | Remittance Creditor Reference against Global Sanctions Ship IMO        | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#blank_space_global#009  | Remittance Creditor Reference against Global Sanctions Ship IMO        | tss_g_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p4#blank_space_global#009  | Remittance Creditor Reference against Global Sanctions Ship IMO        | tss_g_sanc_ship_imo | 9165786    |
      | EBE000320-2625#p4#blank_space_global#009  | Return Reason Additional Information against Global Sanctions Ship IMO | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#blank_space_global#009  | Return Reason Additional Information against Global Sanctions Ship IMO | tss_g_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p4#blank_space_global#009  | Return Reason Additional Information against Global Sanctions Ship IMO | tss_g_sanc_ship_imo | 9165786    |
      | EBE000320-2625#p8#blank_space_global#010  | Remittance Information Unstructured against Global Sanctions Ship IMO  | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p8#blank_space_global#010  | Remittance Information Unstructured against Global Sanctions Ship IMO  | tss_g_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p8#blank_space_global#010  | Remittance Information Unstructured against Global Sanctions Ship IMO  | tss_g_sanc_ship_imo | 9165786    |
      | EBE000320-2625#p3#blank_space_global#012  | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#blank_space_global#012  | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p3#blank_space_global#012  | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9165786    |
      | EBE000320-2625#p3#blank_space_global#012  | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#blank_space_global#012  | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p3#blank_space_global#012  | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9165786    |
      | EBE000320-2625#p3#blank_space_global#012  | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#blank_space_global#012  | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p3#blank_space_global#012  | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9165786    |
      | EBE000320-2625#p4#single_local#013        | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#single_local#013        | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#single_local#013        | Return Reason Additional Information against Local Sanctions Ship IMO  | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p8#single_local#014        | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#single_local#017        | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#single_local#017        | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#single_local#017        | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#single_global#015       | Remittance Additional Information against Global Sanctions Ship IMO    | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#single_global#015       | Remittance Creditor Reference against Global Sanctions Ship IMO        | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#single_global#015       | Return Reason Additional Information against Global Sanctions Ship IMO | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p8#single_global#016       | Remittance Information Unstructured against Global Sanctions Ship IMO  | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#single_global#018       | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#single_global#018       | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#single_global#018       | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#Concatenated_local#019  | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#Concatenated_local#019  | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p4#Concatenated_local#019  | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#Concatenated_local#019  | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p4#Concatenated_local#019  | Return Reason Additional Information against Local Sanctions Ship IMO  | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#Concatenated_local#019  | Return Reason Additional Information against Local Sanctions Ship IMO  | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p8#Concatenated_local#020  | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p8#Concatenated_local#020  | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p3#Concatenated_local#023  | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#Concatenated_local#023  | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p3#Concatenated_local#023  | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#Concatenated_local#023  | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p3#Concatenated_local#023  | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#Concatenated_local#023  | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p4#Concatenated_global#021 | Remittance Additional Information against Global Sanctions Ship IMO    | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#Concatenated_global#021 | Remittance Additional Information against Global Sanctions Ship IMO    | tss_g_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p4#Concatenated_global#021 | Remittance Creditor Reference against Global Sanctions Ship IMO        | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#Concatenated_global#021 | Remittance Creditor Reference against Global Sanctions Ship IMO        | tss_g_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p4#Concatenated_global#021 | Return Reason Additional Information against Global Sanctions Ship IMO | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#Concatenated_global#021 | Return Reason Additional Information against Global Sanctions Ship IMO | tss_g_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p8#Concatenated_global#022 | Remittance Information Unstructured against Global Sanctions Ship IMO  | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p8#Concatenated_global#022 | Remittance Information Unstructured against Global Sanctions Ship IMO  | tss_g_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p3#Concatenated_global#024 | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#Concatenated_global#024 | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p3#Concatenated_global#024 | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#Concatenated_global#024 | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p3#Concatenated_global#024 | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#Concatenated_global#024 | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9010723    |
      | EBE000320-2625#p4#blank_space_local#025   | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#blank_space_local#025   | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 8518780    |
      | EBE000320-2625#p4#blank_space_local#025   | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#blank_space_local#025   | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 8518780    |
      | EBE000320-2625#p4#blank_space_local#025   | Return Reason Additional Information against Local Sanctions Ship IMO  | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p4#blank_space_local#025   | Return Reason Additional Information against Local Sanctions Ship IMO  | tss_l_sanc_ship_imo | 8518780    |
      | EBE000320-2625#p8#blank_space_local#026   | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p8#blank_space_local#026   | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 8518780    |
      | EBE000320-2625#p3#blank_space_local#029   | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#blank_space_local#029   | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 8518780    |
      | EBE000320-2625#p3#blank_space_local#029   | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#blank_space_local#029   | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9900001    |
      | EBE000320-2625#p3#blank_space_local#029   | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9191773    |
      | EBE000320-2625#p3#blank_space_local#029   | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 8518780    |
      | EBE000320-2625#p4#blank_space_global#027  | Remittance Additional Information against Global Sanctions Ship IMO    | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#blank_space_global#027  | Remittance Additional Information against Global Sanctions Ship IMO    | tss_g_sanc_ship_imo | 9165786    |
      | EBE000320-2625#p4#blank_space_global#027  | Remittance Creditor Reference against Global Sanctions Ship IMO        | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#blank_space_global#027  | Remittance Creditor Reference against Global Sanctions Ship IMO        | tss_g_sanc_ship_imo | 9165786    |
      | EBE000320-2625#p4#blank_space_global#027  | Return Reason Additional Information against Global Sanctions Ship IMO | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p4#blank_space_global#027  | Return Reason Additional Information against Global Sanctions Ship IMO | tss_g_sanc_ship_imo | 9165786    |
      | EBE000320-2625#p8#blank_space_global#028  | Remittance Information Unstructured against Global Sanctions Ship IMO  | tss_g_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p8#blank_space_global#028  | Remittance Information Unstructured against Global Sanctions Ship IMO  | tss_g_sanc_ship_imo | 9165786    |
      | EBE000320-2625#p3#blank_space_global#030  | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#blank_space_global#030  | Remittance Additional Information against Local Sanctions Ship IMO     | tss_l_sanc_ship_imo | 9165786    |
      | EBE000320-2625#p3#blank_space_global#030  | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#blank_space_global#030  | Remittance Creditor Reference against Local Sanctions Ship IMO         | tss_l_sanc_ship_imo | 9165786    |
      | EBE000320-2625#p3#blank_space_global#030  | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 7406784    |
      | EBE000320-2625#p3#blank_space_global#030  | Remittance Information Unstructured against Local Sanctions Ship IMO   | tss_l_sanc_ship_imo | 9165786    |