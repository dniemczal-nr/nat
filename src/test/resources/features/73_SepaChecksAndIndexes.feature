#mvn clean verify -Dtags=@73 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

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
  @Checks
  @Indexes
  @api
  Scenario Outline: Verify that SEPA message hit <Check> and <Index>
    Given SEPA message with id "<Message Id>" was sent and have created an alert
    Then I assert that SEPA message "<Message Id>" hit "<Check>" check on "<Index>" index

  @EBE000320-1796
  @EBE000320-1277
  @EBE000320-2246Regression
  @EBE000320-2544Regression
    Examples:
      | Message Id                                                | Check                                                                             | Index                        |
      | 105-CrdtrNm-tss_l_sanc_ind_alias#p4                       | Creditor Name against Local Sanctions Individual Name                             | tss_l_sanc_ind_alias         |
      | 105-CrdtrNm-tss_l_sanc_ind_alias#p4                       | Original Creditor Scheme Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alias         |
      | 107-RemitInfUnstrctrd-tss_l_sanc_ind_alias#p8             | Remittance Information Unstructured against Local Sanctions Individual Name       | tss_l_sanc_ind_alias         |
      | 108-RtrnRsnAddInf-tss_l_sanc_ind_alias_fiil#p4            | Return Reason Additional Information against Local Sanctions Individual Name      | tss_l_sanc_ind_alias_fiil    |
      | 109-UltmtCrdtrAddrssLn-tss_l_sanc_ind_alias_fiil#p8       | Ultimate Creditor Address Line against Local Sanctions Individual Name            | tss_l_sanc_ind_alias_fiil    |
      | 110-UltmtCrdtrCnctDtlsNm-tss_l_sanc_ind_alias_fiil#p8     | Ultimate Creditor Contact Details Name against Local Sanctions Individual Name    | tss_l_sanc_ind_alias_fiil    |
      | 111-RemitInvcrCntctDtlsNm-tss_l_sanc_ind_alias_fiimiil#p4 | Remittance Invoicer Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_alias_fiimiil |
      | 112-DbtrAddrssLn-tss_l_sanc_ind_alias_fil#p4              | Debtor Address Line against Local Sanctions Individual Name                       | tss_l_sanc_ind_alias_fil     |
      | 112-DbtrAddrssLn-tss_l_sanc_ind_alias_fil#p4              | Debtor Name against Local Sanctions Individual Name                               | tss_l_sanc_ind_alias_fil     |
      | 114-CrdtrSchmNm-tss_l_sanc_ind_alias_fimil#p4             | Creditor Scheme Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_alias_fimil   |
      | 115-CrdtrCntctDtlsNm-tss_l_sanc_ind_alias_fl#p4           | Creditor Contact Details Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alias_fl      |
      | 115-CrdtrCntctDtlsNm-tss_l_sanc_ind_alias_fl#p4           | Remittance Creditor Reference against Local Sanctions Individual Name             | tss_l_sanc_ind_alias_fl      |
      | 115-CrdtrCntctDtlsNm-tss_l_sanc_ind_alias_fl#p4           | Return Reason Originator Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alias_fl      |
      | 118-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_alias_fmiil#p4   | Original Creditor Scheme Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_alias_fmiil   |
      | 118-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_alias_fmiil#p4   | Remittance Invoicee Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_alias_fmiil   |
      | 120-RemitInvcrNm-tss_l_sanc_ind_alias_fmil#p4             | Remittance Invoicer Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_alias_fmil    |
      | 121-RtrnRsnOrigAddrssLn-tss_l_sanc_ind_alias_fmil#p4      | Return Reason Originator Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_alias_fmil    |
      | 122-CrdtrAddrssLn-tss_l_sanc_ind_alias_fwl#p4             | Creditor Address Line against Local Sanctions Individual Name                     | tss_l_sanc_ind_alias_fwl     |
      | 122-CrdtrAddrssLn-tss_l_sanc_ind_alias_fwl#p4             | Remittance Additional Information against Local Sanctions Individual Name         | tss_l_sanc_ind_alias_fwl     |
      | 124-UltmtCrdtrNm-tss_l_sanc_ind_alias_fwl#p8              | Ultimate Creditor Name against Local Sanctions Individual Name                    | tss_l_sanc_ind_alias_fwl     |
      | 125-RemitInvcrAddrssLn-tss_l_sanc_alias_miil#p4           | Remittance Invoicer Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_alias_miil    |
      | 126-UlmtDbtrCntctDtlsNm-tss_l_sanc_ind_alias_miil#p8      | Ultimate Debtor Contact Details Name against Local Sanctions Individual Name      | tss_l_sanc_ind_alias_miil    |
      | 127-CrdtrSchmAddrssLn-tss_l_sanc_ind_alias_mil#p4         | Creditor Scheme Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_alias_mil     |
      | 127-CrdtrSchmAddrssLn-tss_l_sanc_ind_alias_mil#p4         | Remittance Invoicee Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_alias_mil     |
      | 129-DbtrCntctDtlsNm-tss_l_sanc_ind_alias_ml#p4            | Debtor Contact Details Name against Local Sanctions Individual Name               | tss_l_sanc_ind_alias_ml      |
      | 130-UltmtDbtrAddrssLn-tss_l_sanc_ind_alias_ml#p8          | Ultimate Debtor Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_alias_ml      |
      | 131-RemitInvcAddrssLn-tss_l_sanc_ind_alias_mwl#p4         | Remittance Invoicee Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_alias_mwl     |
      | 133-CrdtrNm-tss_l_sanc_ind_alt#p4                         | Creditor Name against Local Sanctions Individual Name                             | tss_l_sanc_ind_alt           |
      | 133-CrdtrNm-tss_l_sanc_ind_alt#p4                         | Original Creditor Scheme Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alt           |
      | 135-RemitInfUnstrctrd-tss_l_sanc_ind_alt#p8               | Remittance Information Unstructured against Local Sanctions Individual Name       | tss_l_sanc_ind_alt           |
      | 136-RtrnRsnAddInf-tss_l_sanc_ind_alt_fiil#p4              | Return Reason Additional Information against Local Sanctions Individual Name      | tss_l_sanc_ind_alt_fiil      |
      | 137-UltmtCrdtrAddrssLn-tss_l_sanc_ind_alt_fiil#p8         | Ultimate Creditor Address Line against Local Sanctions Individual Name            | tss_l_sanc_ind_alt_fiil      |
      | 138-UltmtCrdtrCnctDtlsNm-tss_l_sanc_ind_alt_fiil#p8       | Ultimate Creditor Contact Details Name against Local Sanctions Individual Name    | tss_l_sanc_ind_alt_fiil      |
      | 139-DbtrAddrssLn-tss_l_sanc_ind_alt_fiimiil#p4            | Debtor Address Line against Local Sanctions Individual Name                       | tss_l_sanc_ind_alt_fiimiil   |
      | 139-DbtrAddrssLn-tss_l_sanc_ind_alt_fiimiil#p4            | Remittance Invoicer Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_alt_fiimiil   |
      | 13-RemitInfUnstrctrd-tss_l_fraud_iban#p8                  | Remittance Information Unstructured against Local Fraud IBAN                      | tss_l_fraud_iban             |
      | 141-DbtrNm-tss_l_sanc_ind_alt_fil#p4                      | Debtor Name against Local Sanctions Individual Name                               | tss_l_sanc_ind_alt_fil       |
      | 142-CrdtrSchmNm-tss_l_sanc_ind_alt_fimil#p4               | Creditor Scheme Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_alt_fimil     |
      | 143-UltmtDbtrAddrssLn-tss_l_sanc_ind_alt_fimil#p8         | Ultimate Debtor Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_alt_fimil     |
      | 144-CrdtrCntctDtlsNm-tss_l_sanc_ind_alt_fl#p4             | Creditor Contact Details Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alt_fl        |
      | 144-CrdtrCntctDtlsNm-tss_l_sanc_ind_alt_fl#p4             | Remittance Creditor Reference against Local Sanctions Individual Name             | tss_l_sanc_ind_alt_fl        |
      | 144-CrdtrCntctDtlsNm-tss_l_sanc_ind_alt_fl#p4             | Return Reason Originator Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alt_fl        |
      | 147-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_alt_fmiil#p4     | Original Creditor Scheme Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_alt_fmiil     |
      | 147-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_alt_fmiil#p4     | Remittance Invoicee Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_alt_fmiil     |
      | 149-RemitInvcrNm-tss_l_sanc_ind_alt_fmil#p4               | Remittance Invoicer Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_alt_fmil      |
      | 150-RtrnRsnOrigAddrssLn-tss_l_sanc_ind_alt_fmil#p4        | Return Reason Originator Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_alt_fmil      |
      | 151-CrdtrAddrssLn-tss_l_sanc_ind_alt_fwl#p4               | Creditor Address Line against Local Sanctions Individual Name                     | tss_l_sanc_ind_alt_fwl       |
      | 151-CrdtrAddrssLn-tss_l_sanc_ind_alt_fwl#p4               | Remittance Additional Information against Local Sanctions Individual Name         | tss_l_sanc_ind_alt_fwl       |
      | 153-UltmtCrdtrNm-tss_l_sanc_ind_alt_fwl#p8                | Ultimate Creditor Name against Local Sanctions Individual Name                    | tss_l_sanc_ind_alt_fwl       |
      | 154-RemitInvcrAddrssLn-tss_l_sanc_ind_alt_miil#p4         | Remittance Invoicer Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_alt_miil      |
      | 155-UlmtDbtrCntctDtlsNm-tss_l_sanc_ind_alt_miil#p8        | Ultimate Debtor Contact Details Name against Local Sanctions Individual Name      | tss_l_sanc_ind_alt_miil      |
      | 156-CrdtrSchmAddrssLn-tss_l_sanc_ind_alt_mil#p4           | Creditor Scheme Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_alt_mil       |
      | 156-CrdtrSchmAddrssLn-tss_l_sanc_ind_alt_mil#p4           | Remittance Invoicee Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_alt_mil       |
      | 158-DbtrCntctDtlsNm-tss_l_sanc_ind_alt_ml#p4              | Debtor Contact Details Name against Local Sanctions Individual Name               | tss_l_sanc_ind_alt_ml        |
      | 159-RemitInvcAddrssLn-tss_l_sanc_ind_alt_mwl#p4           | Remittance Invoicee Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_alt_mwl       |
      | 132-UltmtDbtrNm-tss_l_sanc_ind_alias_mwl#p8               | Ultimate Debtor Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_alias_mwl     |
      | 15-RemitInfUnstrctrd-tss_l_sanc_aircraft_alias#p8         | Remittance Information Unstructured against Local Sanctions Aircraft Name         | tss_l_sanc_aircraft_alias    |
      | 160-UltmtDbtrNm-tss_l_sanc_ind_alt_mwl#p8                 | Ultimate Debtor Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_alt_mwl       |
#      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Creditor Account against Local Sanctions Individual BBAN                          | tss_l_sanc_ind_bban           |
#      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Debtor Account against Local Sanctions Individual BBAN                            | tss_l_sanc_ind_bban           |
#      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Header Settlement Account against Local Sanctions Individual BBAN                 | tss_l_sanc_ind_bban           |
#      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Original Debtor Account against Local Sanctions Individual BBAN                   | tss_l_sanc_ind_bban           |
#      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Original Settlement Account against Local Sanctions Individual BBAN               | tss_l_sanc_ind_bban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Creditor Account against Local Sanctions Individual IBAN                          | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Debtor Account against Local Sanctions Individual IBAN                            | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Header Settlement Account against Local Sanctions Individual IBAN                 | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Original Debtor Account against Local Sanctions Individual IBAN                   | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Original Settlement Account against Local Sanctions Individual IBAN               | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Remittance Additional Information against Local Sanctions Individual IBAN         | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Remittance Creditor Reference against Local Sanctions Individual IBAN             | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Return Reason Additional Information against Local Sanctions Individual IBAN      | tss_l_sanc_ind_iban           |
      | 16-RtrnRsnAddInf-tss_l_sanc_aircraft_alias#p4             | Return Reason Additional Information against Local Sanctions Aircraft Name        | tss_l_sanc_aircraft_alias    |
#      | 173-RemitInfUnstrctrd-tss_l_sanc_ind_iban#p8               | Remittance Information Unstructured against Local Sanctions Individual IBAN       | tss_l_sanc_ind_iban           |
      | 175-CrdtrNm-tss_l_sanc_ind_maiden#p4                      | Creditor Name against Local Sanctions Individual Name                             | tss_l_sanc_ind_maiden        |
      | 175-CrdtrNm-tss_l_sanc_ind_maiden#p4                      | Remittance Invoicee Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_maiden        |
      | 175-CrdtrNm-tss_l_sanc_ind_maiden#p4                      | Remittance Invoicer Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_maiden        |
#      | 178-OrgnlCrdtrSchmAddrssLn-tss_l_sanc_ind_maiden_fiil      | Original Creditor Scheme Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_maiden_fiil    |
#      | 178-OrgnlCrdtrSchmAddrssLn-tss_l_sanc_ind_maiden_fiil      | Return Reason Originator Name against Local Sanctions Individual Name             | tss_l_sanc_ind_maiden_fiil    |
      | 17-RemitCrdtrRfrnc-tss_l_sanc_aircraft_alt#p4             | Remittance Creditor Reference against Local Sanctions Aircraft Name               | tss_l_sanc_aircraft_alt      |
#      | 180-UltmtCrdtrCntctDtlsNm-tss_l_sanc_ind_maiden_fiil#p8    | Ultimate Creditor Contact Details Name against Local Sanctions Individual Name    | tss_l_sanc_ind_maiden_fiil    |
#      | 181-CrdtrAddrssLn-tss_l_sanc_ind_maiden_fil#p4             | Creditor Address Line against Local Sanctions Individual Name                     | tss_l_sanc_ind_maiden_fil     |
#      | 181-CrdtrAddrssLn-tss_l_sanc_ind_maiden_fil#p4             | Debtor Name against Local Sanctions Individual Name                               | tss_l_sanc_ind_maiden_fil     |
#      | 183-RtrnRsnOrigAddrssLn-tss_l_sanc_ind_maiden_fil#p4       | Return Reason Originator Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_maiden_fil     |
#      | 184-CrdtrCntctDtlsNm-tss_l_sanc_ind_maiden_fl#p4           | Creditor Contact Details Name against Local Sanctions Individual Name             | tss_l_sanc_ind_maiden_fl      |
#      | 184-CrdtrCntctDtlsNm-tss_l_sanc_ind_maiden_fl#p4           | Creditor Scheme Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_maiden_fl      |
#      | 184-CrdtrCntctDtlsNm-tss_l_sanc_ind_maiden_fl#p4           | Remittance Invoicer Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_maiden_fl      |
#      | 187-RemitInvcCntctDtlsNm-tss_l_sanc_ind_maiden_fmiil#p4    | Remittance Invoicee Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_maiden_fmiil   |
#      | 188-RemitInvcrNm-tss_l_sanc_ind_maiden_fmil#p4             | Remittance Invoicer Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_maiden_fmil    |
#      | 189-CrdtrSchmAddrssLn-tss_l_sanc_ind_maiden_fwl#p4         | Creditor Scheme Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_maiden_fwl     |
#      | 189-CrdtrSchmAddrssLn-tss_l_sanc_ind_maiden_fwl#p4         | Original Creditor Scheme Name against Local Sanctions Individual Name             | tss_l_sanc_ind_maiden_fwl     |
      | 18-RemitAddInf-tss_l_sanc_aircraft_msn#p4                 | Remittance Additional Information against Local Sanctions Aircraft MSN            | tss_l_sanc_aircraft_msn      |
      | 18-RemitAddInf-tss_l_sanc_aircraft_msn#p4                 | Remittance Creditor Reference against Local Sanctions Aircraft MSN                | tss_l_sanc_aircraft_msn      |
      | 18-RemitAddInf-tss_l_sanc_aircraft_msn#p4                 | Return Reason Additional Information against Local Sanctions Aircraft MSN         | tss_l_sanc_aircraft_msn      |
#      | 191-UltmtCrdtrNm-tss_l_sanc_ind_maiden_fwl#p8              | Ultimate Creditor Name against Local Sanctions Individual Name                    | tss_l_sanc_ind_maiden_fwl     |
#      | 192-RemitAddInf-tss_l_sanc_ind_maiden_miil#p4              | Remittance Additional Information against Local Sanctions Individual Name         | tss_l_sanc_ind_maiden_miil    |
#      | 193-UltmtDbtrAddrssLn-tss_l_sanc_ind_maiden_miil#p8        | Ultimate Debtor Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_maiden_miil    |
#      | 193-UltmtDbtrAddrssLn-tss_l_sanc_ind_maiden_miil#p8        | Ultimate Debtor Contact Details Name against Local Sanctions Individual Name      | tss_l_sanc_ind_maiden_miil    |
#      | 195-RemitInvcNm-tss_l_sanc_ind_maiden_mil#p4               | Remittance Invoicee Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_maiden_mil     |
#      | 195-RemitInvcNm-tss_l_sanc_ind_maiden_mil#p4               | Return Reason Additional Information against Local Sanctions Individual Name      | tss_l_sanc_ind_maiden_mil     |
#      | 197-DbtrCntctDtlsNm-tss_l_sanc_ind_maiden_ml#p4            | Debtor Contact Details Name against Local Sanctions Individual Name               | tss_l_sanc_ind_maiden_ml      |
#      | 198-RemitInfUnstrctrd-tss_l_sanc_ind_maiden_ml#p8          | Remittance Information Unstructured against Local Sanctions Individual Name       | tss_l_sanc_ind_maiden_ml      |
#      | 198-RemitInfUnstrctrd-tss_l_sanc_ind_maiden_ml#p8          | Ultimate Creditor Address Line against Local Sanctions Individual Name            | tss_l_sanc_ind_maiden_ml      |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                            | Creditor Account against Local Fraud BBAN                                         | tss_l_fraud_bban             |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                            | Debtor Account against Local Fraud BBAN                                           | tss_l_fraud_bban             |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                            | Header Settlement Account against Local Fraud BBAN                                | tss_l_fraud_bban             |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                            | Original Debtor Account against Local Fraud BBAN                                  | tss_l_fraud_bban             |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                            | Original Settlement Account against Local Fraud BBAN                              | tss_l_fraud_bban             |
#      | 200-DbtrAddrssLn-tss_l_sanc_ind_maiden_mwl#p4              | Debtor Address Line against Local Sanctions Individual Name                       | tss_l_sanc_ind_maiden_mwl     |
#      | 200-DbtrAddrssLn-tss_l_sanc_ind_maiden_mwl#p4              | Remittance Creditor Reference against Local Sanctions Individual Name             | tss_l_sanc_ind_maiden_mwl     |
#      | 202-UltmtDbtrNm-tss_l_sanc_ind_maiden_mwl#p8               | Ultimate Debtor Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_maiden_mwl     |
      | 203-CrdtrNm-tss_l_sanc_ind_name#p4                        | Creditor Name against Local Sanctions Individual Name                             | tss_l_sanc_ind_name          |
      | 203-CrdtrNm-tss_l_sanc_ind_name#p4                        | Original Creditor Scheme Name against Local Sanctions Individual Name             | tss_l_sanc_ind_name          |
      | 205-RemitInfUnstrctrd-tss_l_sanc_ind_name#p8              | Remittance Information Unstructured against Local Sanctions Individual Name       | tss_l_sanc_ind_name          |
      | 206-RtrnRsnAddInf-tss_l_sanc_ind_fiil#p4                  | Return Reason Additional Information against Local Sanctions Individual Name      | tss_l_sanc_ind_name_fiil     |
      | 207-UltmtCrdtrAddrssLn-tss_l_sanc_ind_name_fiil#p8        | Ultimate Creditor Address Line against Local Sanctions Individual Name            | tss_l_sanc_ind_name_fiil     |
      | 208-UltmtCrdtrCnctDtlsNm-tss_l_sanc_ind_name_fiil#p8      | Ultimate Creditor Contact Details Name against Local Sanctions Individual Name    | tss_l_sanc_ind_name_fiil     |
      | 209-RemitInvcrCntctDtlsNm-tss_l_sanc_ind_name_fiimiil#p4  | Remittance Invoicer Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_name_fiimiil  |
      | 20-RemitInfUnstrctrd-tss_l_sanc_aircraft_msn#p8           | Remittance Information Unstructured against Local Sanctions Aircraft MSN          | tss_l_sanc_aircraft_msn      |
      | 210-DbrtAddrssLn-tss_l_sanc_ind_name_fil#p4               | Debtor Address Line against Local Sanctions Individual Name                       | tss_l_sanc_ind_name_fil      |
      | 210-DbrtAddrssLn-tss_l_sanc_ind_name_fil#p4               | Debtor Name against Local Sanctions Individual Name                               | tss_l_sanc_ind_name_fil      |
      | 212-CrdtrSchmNm-tss_l_sanc_ind_name_fimil#p4              | Creditor Scheme Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_name_fimil    |
      | 213-CrdtrCntctDtlsNm-tss_l_sanc_ind_name_fl#p4            | Creditor Contact Details Name against Local Sanctions Individual Name             | tss_l_sanc_ind_name_fl       |
      | 213-CrdtrCntctDtlsNm-tss_l_sanc_ind_name_fl#p4            | Remittance Creditor Reference against Local Sanctions Individual Name             | tss_l_sanc_ind_name_fl       |
      | 213-CrdtrCntctDtlsNm-tss_l_sanc_ind_name_fl#p4            | Return Reason Originator Name against Local Sanctions Individual Name             | tss_l_sanc_ind_name_fl       |
      | 216-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_name_fmiil#p4    | Original Creditor Scheme Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_name_fmiil    |
      | 216-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_name_fmiil#p4    | Remittance Invoicee Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_name_fmiil    |
      | 218-RemitInvcrNm-tss_l_sanc_ind_fmil#p4                   | Remittance Invoicer Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_name_fmil     |
      | 219-RtrnRsnOrigAddrssLn-tss_l_sanc_ind_name_fmil#p4       | Return Reason Originator Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_name_fmil     |
      | 220-CrdtrAddrssLn-tss_l_sanc_ind_name_fwl#p4              | Creditor Address Line against Local Sanctions Individual Name                     | tss_l_sanc_ind_name_fwl      |
      | 220-CrdtrAddrssLn-tss_l_sanc_ind_name_fwl#p4              | Remittance Additional Information against Local Sanctions Individual Name         | tss_l_sanc_ind_name_fwl      |
      | 222-UltmtCrdtrNm-tss_l_sanc_ind_name_fwl#p8               | Ultimate Creditor Name against Local Sanctions Individual Name                    | tss_l_sanc_ind_name_fwl      |
      | 223-RemitInvcrAddrssLn-tss_l_sanc_ind_miil#p4             | Remittance Invoicer Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_name_miil     |
      | 224-UlmtDbtrCntctDtlsNm-tss_l_sanc_ind_name_miil#p8       | Ultimate Debtor Contact Details Name against Local Sanctions Individual Name      | tss_l_sanc_ind_name_miil     |
      | 225-CrdtrSchmAddrssLn-tss_l_sanc_ind_name_mil#p4          | Creditor Scheme Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_name_mil      |
      | 225-CrdtrSchmAddrssLn-tss_l_sanc_ind_name_mil#p4          | Remittance Invoicee Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_name_mil      |
      | 227-DbtrCntctDtlsNm-tss_l_sanc_ind_name_ml#p4             | Debtor Contact Details Name against Local Sanctions Individual Name               | tss_l_sanc_ind_name_ml       |
      | 228-UltmtDbtrAddrssLn-tss_l_sanc_ind_name_ml#p8           | Ultimate Debtor Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_name_ml       |
      | 229-RemitInvcAddrssLn-tss_l_sanc_ind_name_mwl#p4          | Remittance Invoicee Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_name_mwl      |
      | 22-RemitAddInf-tss_l_sanc_aircraft_name#p4                | Remittance Additional Information against Local Sanctions Aircraft Name           | tss_l_sanc_aircraft_name     |
      | 230-UltmtDbtrNm-tss_l_sanc_ind_name_mwl#p8                | Ultimate Debtor Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_name_mwl      |
      | 231-RemitCrdtrRf-tss_l_sanc_ship_alias#p4                 | Remittance Creditor Reference against Local Sanctions Ship Name                   | tss_l_sanc_ship_alias        |
      | 232-RemitAddInf-tss_l_sanc_ship_alt#p4                    | Remittance Additional Information against Local Sanctions Ship Name               | tss_l_sanc_ship_alt          |
      | 232-RemitAddInf-tss_l_sanc_ship_alt#p4                    | Return Reason Additional Information against Local Sanctions Ship Name            | tss_l_sanc_ship_alt          |
      | 234-RemitAddInf-tss_l_sanc_ship_imo#p4                    | Remittance Additional Information against Local Sanctions Ship IMO                | tss_l_sanc_ship_imo          |
      | 234-RemitAddInf-tss_l_sanc_ship_imo#p4                    | Remittance Creditor Reference against Local Sanctions Ship IMO                    | tss_l_sanc_ship_imo          |
      | 234-RemitAddInf-tss_l_sanc_ship_imo#p4                    | Return Reason Additional Information against Local Sanctions Ship IMO             | tss_l_sanc_ship_imo          |
      | 236-RemitInfUnstrctrd-tss_l_sanc_ship_imo#p8              | Remittance Information Unstructured against Local Sanctions Ship IMO              | tss_l_sanc_ship_imo          |
      | 238-RemitAddInf-tss_l_sanc_ship_mmsi#p4                   | Remittance Additional Information against Local Sanctions Ship MMSI               | tss_l_sanc_ship_mmsi         |
      | 238-RemitAddInf-tss_l_sanc_ship_mmsi#p4                   | Remittance Creditor Reference against Local Sanctions Ship MMSI                   | tss_l_sanc_ship_mmsi         |
      | 238-RemitAddInf-tss_l_sanc_ship_mmsi#p4                   | Return Reason Additional Information against Local Sanctions Ship MMSI            | tss_l_sanc_ship_mmsi         |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Charges Information Party BIC against Local Sanctions Entity BIC6                 | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Creditor Agent BIC against Local Sanctions Entity BIC6                            | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Creditor BICORBEI against Local Sanctions Entity BIC6                             | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Creditor Scheme BICORBEI against Local Sanctions Entity BIC6                      | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Debtor Agent BIC against Local Sanctions Entity BIC6                              | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Debtor BICORBEI against Local Sanctions Entity BIC6                               | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Header Instructed Agent BIC against Local Sanctions Entity BIC6                   | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Header Instructing Agent BIC against Local Sanctions Entity BIC6                  | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Instructed Agent BIC against Local Sanctions Entity BIC6                          | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Original Creditor Scheme BICORBEI against Local Sanctions Entity BIC6             | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Original Debtor Agent BIC against Local Sanctions Entity BIC6                     | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Remittance Additional Information against Local Sanctions Entity BIC6             | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Remittance Creditor Reference against Local Sanctions Entity BIC6                 | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Remittance Invoicee BICORBEI against Local Sanctions Entity BIC6                  | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Return Reason Additional Information against Local Sanctions Entity BIC6          | tss_l_sanc_ent_bic6          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                  | Return Reason Originator BICORBEI against Local Sanctions Entity BIC6             | tss_l_sanc_ent_bic6          |
      | 240-RemitInfUnstrctrd-tss_l_sanc_ship_mmsi#p8             | Remittance Information Unstructured against Local Sanctions Ship MMSI             | tss_l_sanc_ship_mmsi         |
      | 242-RemitInfUnstrctrd-tss_l_sanc_ship_name#p8             | Remittance Information Unstructured against Local Sanctions Ship Name             | tss_l_sanc_ship_name         |
      | 243-CrdtrSchmAddrssLn-tss_loc_b_alias#p4                  | Creditor Scheme Address Line against Location Name                                | tss_loc_b_alias              |
#      | 244-RtrnRsnOrgntrAddrssLn-tss_loc_b_alias#p4               | Return Reason Originator Address Line against Location Name                       | tss_loc_b_alias               |
#      | 414-RtrnRsnOrigAddrssLn-tss_g_sanc_ent_name#p4             | Return Reason Originator Address Line against Global Sanctions Entity Name        | tss_g_sanc_ent_name           |
#      | 246-UltmtDbtrCntctDtlsNm-tss_loc_b_alias#p8                | Ultimate Debtor Contact Details Name against Location Name                        | tss_loc_b_alias               |
#      | 246-UltmtDbtrCntctDtlsNm-tss_loc_b_alias#p8                | Ultimate Debtor Private Issuer against Location Name                              | tss_loc_b_alias               |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Creditor BICORBEI against Location ISO                                            | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Instructed Agent BIC against Location ISO                                         | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Original Creditor Scheme Country against Location ISO                             | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Original Debtor Agent BIC against Location ISO                                    | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Remittance Invoicee BICORBEI against Location ISO                                 | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Remittance Invoicee Country of Residence against Location ISO                     | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Remittance Invoicer Organization Issuer against Location ISO                      | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Return Reason Additional Information against Location Name                        | tss_loc_b_name                |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Return Reason Originator BICORBEI against Location ISO                            | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Return Reason Originator Country of Residence against Location ISO                | tss_loc_b_iso                 |
#      | 258-UltmtCrdtrPrvtIssr-tss_loc_b_iso#p8                    | Ultimate Creditor Private Issuer against Location ISO                             | tss_loc_b_iso                 |
#      | 258-UltmtCrdtrPrvtIssr-tss_loc_b_iso#p8                    | Ultimate Debtor Country against Location ISO                                      | tss_loc_b_iso                 |
#      | 258-UltmtCrdtrPrvtIssr-tss_loc_b_iso#p8                    | Ultimate Debtor Private Issuer against Location ISO                               | tss_loc_b_iso                 |
      | 261-DbtrAddrssLn-tss_loc_b_name#p4                        | Debtor Address Line against Location Name                                         | tss_loc_b_name               |
      | 261-DbtrAddrssLn-tss_loc_b_name#p4                        | Remittance Invoicee Town Name against Location Name                               | tss_loc_b_name               |
      | 261-DbtrAddrssLn-tss_loc_b_name#p4                        | Remittance Invoicer Contact Details Name against Location Name                    | tss_loc_b_name               |
      | 261-DbtrAddrssLn-tss_loc_b_name#p4                        | Remittance Invoicer Organization Issuer against Location Name                     | tss_loc_b_name               |
      | 262-RemitInfUnstrctrd-tss_loc_b_name#p8                   | Remittance Information Unstructured against Location Name                         | tss_loc_b_name               |
      | 262-RemitInfUnstrctrd-tss_loc_b_name#p8                   | Ultimate Creditor Contact Details Name against Location Name                      | tss_loc_b_name               |
      | 262-RemitInfUnstrctrd-tss_loc_b_name#p8                   | Ultimate Creditor Private Issuer against Location Name                            | tss_loc_b_name               |
      | 268-OrgnlCrdtrSchmAddrsLn-tss_loc_c_alias#p4              | Original Creditor Scheme Address Line against Location Name                       | tss_loc_c_alias              |
      | 268-OrgnlCrdtrSchmAddrsLn-tss_loc_c_alias#p4              | Original Creditor Scheme Town Name against Location Name                          | tss_loc_c_alias              |
      | 268-OrgnlCrdtrSchmAddrsLn-tss_loc_c_alias#p4              | Remittance Invoicer Address Line against Location Name                            | tss_loc_c_alias              |
      | 268-OrgnlCrdtrSchmAddrsLn-tss_loc_c_alias#p4              | Return Reason Additional Information against Location Name                        | tss_loc_c_alias              |
      | 272-UltmtDbtrNm-tss_loc_c_alias#p8                        | Ultimate Debtor Name against Location Name                                        | tss_loc_c_alias              |
      | 272-UltmtDbtrNm-tss_loc_c_alias#p8                        | Ultimate Debtor Organization Issuer against Location Name                         | tss_loc_c_alias              |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Charges Information Party BIC against Location ISO                                | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Creditor Scheme Country against Location ISO                                      | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Debtor Country against Location ISO                                               | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Header Instructed Agent BIC against Location ISO                                  | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Original Creditor Scheme BICORBEI against Location ISO                            | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Original Creditor Scheme Country of Residence against Location ISO                | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Remittance Additional Information against Location Name                           | tss_loc_c_name                |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Remittance Invoicee Private Issuer against Location ISO                           | tss_loc_c_iso                 |
      | 433-RtrnRsnOrigAddrssLn-tss_g_sanc_ind_alias_fil#p4       | Return Reason Originator Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_alias_fil     |
#      | 283-UltmtCrdtrOrgIssr-tss_loc_c_iso#p8                     | Ultimate Creditor Organization Issuer against Location ISO                        | tss_loc_c_iso                 |
#      | 283-UltmtCrdtrOrgIssr-tss_loc_c_iso#p8                     | Ultimate Debtor BICORBEI against Location ISO                                     | tss_loc_c_iso                 |
#      | 283-UltmtCrdtrOrgIssr-tss_loc_c_iso#p8                     | Ultimate Debtor Country of Residence against Location ISO                         | tss_loc_c_iso                 |
#      | 283-UltmtCrdtrOrgIssr-tss_loc_c_iso#p8                     | Ultimate Debtor Organization Issuer against Location ISO                          | tss_loc_c_iso                 |
      | 287-RemitInvcPrvtIssr-tss_loc_c_name#p4                   | Remittance Invoicee Private Issuer against Location Name                          | tss_loc_c_name               |
      | 287-RemitInvcPrvtIssr-tss_loc_c_name#p4                   | Remittance Invoicer Name against Location Name                                    | tss_loc_c_name               |
#      | 461-RtrnRsnOrigAddrssLn-tss_g_sanc_ind_alt_fil#p4          | Return Reason Originator Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_alt_fil        |
#      | 290-UltmtCrdtrAddrssLn-tss_loc_c_name#p8                   | Ultimate Creditor Address Line against Location Name                              | tss_loc_c_name                |
      | 291-UltmtCrdtrNm-tss_loc_c_name#p8                        | Ultimate Creditor Name against Location Name                                      | tss_loc_c_name               |
#      | 292-UltmtCrdtrOrgIssr-tss_loc_c_name#p8                    | Ultimate Creditor Organization Issuer against Location Name                       | tss_loc_c_name                |
#      | 292-UltmtCrdtrOrgIssr-tss_loc_c_name#p8                    | Ultimate Debtor Town Name against Location Name                                   | tss_loc_c_name                |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                     | Creditor Scheme Town Name against Location Name                                   | tss_loc_o_alias              |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                     | Debtor Contact Details Name against Location Name                                 | tss_loc_o_alias              |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                     | Debtor Private Issuer against Location Name                                       | tss_loc_o_alias              |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                     | Original Creditor Scheme Name against Location Name                               | tss_loc_o_alias              |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                     | Remittance Additional Information against Location Name                           | tss_loc_o_alias              |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                     | Remittance Invoicee Address Line against Location Name                            | tss_loc_o_alias              |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Creditor Country of Residence against Location ISO                                | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Creditor Private Issuer against Location ISO                                      | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Creditor Scheme BICORBEI against Location ISO                                     | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Creditor Scheme Country of Residence against Location ISO                         | tss_loc_o_iso                 |
#      | 300b-CrdtrCntrRsdnc-tss_loc_o_iso#p4                       | Debtor Agent BIC against Location ISO                                             | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Debtor BICORBEI against Location ISO                                              | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Debtor Country of Residence against Location ISO                                  | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Debtor Private Issuer against Location ISO                                        | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Instructing Agent BIC against Location ISO                                        | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Remittance Invoicee Organization Issuer against Location ISO                      | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Remittance Invoicer Country against Location ISO                                  | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Remittance Referred Issuer against Location ISO                                   | tss_loc_o_iso                 |
#      | 312-UltmtCrdtrCntr-tss_loc_o_iso#p8                        | Ultimate Creditor Country against Location ISO                                    | tss_loc_o_iso                 |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Creditor Address Line against Location Name                                       | tss_loc_o_name                |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Creditor Contact Details Name against Location Name                               | tss_loc_o_name                |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Creditor Private Issuer against Location Name                                     | tss_loc_o_name                |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Debtor Town Name against Location Name                                            | tss_loc_o_name                |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Remittance Invoicee Contact Details Name against Location Name                    | tss_loc_o_name                |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Remittance Invoicee Organization Issuer against Location Name                     | tss_loc_o_name                |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Remittance Referred Issuer against Location Name                                  | tss_loc_o_name                |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                       | Creditor Account against Global Fraud BBAN                                        | tss_g_fraud_bban             |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                        | Creditor Account against Global Fraud IBAN                                        | tss_g_fraud_iban             |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                       | Debtor Account against Global Fraud BBAN                                          | tss_g_fraud_bban             |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                        | Debtor Account against Global Fraud IBAN                                          | tss_g_fraud_iban             |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                       | Header Settlement Account against Global Fraud BBAN                               | tss_g_fraud_bban             |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                        | Header Settlement Account against Global Fraud IBAN                               | tss_g_fraud_iban             |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                        | Remittance Additional Information against Global Fraud IBAN                       | tss_g_fraud_iban             |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                        | Remittance Creditor Reference against Global Fraud IBAN                           | tss_g_fraud_iban             |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                       | Original Debtor Account against Global Fraud BBAN                                 | tss_g_fraud_bban             |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                       | Original Settlement Account against Global Fraud BBAN                             | tss_g_fraud_bban             |
      | 330-OrgDbtrAcct-tss_g_fraud_iban#p4                       | Original Debtor Account against Global Fraud IBAN                                 | tss_g_fraud_iban             |
      | 330-OrgDbtrAcct-tss_g_fraud_iban#p4                       | Original Settlement Account against Global Fraud IBAN                             | tss_g_fraud_iban             |
      | 334-RemitInfUnstrctrd-tss_g_fraud_iban#p8                 | Remittance Information Unstructured against Global Fraud IBAN                     | tss_g_fraud_iban             |
      | 335-RtrnRsnAddInf-tss_g_fraud_bban#p4                     | Return Reason Additional Information against Global Fraud IBAN                    | tss_g_fraud_iban             |
      | 336-RemitCrdtRef-tss_g_sanc_aircraft_alias#4              | Remittance Creditor Reference against Global Sanctions Aircraft Name              | tss_g_sanc_aircraft_alias    |
      | 337-RemitAddInf-tss_g_sanc_aircraft_alt#p4                | Remittance Additional Information against Global Sanctions Aircraft Name          | tss_g_sanc_aircraft_alt      |
      | 338-RemitAddInf-tss_g_sanc_aircraft_msn#p4                | Remittance Additional Information against Global Sanctions Aircraft MSN           | tss_g_sanc_aircraft_msn      |
      | 338-RemitAddInf-tss_g_sanc_aircraft_msn#p4                | Remittance Creditor Reference against Global Sanctions Aircraft MSN               | tss_g_sanc_aircraft_msn      |
      | 338-RemitAddInf-tss_g_sanc_aircraft_msn#p4                | Return Reason Additional Information against Global Sanctions Aircraft MSN        | tss_g_sanc_aircraft_msn      |
      | 340-RemitInfUnstrctrd-tss_g_sanc_aircraft_msn#p8          | Remittance Information Unstructured against Global Sanctions Aircraft MSN         | tss_g_sanc_aircraft_msn      |
      | 342-RemitInfUnstrctrd-tss_g_sanc_aircraft_name#p8         | Remittance Information Unstructured against Global Sanctions Aircraft Name        | tss_g_sanc_aircraft_name     |
      | 343-RtrnRsnAddInf-tss_g_sanc_aircraft_name#p4             | Return Reason Additional Information against Global Sanctions Aircraft Name       | tss_g_sanc_aircraft_name     |
      | 344-CrdtrAddrLn-tss_g_sanc_ent_alt#p4                     | Creditor Address Line against Global Sanctions Entity Name                        | tss_g_sanc_ent_alt           |
      | 344-CrdtrAddrLn-tss_g_sanc_ent_alt#p4                     | Debtor Address Line against Global Sanctions Entity Name                          | tss_g_sanc_ent_alt           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Contact Details Name against Global Sanctions Entity Name                | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Name against Global Sanctions Entity Name                                | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Organization Issuer against Global Sanctions Entity Name                 | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Private Issuer against Global Sanctions Entity Name                      | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Scheme Address Line against Global Sanctions Entity Name                 | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Scheme Name against Global Sanctions Entity Name                         | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Debtor Organization Issuer against Global Sanctions Entity Name                   | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Debtor Private Issuer against Global Sanctions Entity Name                        | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Original Creditor Scheme Address Line against Global Sanctions Entity Name        | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Original Creditor Scheme Name against Global Sanctions Entity Name                | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Additional Information against Global Sanctions Entity Name            | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Creditor Reference against Global Sanctions Entity Name                | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Creditor Reference Issuer against Global Sanctions Entity Name         | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicee Address Line against Global Sanctions Entity Name             | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicee Contact Details Name against Global Sanctions Entity Name     | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicee Organization Issuer against Global Sanctions Entity Name      | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicee Private Issuer against Global Sanctions Entity Name           | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Address Line against Global Sanctions Entity Name             | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Contact Details Name against Global Sanctions Entity Name     | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Name against Global Sanctions Entity Name                     | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Organization Issuer against Global Sanctions Entity Name      | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Private Issuer against Global Sanctions Entity Name           | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Referred Issuer against Global Sanctions Entity Name                   | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Return Reason Additional Information against Global Sanctions Entity Name         | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Return Reason Originator Name against Global Sanctions Entity Name                | tss_g_sanc_ent_name           |
      | 352-DbtrCntctDtlsNm-tss_g_sanc_ent_alias#p4               | Debtor Contact Details Name against Global Sanctions Entity Name                  | tss_g_sanc_ent_alias         |
      | 352-DbtrCntctDtlsNm-tss_g_sanc_ent_alias#p4               | Debtor Name against Global Sanctions Entity Name                                  | tss_g_sanc_ent_alias         |
      | 352-DbtrCntctDtlsNm-tss_g_sanc_ent_alias#p4               | Remittance Invoicee Name against Global Sanctions Entity Name                     | tss_g_sanc_ent_alias         |
      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                       | Creditor Account against Global Sanctions Entity BBAN                             | tss_g_sanc_ent_bban          |
      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                       | Debtor Account against Global Sanctions Entity BBAN                               | tss_g_sanc_ent_bban          |
      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                       | Header Settlement Account against Global Sanctions Entity BBAN                    | tss_g_sanc_ent_bban          |
      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                       | Original Debtor Account against Global Sanctions Entity BBAN                      | tss_g_sanc_ent_bban          |
      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                       | Original Settlement Account against Global Sanctions Entity BBAN                  | tss_g_sanc_ent_bban          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Charges Information Party BIC against Global Sanctions Entity BIC6                | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Creditor Agent BIC against Global Sanctions Entity BIC6                           | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Creditor BICORBEI against Global Sanctions Entity BIC6                            | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Creditor Scheme BICORBEI against Global Sanctions Entity BIC6                     | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Debtor Agent BIC against Global Sanctions Entity BIC6                             | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Debtor BICORBEI against Global Sanctions Entity BIC6                              | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Header Instructed Agent BIC against Global Sanctions Entity BIC6                  | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Instructed Agent BIC against Global Sanctions Entity BIC6                         | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Original Creditor Scheme BICORBEI against Global Sanctions Entity BIC6            | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Original Debtor Agent BIC against Global Sanctions Entity BIC6                    | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Remittance Additional Information against Global Sanctions Entity BIC6            | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Remittance Creditor Reference against Global Sanctions Entity BIC6                | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Remittance Invoicee BICORBEI against Global Sanctions Entity BIC6                 | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Return Reason Additional Information against Global Sanctions Entity BIC6         | tss_g_sanc_ent_bic6          |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                 | Return Reason Originator BICORBEI against Global Sanctions Entity BIC6            | tss_g_sanc_ent_bic6          |
      | 373-RemitInfUnstrctrd-tss_g_sanc_ent_bic6#p8              | Remittance Information Unstructured against Global Sanctions Entity BIC6          | tss_g_sanc_ent_bic6          |
      | 373-RemitInfUnstrctrd-tss_g_sanc_ent_bic6#p8              | Ultimate Creditor BICORBEI against Global Sanctions Entity BIC6                   | tss_g_sanc_ent_bic6          |
      | 373-RemitInfUnstrctrd-tss_g_sanc_ent_bic6#p8              | Ultimate Debtor BICORBEI against Global Sanctions Entity BIC6                     | tss_g_sanc_ent_bic6          |
      | 37-RemitInfUnstrctrd-tss_l_sanc_ent_bic6#p8               | Remittance Information Unstructured against Local Sanctions Entity BIC6           | tss_l_sanc_ent_bic6          |
      | 37-RemitInfUnstrctrd-tss_l_sanc_ent_bic6#p8               | Ultimate Creditor BICORBEI against Local Sanctions Entity BIC6                    | tss_l_sanc_ent_bic6          |
      | 37-RemitInfUnstrctrd-tss_l_sanc_ent_bic6#p8               | Ultimate Debtor BICORBEI against Local Sanctions Entity BIC6                      | tss_l_sanc_ent_bic6          |
#      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Creditor Account against Global Sanctions Entity IBAN                             | tss_g_sanc_ent_iban           |
#      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Debtor Account against Global Sanctions Entity IBAN                               | tss_g_sanc_ent_iban           |
#      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Header Settlement Account against Global Sanctions Entity IBAN                    | tss_g_sanc_ent_iban           |
#      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Original Debtor Account against Global Sanctions Entity IBAN                      | tss_g_sanc_ent_iban           |
#      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Original Settlement Account against Global Sanctions Entity IBAN                  | tss_g_sanc_ent_iban           |
#      | 385-RemitAddInf-tss_g_sanc_ent_iban#p8IN                   | Remittance Additional Information against Global Sanctions Entity IBAN            | tss_g_sanc_ent_iban           |
#      | 385-RemitAddInf-tss_g_sanc_ent_iban#p8IN                   | Remittance Creditor Reference against Global Sanctions Entity IBAN                | tss_g_sanc_ent_iban           |
#      | 387-RemitInfUnstrctrd-tss_g_sanc_ent_iban#p8               | Remittance Information Unstructured against Global Sanctions Entity IBAN          | tss_g_sanc_ent_iban           |
#      | 388-RemitAddInf-tss_g_sanc_ent_iban#p4                     | Return Reason Additional Information against Global Sanctions Entity IBAN         | tss_g_sanc_ent_iban           |
      | 389-RemitAddInf-tss_g_sanc_ent_isin#p4                    | Remittance Additional Information against Global Sanctions Entity ISIN            | tss_g_sanc_ent_isin          |
      | 389-RemitAddInf-tss_g_sanc_ent_isin#p4                    | Remittance Creditor Reference against Global Sanctions Entity ISIN                | tss_g_sanc_ent_isin          |
      | 389-RemitAddInf-tss_g_sanc_ent_isin#p4                    | Return Reason Additional Information against Global Sanctions Entity ISIN         | tss_g_sanc_ent_isin          |
      | 391-RemitInfUnstrctrd-tss_g_sanc_ent_isin#p8              | Remittance Information Unstructured against Global Sanctions Entity ISIN          | tss_g_sanc_ent_isin          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Remittance Information Unstructured against Global Sanctions Entity Name          | tss_g_sanc_ent_name          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Ultimate Creditor Contact Details Name against Global Sanctions Entity Name       | tss_g_sanc_ent_name          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Ultimate Creditor Name against Global Sanctions Entity Name                       | tss_g_sanc_ent_name          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Ultimate Creditor Organization Issuer against Global Sanctions Entity Name        | tss_g_sanc_ent_name          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Ultimate Creditor Private Issuer against Global Sanctions Entity Name             | tss_g_sanc_ent_name          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Ultimate Debtor Organization Issuer against Global Sanctions Entity Name          | tss_g_sanc_ent_name          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Ultimate Debtor Private Issuer against Global Sanctions Entity Name               | tss_g_sanc_ent_name          |
#      | 502-RtrnRsnOrigAddrssLn-tss_g_sanc_ind_maiden_fil#p4       | Return Reason Originator Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_maiden_fil     |
      | 530-RtrnRsnOrigAddrssLn-tss_g_sanc_ind_name_fil#p4        | Return Reason Originator Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_name_fil      |
#      | 417-UltmtCrdtrAddrssLn-tss_g_sanc_ent_alt#p8               | Ultimate Creditor Address Line against Global Sanctions Entity Name               | tss_g_sanc_ent_alt            |
#      | 417-UltmtCrdtrAddrssLn-tss_g_sanc_ent_alt#p8               | Ultimate Debtor Address Line against Global Sanctions Entity Name                 | tss_g_sanc_ent_alt            |
      | 423-UltmtDbtrCntctDtlsNm-tss_g_sanc_ent_alias#p8          | Ultimate Debtor Contact Details Name against Global Sanctions Entity Name         | tss_g_sanc_ent_alias         |
      | 423-UltmtDbtrCntctDtlsNm-tss_g_sanc_ent_alias#p8          | Ultimate Debtor Name against Global Sanctions Entity Name                         | tss_g_sanc_ent_alias         |
      | 427-CrdtAddrssLn-tss_g_sanc_ind_alias#p4                  | Creditor Address Line against Global Sanctions Individual Name                    | tss_g_sanc_ind_alias         |
      | 427-CrdtAddrssLn-tss_g_sanc_ind_alias#p4                  | Original Creditor Scheme Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alias         |
      | 429-UltmtDbtrCntctDtlsNm-tss_g_sanc_ind_alias#p8          | Ultimate Debtor Contact Details Name against Global Sanctions Individual Name     | tss_g_sanc_ind_alias         |
      | 430-RtrnRsnAddInf-tss_g_sanc_ind_alias_fiil#p4            | Return Reason Additional Information against Global Sanctions Individual Name     | tss_g_sanc_ind_alias_fiil    |
      | 431-RemitInvCntctDtlsNm-tss_g_sanc_ind_alias_fiimiil#p4   | Remittance Invoicer Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_alias_fiimiil |
      | 432-RemitInfUnstrctrd-tss_g_sanc_ind_alias_fil#p8         | Remittance Information Unstructured against Global Sanctions Individual Name      | tss_g_sanc_ind_alias_fil     |
      | 98-RtrnRsnOrigAddrssLn-tss_l_sanc_ent_name#p4             | Return Reason Originator Address Line against Local Sanctions Entity Name         | tss_l_sanc_ent_name          |
      | 434-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_alias_fimil#p4  | Original Creditor Scheme Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_alias_fimil   |
      | 434-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_alias_fimil#p4  | Remittance Invoicer Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_alias_fimil   |
      | 436-UltmtDbtrAddrssLn-tss_g_sanc_ind_alias_fimil#p8       | Ultimate Debtor Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_alias_fimil   |
      | 437-CrdtCntctDtlsNm-tss_g_sanc_ind_alias_fl#p4            | Creditor Contact Details Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alias_fl      |
      | 437-CrdtCntctDtlsNm-tss_g_sanc_ind_alias_fl#p4            | Remittance Additional Information against Global Sanctions Individual Name        | tss_g_sanc_ind_alias_fl      |
      | 439-UltmtDbtrNm-tss_g_sanc_ind_alias_fl#p8                | Ultimate Debtor Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_alias_fl      |
      | 440-DbtrNm-tss_g_sanc_ind_alias_fmiil#p4                  | Debtor Name against Global Sanctions Individual Name                              | tss_g_sanc_ind_alias_fmiil   |
      | 441-UltmtCrdtrNm-tss_g_sanc_ind_alias_fmiil#p8            | Ultimate Creditor Name against Global Sanctions Individual Name                   | tss_g_sanc_ind_alias_fmiil   |
      | 442-RemitInvcrAddrssLn-tss_g_sanc_ind_alias_fmil#p4       | Remittance Invoicer Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_alias_fmil    |
      | 443-CrdtNm-tss_g_sanc_ind_alias_fwl#p4                    | Creditor Name against Global Sanctions Individual Name                            | tss_g_sanc_ind_alias_fwl     |
      | 443-CrdtNm-tss_g_sanc_ind_alias_fwl#p4                    | Remittance Creditor Reference against Global Sanctions Individual Name            | tss_g_sanc_ind_alias_fwl     |
      | 445-DbtrAddrssLn-tss_g_sanc_ind_alias_miil#p4             | Debtor Address Line against Global Sanctions Individual Name                      | tss_g_sanc_ind_alias_miil    |
      | 445-DbtrAddrssLn-tss_g_sanc_ind_alias_miil#p4             | Remittance Invoicee Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_alias_miil    |
      | 447-UltmtCrdtrAddrssLn-tss_g_sanc_ind_alias_miil#p8       | Ultimate Creditor Address Line against Global Sanctions Individual Name           | tss_g_sanc_ind_alias_miil    |
      | 448-DbtrCntctDtlsNm-tss_g_sanc_ind_alias_mil#p4           | Debtor Contact Details Name against Global Sanctions Individual Name              | tss_g_sanc_ind_alias_mil     |
      | 449-UltmtCrdtrCntctDtlsNm-tss_g_sanc_ind_alias_mil#p8     | Ultimate Creditor Contact Details Name against Global Sanctions Individual Name   | tss_g_sanc_ind_alias_mil     |
      | 44-RemitAddInf-tss_l_sanc_ent_isin#p4                     | Remittance Additional Information against Local Sanctions Entity ISIN             | tss_l_sanc_ent_isin          |
      | 44-RemitAddInf-tss_l_sanc_ent_isin#p4                     | Remittance Creditor Reference against Local Sanctions Entity ISIN                 | tss_l_sanc_ent_isin          |
      | 44-RemitAddInf-tss_l_sanc_ent_isin#p4                     | Return Reason Additional Information against Local Sanctions Entity ISIN          | tss_l_sanc_ent_isin          |
      | 450-CrdtSchmAddrssLn-tss_g_sanc_ind_alias_ml#p4           | Creditor Scheme Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_alias_ml      |
      | 450-CrdtSchmAddrssLn-tss_g_sanc_ind_alias_ml#p4           | Remittance Invoicee Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_alias_ml      |
      | 450-CrdtSchmAddrssLn-tss_g_sanc_ind_alias_ml#p4           | Return Reason Originator Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alias_ml      |
      | 453-CrdtSchmNm-tss_g_sanc_ind_alias_mwl#p4                | Creditor Scheme Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_alias_mwl     |
      | 453-CrdtSchmNm-tss_g_sanc_ind_alias_mwl#p4                | Remittance Invoicee Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_alias_mwl     |
      | 455-CrdtrAddrssLn-tss_g_sanc_ind_alt#p4                   | Creditor Address Line against Global Sanctions Individual Name                    | tss_g_sanc_ind_alt           |
      | 455-CrdtrAddrssLn-tss_g_sanc_ind_alt#p4                   | Original Creditor Scheme Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alt           |
      | 457-UltmtDbtrCntctDtlsNm-tss_g_sanc_ind_alt#p8            | Ultimate Debtor Contact Details Name against Global Sanctions Individual Name     | tss_g_sanc_ind_alt           |
      | 458-RtrnRsnAddInf-tss_g_sanc_ind_alt_fiil#p4              | Return Reason Additional Information against Global Sanctions Individual Name     | tss_g_sanc_ind_alt_fiil      |
      | 459-RemitInvcrCntctDtlsNm-tss_g_sanc_ind_alt_fiimiil#p4   | Remittance Invoicer Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_alt_fiimiil   |
      | 460-RemitInfUnstrctrd-tss_g_sanc_ind_alt_fil#p8           | Remittance Information Unstructured against Global Sanctions Individual Name      | tss_g_sanc_ind_alt_fil       |
#      | 282-RtrnRsnOrigPrvtIssr-tss_loc_c_iso#p4                   | Return Reason Originator Private Issuer against Location ISO                      | tss_loc_c_iso                 |
      | 462-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_alt_fimil#p4    | Original Creditor Scheme Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_alt_fimil     |
      | 462-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_alt_fimil#p4    | Remittance Invoicer Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_alt_fimil     |
      | 464-UltmtDbtrAddrssLn-tss_g_sanc_ind_alt_fimil#p8         | Ultimate Debtor Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_alt_fimil     |
#      | 465-DbtrCntctDtlsNm-tss_g_sanc_ind_alt_fl#p4               | Creditor Contact Details Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alt_fl         |
#      | 465-DbtrCntctDtlsNm-tss_g_sanc_ind_alt_fl#p4               | Remittance Additional Information against Global Sanctions Individual Name        | tss_g_sanc_ind_alt_fl         |
      | 467-UltmtDbtrNm-tss_g_sanc_ind_alt_fl#p8                  | Ultimate Debtor Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_alt_fl        |
      | 468-DbtrNm-tss_g_sanc_ind_alt_fmiil#p4                    | Debtor Name against Global Sanctions Individual Name                              | tss_g_sanc_ind_alt_fmiil     |
#      | 469-UltmtCrdtrNm-tss_g_sanc_ind_alt_fmiil#p8               | Ultimate Creditor Name against Global Sanctions Individual Name                   | tss_g_sanc_ind_alt_fmiil      |
      | 46-RemitInfUnstrctrd-tss_l_sanc_ent_isin#p8               | Remittance Information Unstructured against Local Sanctions Entity ISIN           | tss_l_sanc_ent_isin          |
      | 470-RemitInvcrAddrssLn-tss_g_sanc_ind_alt_fmil#p4         | Remittance Invoicer Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_alt_fmil      |
      | 471-CrdtrNm-tss_g_sanc_ind_alt_fwl#p4                     | Creditor Name against Global Sanctions Individual Name                            | tss_g_sanc_ind_alt_fwl       |
      | 471-CrdtrNm-tss_g_sanc_ind_alt_fwl#p4                     | Remittance Creditor Reference against Global Sanctions Individual Name            | tss_g_sanc_ind_alt_fwl       |
      | 473-DbtrAddrssLn-tss_g_sanc_ind_alt_miil#p4               | Debtor Address Line against Global Sanctions Individual Name                      | tss_g_sanc_ind_alt_miil      |
      | 473-DbtrAddrssLn-tss_g_sanc_ind_alt_miil#p4               | Remittance Invoicee Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_alt_miil      |
      | 475-UltmtCrdtrAddrssLn-tss_g_sanc_ind_alt_miil#p8         | Ultimate Creditor Address Line against Global Sanctions Individual Name           | tss_g_sanc_ind_alt_miil      |
      | 476-DbtrCntctDtlsNm-tss_g_sanc_ind_alt_mil#p4             | Debtor Contact Details Name against Global Sanctions Individual Name              | tss_g_sanc_ind_alt_mil       |
      | 477-UltmtCrdtrCntctDtlsNm-tss_g_sanc_ind_alt_mil#p8       | Ultimate Creditor Contact Details Name against Global Sanctions Individual Name   | tss_g_sanc_ind_alt_mil       |
      | 478-CrdtrSchmAddrssLn-tss_g_sanc_ind_alt_ml#p4            | Creditor Scheme Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_alt_ml        |
      | 478-CrdtrSchmAddrssLn-tss_g_sanc_ind_alt_ml#p4            | Remittance Invoicee Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_alt_ml        |
      | 478-CrdtrSchmAddrssLn-tss_g_sanc_ind_alt_ml#p4            | Return Reason Originator Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alt_ml        |
      | 481-CrdtSchmNm-tss_g_sanc_ind_alt_mwl#p4                  | Creditor Scheme Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_alt_mwl       |
      | 481-CrdtSchmNm-tss_g_sanc_ind_alt_mwl#p4                  | Remittance Invoicee Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_alt_mwl       |
#      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Creditor Account against Global Sanctions Individual BBAN                         | tss_g_sanc_ind_bban           |
#      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Debtor Account against Global Sanctions Individual BBAN                           | tss_g_sanc_ind_bban           |
#      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Header Settlement Account against Global Sanctions Individual BBAN                | tss_g_sanc_ind_bban           |
#      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Original Debtor Account against Global Sanctions Individual BBAN                  | tss_g_sanc_ind_bban           |
#      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Original Settlement Account against Global Sanctions Individual BBAN              | tss_g_sanc_ind_bban           |
#      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Creditor Account against Global Sanctions Individual IBAN                         | tss_g_sanc_ind_iban           |
#      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Debtor Account against Global Sanctions Individual IBAN                           | tss_g_sanc_ind_iban           |
#      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Header Settlement Account against Global Sanctions Individual IBAN                | tss_g_sanc_ind_iban           |
#      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Original Debtor Account against Global Sanctions Individual IBAN                  | tss_g_sanc_ind_iban           |
#      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Original Settlement Account against Global Sanctions Individual IBAN              | tss_g_sanc_ind_iban           |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4               | Creditor Contact Details Name against Local Sanctions Entity Name                 | tss_l_sanc_ent_alias         |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4               | Creditor Scheme Address Line against Local Sanctions Entity Name                  | tss_l_sanc_ent_alias         |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4               | Creditor Scheme Name against Local Sanctions Entity Name                          | tss_l_sanc_ent_alias         |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4               | Remittance Creditor Reference against Local Sanctions Entity Name                 | tss_l_sanc_ent_alias         |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4               | Remittance Invoicer Organization Issuer against Local Sanctions Entity Name       | tss_l_sanc_ent_alias         |
#      | 492-RemitAddInf-tss_g_sanc_ind_iban#p8IN                   | Remittance Additional Information against Global Sanctions Individual IBAN        | tss_g_sanc_ind_iban           |
#      | 492-RemitAddInf-tss_g_sanc_ind_iban#p8IN                   | Remittance Creditor Reference against Global Sanctions Individual IBAN            | tss_g_sanc_ind_iban           |
#      | 494-RemitInfUnstrctrd-tss_g_sanc_ind_iban#p8               | Remittance Information Unstructured against Global Sanctions Individual IBAN      | tss_g_sanc_ind_iban           |
#      | 495-RemitAddInf-tss_g_sanc_ind_iban#p4                     | Return Reason Additional Information against Global Sanctions Individual IBAN     | tss_g_sanc_ind_iban           |
      | 496-CrdtAddrssLn-tss_g_sanc_ind_maiden#p4                 | Creditor Address Line against Global Sanctions Individual Name                    | tss_g_sanc_ind_maiden        |
      | 496-CrdtAddrssLn-tss_g_sanc_ind_maiden#p4                 | Original Creditor Scheme Name against Global Sanctions Individual Name            | tss_g_sanc_ind_maiden        |
      | 498-UltmtDbtrCntctDtlsNm-tss_g_sanc_ind_maiden#p8         | Ultimate Debtor Contact Details Name against Global Sanctions Individual Name     | tss_g_sanc_ind_maiden        |
#      | 499-RtrnRsnAddInf-tss_g_sanc_ind_maiden_fiil#p4            | Return Reason Additional Information against Global Sanctions Individual Name     | tss_g_sanc_ind_maiden_fiil    |
#      | 500-RemitInvcrCntctDtlsNm-tss_g_sanc_ind_maiden_fiimiil#p4 | Remittance Invoicer Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_maiden_fiimiil |
#      | 501-RemitInfUnstrctrd-tss_g_sanc_ind_maiden_fil#p8         | Remittance Information Unstructured against Global Sanctions Individual Name      | tss_g_sanc_ind_maiden_fil     |
#      | 289-RtrnRsnOrigPrvtIssr-tss_loc_c_name#p4                  | Return Reason Originator Private Issuer against Location Name                     | tss_loc_c_name                |
#      | 503-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_maiden_fimil#p4  | Original Creditor Scheme Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_maiden_fimil   |
#      | 503-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_maiden_fimil#p4  | Remittance Invoicer Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_maiden_fimil   |
#      | 505-UltmtDbtrAddrssLn-tss_g_sanc_ind_maiden_fimil#p8       | Ultimate Debtor Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_maiden_fimil   |
#      | 506-CrdtrCntctDtlsNm-tss_g_sanc_ind_maiden_fl#p4           | Creditor Contact Details Name against Global Sanctions Individual Name            | tss_g_sanc_ind_maiden_fl      |
#      | 506-CrdtrCntctDtlsNm-tss_g_sanc_ind_maiden_fl#p4           | Remittance Additional Information against Global Sanctions Individual Name        | tss_g_sanc_ind_maiden_fl      |
#      | 508-UltmtDbtrNm-tss_g_sanc_ind_maiden_fl#p8                | Ultimate Debtor Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_maiden_fl      |
#      | 509-DbtrNm-tss_g_sanc_ind_maiden_fmiil#p4                  | Debtor Name against Global Sanctions Individual Name                              | tss_g_sanc_ind_maiden_fmiil   |
#      | 510-UltmtCrdtrNm-tss_g_sanc_ind_maiden_fmiil#p8            | Ultimate Creditor Name against Global Sanctions Individual Name                   | tss_g_sanc_ind_maiden_fmiil   |
#      | 511-RemitInvcrAddrssLn-tss_g_sanc_ind_maiden_fmil#p4       | Remittance Invoicer Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_maiden_fmil    |
#      | 512-CrdtrNm-tss_g_sanc_ind_maiden_fwl#p4                   | Creditor Name against Global Sanctions Individual Name                            | tss_g_sanc_ind_maiden_fwl     |
#      | 512-CrdtrNm-tss_g_sanc_ind_maiden_fwl#p4                   | Remittance Creditor Reference against Global Sanctions Individual Name            | tss_g_sanc_ind_maiden_fwl     |
#      | 514-DbtrAddrssLn-tss_g_sanc_ind_maiden_miil#p4             | Debtor Address Line against Global Sanctions Individual Name                      | tss_g_sanc_ind_maiden_miil    |
#      | 514-DbtrAddrssLn-tss_g_sanc_ind_maiden_miil#p4             | Remittance Invoicee Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_maiden_miil    |
#      | 516-UltmtCrdtrAddrssLn-tss_g_sanc_ind_maiden_miil#p8       | Ultimate Creditor Address Line against Global Sanctions Individual Name           | tss_g_sanc_ind_maiden_miil    |
#      | 517-DbtrCntctDtlsNm-tss_g_sanc_ind_maiden_mil#p4           | Debtor Contact Details Name against Global Sanctions Individual Name              | tss_g_sanc_ind_maiden_mil     |
#      | 518-UltmtCrdtrCntctDtlsNm-tss_g_sanc_ind_maiden_mil#p8     | Ultimate Creditor Contact Details Name against Global Sanctions Individual Name   | tss_g_sanc_ind_maiden_mil     |
#      | 519-CrdtrAddrssSchmLn-tss_g_sanc_ind_maiden_ml#p4          | Creditor Scheme Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_maiden_ml      |
#      | 519-CrdtrAddrssSchmLn-tss_g_sanc_ind_maiden_ml#p4          | Remittance Invoicee Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_maiden_ml      |
#      | 519-CrdtrAddrssSchmLn-tss_g_sanc_ind_maiden_ml#p4          | Return Reason Originator Name against Global Sanctions Individual Name            | tss_g_sanc_ind_maiden_ml      |
#      | 522-CrdtrSchmNm-tss_g_sanc_ind_maiden_mwl#p4               | Creditor Scheme Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_maiden_mwl     |
#      | 522-CrdtrSchmNm-tss_g_sanc_ind_maiden_mwl#p4               | Remittance Invoicee Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_maiden_mwl     |
      | 524-CrdtrAddrssLn-tss_g_sanc_ind_name#p4                  | Creditor Address Line against Global Sanctions Individual Name                    | tss_g_sanc_ind_name          |
      | 524-CrdtrAddrssLn-tss_g_sanc_ind_name#p4                  | Original Creditor Scheme Name against Global Sanctions Individual Name            | tss_g_sanc_ind_name          |
      | 526-UltmtDbtrCntctDtlsNm-tss_g_sanc_ind_name#p8           | Ultimate Debtor Contact Details Name against Global Sanctions Individual Name     | tss_g_sanc_ind_name          |
      | 527-RtrnRsnAddInf-tss_g_sanc_ind_name_fiil#p4             | Return Reason Additional Information against Global Sanctions Individual Name     | tss_g_sanc_ind_name_fiil     |
      | 528-RemitInvcrCntctDtlsNm-tss_g_sanc_ind_name_fiimiil#p4  | Remittance Invoicer Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_name_fiimiil  |
      | 529-RemitInfUnstrctrd-tss_g_sanc_ind_name_fil#p8          | Remittance Information Unstructured against Global Sanctions Individual Name      | tss_g_sanc_ind_name_fil      |
#      | 414-RtrnRsnOrigAddrssLn-tss_g_sanc_ent_name#p4             | Return Reason Originator Private Issuer against Global Sanctions Entity Name      | tss_g_sanc_ent_name           |
      | 531-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_name_fimil#p4   | Original Creditor Scheme Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_name_fimil    |
      | 531-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_name_fimil#p4   | Remittance Invoicer Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_name_fimil    |
      | 533-UltmtDbtrAddrssLn-tss_g_sanc_ind_name_fimil#p8        | Ultimate Debtor Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_name_fimil    |
      | 534-CrdtrCntctDtlsNm-tss_g_sanc_ind_name_fl#p4            | Creditor Contact Details Name against Global Sanctions Individual Name            | tss_g_sanc_ind_name_fl       |
      | 534-CrdtrCntctDtlsNm-tss_g_sanc_ind_name_fl#p4            | Remittance Additional Information against Global Sanctions Individual Name        | tss_g_sanc_ind_name_fl       |
      | 536-UltmtDbtrNm-tss_g_sanc_ind_fl#p8                      | Ultimate Debtor Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_name_fl       |
      | 537-DbtrNm-tss_g_sanc_ind_name_fmiil#p4                   | Debtor Name against Global Sanctions Individual Name                              | tss_g_sanc_ind_name_fmiil    |
      | 538-UltmtCrdtrNm-tss_g_sanc_ind_name_fmiil#p8             | Ultimate Creditor Name against Global Sanctions Individual Name                   | tss_g_sanc_ind_name_fmiil    |
      | 539-RemitInvcrAddrssLn-tss_g_sanc_ind_name_fmil#p4        | Remittance Invoicer Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_name_fmil     |
      | 53-UltmtCrdtrAddrssLn-tss_l_sanc_ent_alias#p8             | Ultimate Creditor Address Line against Local Sanctions Entity Name                | tss_l_sanc_ent_alias         |
      | 53-UltmtCrdtrAddrssLn-tss_l_sanc_ent_alias#p8             | Ultimate Creditor Private Issuer against Local Sanctions Entity Name              | tss_l_sanc_ent_alias         |
      | 53-UltmtCrdtrAddrssLn-tss_l_sanc_ent_alias#p8             | Ultimate Debtor Contact Details Name against Local Sanctions Entity Name          | tss_l_sanc_ent_alias         |
      | 53-UltmtCrdtrAddrssLn-tss_l_sanc_ent_alias#p8             | Ultimate Debtor Organization Issuer against Local Sanctions Entity Name           | tss_l_sanc_ent_alias         |
      | 540-CrdtrNm-tss_g_sanc_ind_name_fwl#p4                    | Creditor Name against Global Sanctions Individual Name                            | tss_g_sanc_ind_name_fwl      |
      | 540-CrdtrNm-tss_g_sanc_ind_name_fwl#p4                    | Remittance Creditor Reference against Global Sanctions Individual Name            | tss_g_sanc_ind_name_fwl      |
      | 542-DbtrAddrssLn-tss_g_sanc_ind_name_miil#p4              | Debtor Address Line against Global Sanctions Individual Name                      | tss_g_sanc_ind_name_miil     |
      | 542-DbtrAddrssLn-tss_g_sanc_ind_name_miil#p4              | Remittance Invoicee Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_name_miil     |
      | 544-UltmtCrdtrAddrssLn-tss_g_sanc_ind_name_miil#p8        | Ultimate Creditor Address Line against Global Sanctions Individual Name           | tss_g_sanc_ind_name_miil     |
      | 545-DbtrCntctDtlsNm-tss_g_sanc_ind_name_mil#p4            | Debtor Contact Details Name against Global Sanctions Individual Name              | tss_g_sanc_ind_name_mil      |
      | 546-UltmtCrdtrCntctDtlsNm-tss_g_sanc_ind_name_mil#p8      | Ultimate Creditor Contact Details Name against Global Sanctions Individual Name   | tss_g_sanc_ind_name_mil      |
      | 547-CrdtrSchmAddrssLn-tss_g_sanc_ind_name_ml#p4           | Creditor Scheme Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_name_ml       |
      | 547-CrdtrSchmAddrssLn-tss_g_sanc_ind_name_ml#p4           | Remittance Invoicee Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_name_ml       |
      | 547-CrdtrSchmAddrssLn-tss_g_sanc_ind_name_ml#p4           | Return Reason Originator Name against Global Sanctions Individual Name            | tss_g_sanc_ind_name_ml       |
      | 550-CrdtrSchmNm-tss_g_sanc_ind_name_mwl#p4                | Creditor Scheme Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_name_mwl      |
      | 550-CrdtrSchmNm-tss_g_sanc_ind_name_mwl#p4                | Remittance Invoicee Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_name_mwl      |
      | 552-RemitCrdtrRef-tss_g_sanc_ship_alias#p4                | Remittance Creditor Reference against Global Sanctions Ship Name                  | tss_g_sanc_ship_alias        |
      | 552-RemitCrdtrRef-tss_g_sanc_ship_alias#p4                | Return Reason Additional Information against Global Sanctions Ship Name           | tss_g_sanc_ship_alias        |
      | 554-RemitAddInf-tss_g_sanc_ship_alt#p4                    | Remittance Additional Information against Global Sanctions Ship Name              | tss_g_sanc_ship_alt          |
      | 555-RemitAddInf-tss_g_sanc_ship_imo#p4                    | Remittance Additional Information against Global Sanctions Ship IMO               | tss_g_sanc_ship_imo          |
      | 555-RemitAddInf-tss_g_sanc_ship_imo#p4                    | Remittance Creditor Reference against Global Sanctions Ship IMO                   | tss_g_sanc_ship_imo          |
      | 555-RemitAddInf-tss_g_sanc_ship_imo#p4                    | Return Reason Additional Information against Global Sanctions Ship IMO            | tss_g_sanc_ship_imo          |
      | 557-RemitInfUnstrctrd-tss_g_sanc_ind_ship_imo#p8          | Remittance Information Unstructured against Global Sanctions Ship IMO             | tss_g_sanc_ship_imo          |
      | 559-RemitAddInfo-tss_g_sanc_ship_mmsi#p4                  | Remittance Additional Information against Global Sanctions Ship MMSI              | tss_g_sanc_ship_mmsi         |
      | 559-RemitAddInfo-tss_g_sanc_ship_mmsi#p4                  | Remittance Creditor Reference against Global Sanctions Ship MMSI                  | tss_g_sanc_ship_mmsi         |
      | 559-RemitAddInfo-tss_g_sanc_ship_mmsi#p4                  | Return Reason Additional Information against Global Sanctions Ship MMSI           | tss_g_sanc_ship_mmsi         |
      | 561-RemitInfUnstrctrd-tss_g_sanc_ind_ship_mmsi#p8         | Remittance Information Unstructured against Global Sanctions Ship MMSI            | tss_g_sanc_ship_mmsi         |
      | 563-RemitInfUnstrctrd-tss_g_sanc_ind_ship_name#p8         | Remittance Information Unstructured against Global Sanctions Ship Name            | tss_g_sanc_ship_name         |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                         | Creditor Scheme Name against Location Name                                        | tss_loc_n_alias              |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                         | Debtor Name against Location Name                                                 | tss_loc_n_alias              |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                         | Debtor Organization Issuer against Location Name                                  | tss_loc_n_alias              |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                         | Remittance Creditor Reference against Location Name                               | tss_loc_n_alias              |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                         | Remittance Invoicer Town Name against Location Name                               | tss_loc_n_alias              |
      | 569-UltmtDbtrAddrssLn-tss_loc_n_alias#p8                  | Ultimate Debtor Address Line against Location Name                                | tss_loc_n_alias              |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Creditor Agent BIC against Location ISO                                           | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Creditor Country against Location ISO                                             | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Creditor Organization Issuer against Location ISO                                 | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Debtor Organization Issuer against Location ISO                                   | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Header Instructing Agent BIC against Location ISO                                 | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Creditor Reference Issuer against Location ISO                         | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Invoicee Country against Location ISO                                  | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Invoicer BICORBEI against Location ISO                                 | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Invoicer Country of Residence against Location ISO                     | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Invoicer Private Issuer against Location ISO                           | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Return Reason Originator Country against Location ISO                             | tss_loc_n_iso                 |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Debtor Address Line against Local Sanctions Entity Name                           | tss_l_sanc_ent_alt           |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Debtor Organization Issuer against Local Sanctions Entity Name                    | tss_l_sanc_ent_alt           |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Original Creditor Scheme Address Line against Local Sanctions Entity Name         | tss_l_sanc_ent_alt           |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Original Creditor Scheme Name against Local Sanctions Entity Name                 | tss_l_sanc_ent_alt           |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Remittance Additional Information against Local Sanctions Entity Name             | tss_l_sanc_ent_alt           |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Remittance Invoicee Name against Local Sanctions Entity Name                      | tss_l_sanc_ent_alt           |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Remittance Invoicer Private Issuer against Local Sanctions Entity Name            | tss_l_sanc_ent_alt           |
#      | 581-UltmtCrdtrBICORBEI-tss_loc_n_iso#p8                    | Ultimate Creditor BICORBEI against Location ISO                                   | tss_loc_n_iso                 |
#      | 581-UltmtCrdtrBICORBEI-tss_loc_n_iso#p8                    | Ultimate Creditor Country of Residence against Location ISO                       | tss_loc_n_iso                 |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Creditor Name against Location Name                                               | tss_loc_n_name               |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Creditor Organization Issuer against Location Name                                | tss_loc_n_name               |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Creditor Town Name against Location Name                                          | tss_loc_n_name               |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Remittance Creditor Reference Issuer against Location Name                        | tss_loc_n_name               |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Remittance Invoicee Name against Location Name                                    | tss_loc_n_name               |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Remittance Invoicer Private Issuer against Location Name                          | tss_loc_n_name               |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Return Reason Originator Name against Location Name                               | tss_loc_n_name               |
      | 590-UltmtCrdtrTwnNm-tss_loc_n_name#p8                     | Ultimate Creditor Town Name against Location Name                                 | tss_loc_n_name               |
      | 64-UltmtCrdtrNm-tss_l_sanc_ent_alt#p8                     | Ultimate Creditor Name against Local Sanctions Entity Name                        | tss_l_sanc_ent_alt           |
      | 64-UltmtCrdtrNm-tss_l_sanc_ent_alt#p8                     | Ultimate Debtor Private Issuer against Local Sanctions Entity Name                | tss_l_sanc_ent_alt           |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                      | Creditor Account against Local Sanctions Entity BBAN                              | tss_l_sanc_ent_bban          |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                      | Debtor Account against Local Sanctions Entity BBAN                                | tss_l_sanc_ent_bban          |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                      | Header Settlement Account against Local Sanctions Entity BBAN                     | tss_l_sanc_ent_bban          |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                      | Original Debtor Account against Local Sanctions Entity BBAN                       | tss_l_sanc_ent_bban          |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                      | Original Settlement Account against Local Sanctions Entity BBAN                   | tss_l_sanc_ent_bban          |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Creditor Account against Local Fraud IBAN                                         | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Debtor Account against Local Fraud IBAN                                           | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Header Settlement Account against Local Fraud IBAN                                | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Original Debtor Account against Local Fraud IBAN                                  | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Original Settlement Account against Local Fraud IBAN                              | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Remittance Additional Information against Local Fraud IBAN                        | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Remittance Creditor Reference against Local Fraud IBAN                            | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Return Reason Additional Information against Local Fraud IBAN                     | tss_l_fraud_iban             |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Creditor Account against Local Sanctions Entity IBAN                              | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Debtor Account against Local Sanctions Entity IBAN                                | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Header Settlement Account against Local Sanctions Entity IBAN                     | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Original Debtor Account against Local Sanctions Entity IBAN                       | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Original Settlement Account against Local Sanctions Entity IBAN                   | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Remittance Additional Information against Local Sanctions Entity IBAN             | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Remittance Creditor Reference against Local Sanctions Entity IBAN                 | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Return Reason Additional Information against Local Sanctions Entity IBAN          | tss_l_sanc_ent_iban          |
      | 78-RemitInfUnstrctrd-tss_l_sanc_ent_iban#p8               | Remittance Information Unstructured against Local Sanctions Entity IBAN           | tss_l_sanc_ent_iban          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Creditor Address Line against Local Sanctions Entity Name                         | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Creditor Name against Local Sanctions Entity Name                                 | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Creditor Organization Issuer against Local Sanctions Entity Name                  | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Creditor Private Issuer against Local Sanctions Entity Name                       | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Debtor Contact Details Name against Local Sanctions Entity Name                   | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Debtor Name against Local Sanctions Entity Name                                   | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Debtor Private Issuer against Local Sanctions Entity Name                         | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Remittance Creditor Reference Issuer against Local Sanctions Entity Name          | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Remittance Invoicee Address Line against Local Sanctions Entity Name              | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Remittance Invoicee Contact Details Name against Local Sanctions Entity Name      | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Remittance Invoicee Organization Issuer against Local Sanctions Entity Name       | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Remittance Invoicee Private Issuer against Local Sanctions Entity Name            | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Remittance Invoicer Address Line against Local Sanctions Entity Name              | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Remittance Invoicer Contact Details Name against Local Sanctions Entity Name      | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Remittance Invoicer Name against Local Sanctions Entity Name                      | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Remittance Referred Issuer against Local Sanctions Entity Name                    | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Return Reason Additional Information against Local Sanctions Entity Name          | tss_l_sanc_ent_name          |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                   | Return Reason Originator Name against Local Sanctions Entity Name                 | tss_l_sanc_ent_name          |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8               | Remittance Information Unstructured against Local Sanctions Entity Name           | tss_l_sanc_ent_name          |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8               | Ultimate Creditor Contact Details Name against Local Sanctions Entity Name        | tss_l_sanc_ent_name          |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8               | Ultimate Creditor Organization Issuer against Local Sanctions Entity Name         | tss_l_sanc_ent_name          |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8               | Ultimate Debtor Address Line against Local Sanctions Entity Name                  | tss_l_sanc_ent_name          |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8               | Ultimate Debtor Name against Local Sanctions Entity Name                          | tss_l_sanc_ent_name          |
      | 98-RtrnRsnOrigAddrssLn-tss_l_sanc_ent_name#p4             | Return Reason Originator Private Issuer against Local Sanctions Entity Name       | tss_l_sanc_ent_name          |
#      | 244-RtrnRsnOrgntrAddrssLn-tss_loc_b_alias#p4               | Return Reason Originator Town Name against Location Name                          | tss_loc_b_alias               |

  @73-3
  @Positive
  @Functional
  @ignore
  @P2
  @BatchBridge
  @BatchProcessing
  @Checks
  @Indexes
  @api
  Scenario Outline: 73-3 Verify that SEPA batch message hit <Check> and <Index>
    Given Batch SEPA message with id "<Message Id>_batch" have created an alert
    Then I assert that batch SEPA message "<Message Id>_batch" hit "<Check>" check on "<Index>" index

  @EBE000320-2544
    Examples:
      | Message Id                                                | Check                                                                             | Index                        |
      | 105-CrdtrNm-tss_l_sanc_ind_alias#p4                       | Creditor Name against Local Sanctions Individual Name                             | tss_l_sanc_ind_alias         |
      | 105-CrdtrNm-tss_l_sanc_ind_alias#p4                       | Original Creditor Scheme Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alias         |
      | 107-RemitInfUnstrctrd-tss_l_sanc_ind_alias#p8             | Remittance Information Unstructured against Local Sanctions Individual Name       | tss_l_sanc_ind_alias         |
      | 108-RtrnRsnAddInf-tss_l_sanc_ind_alias_fiil#p4            | Return Reason Additional Information against Local Sanctions Individual Name      | tss_l_sanc_ind_alias_fiil    |
      | 109-UltmtCrdtrAddrssLn-tss_l_sanc_ind_alias_fiil#p8       | Ultimate Creditor Address Line against Local Sanctions Individual Name            | tss_l_sanc_ind_alias_fiil    |
      | 110-UltmtCrdtrCnctDtlsNm-tss_l_sanc_ind_alias_fiil#p8     | Ultimate Creditor Contact Details Name against Local Sanctions Individual Name    | tss_l_sanc_ind_alias_fiil    |
      | 111-RemitInvcrCntctDtlsNm-tss_l_sanc_ind_alias_fiimiil#p4 | Remittance Invoicer Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_alias_fiimiil |
      | 112-DbtrAddrssLn-tss_l_sanc_ind_alias_fil#p4              | Debtor Address Line against Local Sanctions Individual Name                       | tss_l_sanc_ind_alias_fil     |
      | 112-DbtrAddrssLn-tss_l_sanc_ind_alias_fil#p4              | Debtor Name against Local Sanctions Individual Name                               | tss_l_sanc_ind_alias_fil     |
      | 114-CrdtrSchmNm-tss_l_sanc_ind_alias_fimil#p4             | Creditor Scheme Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_alias_fimil   |
      | 115-CrdtrCntctDtlsNm-tss_l_sanc_ind_alias_fl#p4           | Creditor Contact Details Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alias_fl      |
      | 115-CrdtrCntctDtlsNm-tss_l_sanc_ind_alias_fl#p4           | Remittance Creditor Reference against Local Sanctions Individual Name             | tss_l_sanc_ind_alias_fl      |
      | 115-CrdtrCntctDtlsNm-tss_l_sanc_ind_alias_fl#p4           | Return Reason Originator Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alias_fl      |
      | 118-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_alias_fmiil#p4   | Original Creditor Scheme Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_alias_fmiil   |
      | 118-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_alias_fmiil#p4   | Remittance Invoicee Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_alias_fmiil   |
      | 120-RemitInvcrNm-tss_l_sanc_ind_alias_fmil#p4             | Remittance Invoicer Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_alias_fmil    |
      | 121-RtrnRsnOrigAddrssLn-tss_l_sanc_ind_alias_fmil#p4      | Return Reason Originator Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_alias_fmil    |
      | 122-CrdtrAddrssLn-tss_l_sanc_ind_alias_fwl#p4             | Creditor Address Line against Local Sanctions Individual Name                     | tss_l_sanc_ind_alias_fwl     |
      | 122-CrdtrAddrssLn-tss_l_sanc_ind_alias_fwl#p4             | Remittance Additional Information against Local Sanctions Individual Name         | tss_l_sanc_ind_alias_fwl     |
      | 124-UltmtCrdtrNm-tss_l_sanc_ind_alias_fwl#p8              | Ultimate Creditor Name against Local Sanctions Individual Name                    | tss_l_sanc_ind_alias_fwl     |
      | 125-RemitInvcrAddrssLn-tss_l_sanc_alias_miil#p4           | Remittance Invoicer Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_alias_miil    |
      | 126-UlmtDbtrCntctDtlsNm-tss_l_sanc_ind_alias_miil#p8      | Ultimate Debtor Contact Details Name against Local Sanctions Individual Name      | tss_l_sanc_ind_alias_miil    |
      | 127-CrdtrSchmAddrssLn-tss_l_sanc_ind_alias_mil#p4         | Creditor Scheme Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_alias_mil     |
      | 127-CrdtrSchmAddrssLn-tss_l_sanc_ind_alias_mil#p4         | Remittance Invoicee Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_alias_mil     |
      | 129-DbtrCntctDtlsNm-tss_l_sanc_ind_alias_ml#p4            | Debtor Contact Details Name against Local Sanctions Individual Name               | tss_l_sanc_ind_alias_ml      |
      | 130-UltmtDbtrAddrssLn-tss_l_sanc_ind_alias_ml#p8          | Ultimate Debtor Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_alias_ml      |
      | 131-RemitInvcAddrssLn-tss_l_sanc_ind_alias_mwl#p4         | Remittance Invoicee Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_alias_mwl     |
      | 133-CrdtrNm-tss_l_sanc_ind_alt#p4                         | Creditor Name against Local Sanctions Individual Name                             | tss_l_sanc_ind_alt           |
      | 133-CrdtrNm-tss_l_sanc_ind_alt#p4                         | Original Creditor Scheme Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alt           |
      | 135-RemitInfUnstrctrd-tss_l_sanc_ind_alt#p8               | Remittance Information Unstructured against Local Sanctions Individual Name       | tss_l_sanc_ind_alt           |
      | 136-RtrnRsnAddInf-tss_l_sanc_ind_alt_fiil#p4              | Return Reason Additional Information against Local Sanctions Individual Name      | tss_l_sanc_ind_alt_fiil      |
      | 137-UltmtCrdtrAddrssLn-tss_l_sanc_ind_alt_fiil#p8         | Ultimate Creditor Address Line against Local Sanctions Individual Name            | tss_l_sanc_ind_alt_fiil      |
      | 138-UltmtCrdtrCnctDtlsNm-tss_l_sanc_ind_alt_fiil#p8       | Ultimate Creditor Contact Details Name against Local Sanctions Individual Name    | tss_l_sanc_ind_alt_fiil      |
      | 139-DbtrAddrssLn-tss_l_sanc_ind_alt_fiimiil#p4            | Debtor Address Line against Local Sanctions Individual Name                       | tss_l_sanc_ind_alt_fiimiil   |
      | 139-DbtrAddrssLn-tss_l_sanc_ind_alt_fiimiil#p4            | Remittance Invoicer Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_alt_fiimiil   |
      | 13-RemitInfUnstrctrd-tss_l_fraud_iban#p8                  | Remittance Information Unstructured against Local Fraud IBAN                      | tss_l_fraud_iban             |
      | 141-DbtrNm-tss_l_sanc_ind_alt_fil#p4                      | Debtor Name against Local Sanctions Individual Name                               | tss_l_sanc_ind_alt_fil       |
      | 142-CrdtrSchmNm-tss_l_sanc_ind_alt_fimil#p4               | Creditor Scheme Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_alt_fimil     |
      | 143-UltmtDbtrAddrssLn-tss_l_sanc_ind_alt_fimil#p8         | Ultimate Debtor Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_alt_fimil     |
      | 144-CrdtrCntctDtlsNm-tss_l_sanc_ind_alt_fl#p4             | Creditor Contact Details Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alt_fl        |
      | 144-CrdtrCntctDtlsNm-tss_l_sanc_ind_alt_fl#p4             | Remittance Creditor Reference against Local Sanctions Individual Name             | tss_l_sanc_ind_alt_fl        |
      | 144-CrdtrCntctDtlsNm-tss_l_sanc_ind_alt_fl#p4             | Return Reason Originator Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alt_fl        |
      | 147-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_alt_fmiil#p4     | Original Creditor Scheme Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_alt_fmiil     |
      | 147-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_alt_fmiil#p4     | Remittance Invoicee Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_alt_fmiil     |
      | 149-RemitInvcrNm-tss_l_sanc_ind_alt_fmil#p4               | Remittance Invoicer Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_alt_fmil      |
      | 150-RtrnRsnOrigAddrssLn-tss_l_sanc_ind_alt_fmil#p4        | Return Reason Originator Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_alt_fmil      |
      | 151-CrdtrAddrssLn-tss_l_sanc_ind_alt_fwl#p4               | Creditor Address Line against Local Sanctions Individual Name                     | tss_l_sanc_ind_alt_fwl       |
      | 151-CrdtrAddrssLn-tss_l_sanc_ind_alt_fwl#p4               | Remittance Additional Information against Local Sanctions Individual Name         | tss_l_sanc_ind_alt_fwl       |
      | 153-UltmtCrdtrNm-tss_l_sanc_ind_alt_fwl#p8                | Ultimate Creditor Name against Local Sanctions Individual Name                    | tss_l_sanc_ind_alt_fwl       |
      | 154-RemitInvcrAddrssLn-tss_l_sanc_ind_alt_miil#p4         | Remittance Invoicer Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_alt_miil      |
      | 155-UlmtDbtrCntctDtlsNm-tss_l_sanc_ind_alt_miil#p8        | Ultimate Debtor Contact Details Name against Local Sanctions Individual Name      | tss_l_sanc_ind_alt_miil      |
      | 156-CrdtrSchmAddrssLn-tss_l_sanc_ind_alt_mil#p4           | Creditor Scheme Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_alt_mil       |
      | 156-CrdtrSchmAddrssLn-tss_l_sanc_ind_alt_mil#p4           | Remittance Invoicee Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_alt_mil       |
      | 158-DbtrCntctDtlsNm-tss_l_sanc_ind_alt_ml#p4              | Debtor Contact Details Name against Local Sanctions Individual Name               | tss_l_sanc_ind_alt_ml        |
      | 159-RemitInvcAddrssLn-tss_l_sanc_ind_alt_mwl#p4           | Remittance Invoicee Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_alt_mwl       |
      | 132-UltmtDbtrNm-tss_l_sanc_ind_alias_mwl#p8               | Ultimate Debtor Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_alias_mwl     |
      | 15-RemitInfUnstrctrd-tss_l_sanc_aircraft_alias#p8         | Remittance Information Unstructured against Local Sanctions Aircraft Name         | tss_l_sanc_aircraft_alias    |
      | 160-UltmtDbtrNm-tss_l_sanc_ind_alt_mwl#p8                 | Ultimate Debtor Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_alt_mwl       |
#      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Creditor Account against Local Sanctions Individual BBAN                          | tss_l_sanc_ind_bban           |
#      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Debtor Account against Local Sanctions Individual BBAN                            | tss_l_sanc_ind_bban           |
#      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Header Settlement Account against Local Sanctions Individual BBAN                 | tss_l_sanc_ind_bban           |
#      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Original Debtor Account against Local Sanctions Individual BBAN                   | tss_l_sanc_ind_bban           |
#      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Original Settlement Account against Local Sanctions Individual BBAN               | tss_l_sanc_ind_bban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Creditor Account against Local Sanctions Individual IBAN                          | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Debtor Account against Local Sanctions Individual IBAN                            | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Header Settlement Account against Local Sanctions Individual IBAN                 | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Original Debtor Account against Local Sanctions Individual IBAN                   | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Original Settlement Account against Local Sanctions Individual IBAN               | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Remittance Additional Information against Local Sanctions Individual IBAN         | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Remittance Creditor Reference against Local Sanctions Individual IBAN             | tss_l_sanc_ind_iban           |
#      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Return Reason Additional Information against Local Sanctions Individual IBAN      | tss_l_sanc_ind_iban           |
      | 16-RtrnRsnAddInf-tss_l_sanc_aircraft_alias#p4             | Return Reason Additional Information against Local Sanctions Aircraft Name        | tss_l_sanc_aircraft_alias    |
#      | 173-RemitInfUnstrctrd-tss_l_sanc_ind_iban#p8               | Remittance Information Unstructured against Local Sanctions Individual IBAN       | tss_l_sanc_ind_iban           |
      | 175-CrdtrNm-tss_l_sanc_ind_maiden#p4                      | Creditor Name against Local Sanctions Individual Name                             | tss_l_sanc_ind_maiden        |
      | 175-CrdtrNm-tss_l_sanc_ind_maiden#p4                      | Remittance Invoicee Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_maiden        |
      | 175-CrdtrNm-tss_l_sanc_ind_maiden#p4                      | Remittance Invoicer Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_maiden        |
#      | 178-OrgnlCrdtrSchmAddrssLn-tss_l_sanc_ind_maiden_fiil      | Original Creditor Scheme Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_maiden_fiil    |
#      | 178-OrgnlCrdtrSchmAddrssLn-tss_l_sanc_ind_maiden_fiil      | Return Reason Originator Name against Local Sanctions Individual Name             | tss_l_sanc_ind_maiden_fiil    |
      | 17-RemitCrdtrRfrnc-tss_l_sanc_aircraft_alt#p4             | Remittance Creditor Reference against Local Sanctions Aircraft Name               | tss_l_sanc_aircraft_alt      |
#      | 180-UltmtCrdtrCntctDtlsNm-tss_l_sanc_ind_maiden_fiil#p8    | Ultimate Creditor Contact Details Name against Local Sanctions Individual Name    | tss_l_sanc_ind_maiden_fiil    |
#      | 181-CrdtrAddrssLn-tss_l_sanc_ind_maiden_fil#p4             | Creditor Address Line against Local Sanctions Individual Name                     | tss_l_sanc_ind_maiden_fil     |
#      | 181-CrdtrAddrssLn-tss_l_sanc_ind_maiden_fil#p4             | Debtor Name against Local Sanctions Individual Name                               | tss_l_sanc_ind_maiden_fil     |
#      | 183-RtrnRsnOrigAddrssLn-tss_l_sanc_ind_maiden_fil#p4       | Return Reason Originator Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_maiden_fil     |
#      | 184-CrdtrCntctDtlsNm-tss_l_sanc_ind_maiden_fl#p4           | Creditor Contact Details Name against Local Sanctions Individual Name             | tss_l_sanc_ind_maiden_fl      |
#      | 184-CrdtrCntctDtlsNm-tss_l_sanc_ind_maiden_fl#p4           | Creditor Scheme Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_maiden_fl      |
#      | 184-CrdtrCntctDtlsNm-tss_l_sanc_ind_maiden_fl#p4           | Remittance Invoicer Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_maiden_fl      |
#      | 187-RemitInvcCntctDtlsNm-tss_l_sanc_ind_maiden_fmiil#p4    | Remittance Invoicee Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_maiden_fmiil   |
#      | 188-RemitInvcrNm-tss_l_sanc_ind_maiden_fmil#p4             | Remittance Invoicer Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_maiden_fmil    |
#      | 189-CrdtrSchmAddrssLn-tss_l_sanc_ind_maiden_fwl#p4         | Creditor Scheme Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_maiden_fwl     |
#      | 189-CrdtrSchmAddrssLn-tss_l_sanc_ind_maiden_fwl#p4         | Original Creditor Scheme Name against Local Sanctions Individual Name             | tss_l_sanc_ind_maiden_fwl     |
      | 18-RemitAddInf-tss_l_sanc_aircraft_msn#p4                 | Remittance Additional Information against Local Sanctions Aircraft MSN            | tss_l_sanc_aircraft_msn      |
      | 18-RemitAddInf-tss_l_sanc_aircraft_msn#p4                 | Remittance Creditor Reference against Local Sanctions Aircraft MSN                | tss_l_sanc_aircraft_msn      |
      | 18-RemitAddInf-tss_l_sanc_aircraft_msn#p4                 | Return Reason Additional Information against Local Sanctions Aircraft MSN         | tss_l_sanc_aircraft_msn      |
#      | 191-UltmtCrdtrNm-tss_l_sanc_ind_maiden_fwl#p8              | Ultimate Creditor Name against Local Sanctions Individual Name                    | tss_l_sanc_ind_maiden_fwl     |
#      | 192-RemitAddInf-tss_l_sanc_ind_maiden_miil#p4              | Remittance Additional Information against Local Sanctions Individual Name         | tss_l_sanc_ind_maiden_miil    |
#      | 193-UltmtDbtrAddrssLn-tss_l_sanc_ind_maiden_miil#p8        | Ultimate Debtor Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_maiden_miil    |
#      | 193-UltmtDbtrAddrssLn-tss_l_sanc_ind_maiden_miil#p8        | Ultimate Debtor Contact Details Name against Local Sanctions Individual Name      | tss_l_sanc_ind_maiden_miil    |
#      | 195-RemitInvcNm-tss_l_sanc_ind_maiden_mil#p4               | Remittance Invoicee Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_maiden_mil     |
#      | 195-RemitInvcNm-tss_l_sanc_ind_maiden_mil#p4               | Return Reason Additional Information against Local Sanctions Individual Name      | tss_l_sanc_ind_maiden_mil     |
#      | 197-DbtrCntctDtlsNm-tss_l_sanc_ind_maiden_ml#p4            | Debtor Contact Details Name against Local Sanctions Individual Name               | tss_l_sanc_ind_maiden_ml      |
#      | 198-RemitInfUnstrctrd-tss_l_sanc_ind_maiden_ml#p8          | Remittance Information Unstructured against Local Sanctions Individual Name       | tss_l_sanc_ind_maiden_ml      |
#      | 198-RemitInfUnstrctrd-tss_l_sanc_ind_maiden_ml#p8          | Ultimate Creditor Address Line against Local Sanctions Individual Name            | tss_l_sanc_ind_maiden_ml      |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                            | Creditor Account against Local Fraud BBAN                                         | tss_l_fraud_bban             |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                            | Debtor Account against Local Fraud BBAN                                           | tss_l_fraud_bban             |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                            | Header Settlement Account against Local Fraud BBAN                                | tss_l_fraud_bban             |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                            | Original Debtor Account against Local Fraud BBAN                                  | tss_l_fraud_bban             |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                            | Original Settlement Account against Local Fraud BBAN                              | tss_l_fraud_bban             |
#      | 200-DbtrAddrssLn-tss_l_sanc_ind_maiden_mwl#p4              | Debtor Address Line against Local Sanctions Individual Name                       | tss_l_sanc_ind_maiden_mwl     |
#      | 200-DbtrAddrssLn-tss_l_sanc_ind_maiden_mwl#p4              | Remittance Creditor Reference against Local Sanctions Individual Name             | tss_l_sanc_ind_maiden_mwl     |
#      | 202-UltmtDbtrNm-tss_l_sanc_ind_maiden_mwl#p8               | Ultimate Debtor Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_maiden_mwl     |
      | 203-CrdtrNm-tss_l_sanc_ind_name#p4                        | Creditor Name against Local Sanctions Individual Name                             | tss_l_sanc_ind_name          |
      | 203-CrdtrNm-tss_l_sanc_ind_name#p4                        | Original Creditor Scheme Name against Local Sanctions Individual Name             | tss_l_sanc_ind_name          |
      | 205-RemitInfUnstrctrd-tss_l_sanc_ind_name#p8              | Remittance Information Unstructured against Local Sanctions Individual Name       | tss_l_sanc_ind_name          |
      | 206-RtrnRsnAddInf-tss_l_sanc_ind_fiil#p4                  | Return Reason Additional Information against Local Sanctions Individual Name      | tss_l_sanc_ind_name_fiil     |
      | 207-UltmtCrdtrAddrssLn-tss_l_sanc_ind_name_fiil#p8        | Ultimate Creditor Address Line against Local Sanctions Individual Name            | tss_l_sanc_ind_name_fiil     |
      | 208-UltmtCrdtrCnctDtlsNm-tss_l_sanc_ind_name_fiil#p8      | Ultimate Creditor Contact Details Name against Local Sanctions Individual Name    | tss_l_sanc_ind_name_fiil     |
      | 209-RemitInvcrCntctDtlsNm-tss_l_sanc_ind_name_fiimiil#p4  | Remittance Invoicer Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_name_fiimiil  |
      | 20-RemitInfUnstrctrd-tss_l_sanc_aircraft_msn#p8           | Remittance Information Unstructured against Local Sanctions Aircraft MSN          | tss_l_sanc_aircraft_msn      |
      | 210-DbrtAddrssLn-tss_l_sanc_ind_name_fil#p4               | Debtor Address Line against Local Sanctions Individual Name                       | tss_l_sanc_ind_name_fil      |
      | 210-DbrtAddrssLn-tss_l_sanc_ind_name_fil#p4               | Debtor Name against Local Sanctions Individual Name                               | tss_l_sanc_ind_name_fil      |
      | 212-CrdtrSchmNm-tss_l_sanc_ind_name_fimil#p4              | Creditor Scheme Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_name_fimil    |
      | 213-CrdtrCntctDtlsNm-tss_l_sanc_ind_name_fl#p4            | Creditor Contact Details Name against Local Sanctions Individual Name             | tss_l_sanc_ind_name_fl       |
      | 213-CrdtrCntctDtlsNm-tss_l_sanc_ind_name_fl#p4            | Remittance Creditor Reference against Local Sanctions Individual Name             | tss_l_sanc_ind_name_fl       |
      | 213-CrdtrCntctDtlsNm-tss_l_sanc_ind_name_fl#p4            | Return Reason Originator Name against Local Sanctions Individual Name             | tss_l_sanc_ind_name_fl       |
      | 216-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_name_fmiil#p4    | Original Creditor Scheme Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_name_fmiil    |
      | 216-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_name_fmiil#p4    | Remittance Invoicee Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_name_fmiil    |
      | 218-RemitInvcrNm-tss_l_sanc_ind_fmil#p4                   | Remittance Invoicer Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_name_fmil     |
      | 219-RtrnRsnOrigAddrssLn-tss_l_sanc_ind_name_fmil#p4       | Return Reason Originator Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_name_fmil     |
      | 220-CrdtrAddrssLn-tss_l_sanc_ind_name_fwl#p4              | Creditor Address Line against Local Sanctions Individual Name                     | tss_l_sanc_ind_name_fwl      |
      | 220-CrdtrAddrssLn-tss_l_sanc_ind_name_fwl#p4              | Remittance Additional Information against Local Sanctions Individual Name         | tss_l_sanc_ind_name_fwl      |
      | 222-UltmtCrdtrNm-tss_l_sanc_ind_name_fwl#p8               | Ultimate Creditor Name against Local Sanctions Individual Name                    | tss_l_sanc_ind_name_fwl      |
      | 223-RemitInvcrAddrssLn-tss_l_sanc_ind_miil#p4             | Remittance Invoicer Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_name_miil     |
      | 224-UlmtDbtrCntctDtlsNm-tss_l_sanc_ind_name_miil#p8       | Ultimate Debtor Contact Details Name against Local Sanctions Individual Name      | tss_l_sanc_ind_name_miil     |
      | 225-CrdtrSchmAddrssLn-tss_l_sanc_ind_name_mil#p4          | Creditor Scheme Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_name_mil      |
      | 225-CrdtrSchmAddrssLn-tss_l_sanc_ind_name_mil#p4          | Remittance Invoicee Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_name_mil      |
      | 227-DbtrCntctDtlsNm-tss_l_sanc_ind_name_ml#p4             | Debtor Contact Details Name against Local Sanctions Individual Name               | tss_l_sanc_ind_name_ml       |
      | 228-UltmtDbtrAddrssLn-tss_l_sanc_ind_name_ml#p8           | Ultimate Debtor Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_name_ml       |
      | 229-RemitInvcAddrssLn-tss_l_sanc_ind_name_mwl#p4          | Remittance Invoicee Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_name_mwl      |
      | 22-RemitAddInf-tss_l_sanc_aircraft_name#p4                | Remittance Additional Information against Local Sanctions Aircraft Name           | tss_l_sanc_aircraft_name     |
      | 230-UltmtDbtrNm-tss_l_sanc_ind_name_mwl#p8                | Ultimate Debtor Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_name_mwl      |
      | 231-RemitCrdtrRf-tss_l_sanc_ship_alias#p4                 | Remittance Creditor Reference against Local Sanctions Ship Name                   | tss_l_sanc_ship_alias        |
      | 232-RemitAddInf-tss_l_sanc_ship_alt#p4                    | Remittance Additional Information against Local Sanctions Ship Name               | tss_l_sanc_ship_alt          |
      | 232-RemitAddInf-tss_l_sanc_ship_alt#p4                    | Return Reason Additional Information against Local Sanctions Ship Name            | tss_l_sanc_ship_alt          |
      | 234-RemitAddInf-tss_l_sanc_ship_imo#p4                    | Remittance Additional Information against Local Sanctions Ship IMO                | tss_l_sanc_ship_imo          |
      | 234-RemitAddInf-tss_l_sanc_ship_imo#p4                    | Remittance Creditor Reference against Local Sanctions Ship IMO                    | tss_l_sanc_ship_imo          |
      | 234-RemitAddInf-tss_l_sanc_ship_imo#p4                    | Return Reason Additional Information against Local Sanctions Ship IMO             | tss_l_sanc_ship_imo          |
      | 236-RemitInfUnstrctrd-tss_l_sanc_ship_imo#p8              | Remittance Information Unstructured against Local Sanctions Ship IMO              | tss_l_sanc_ship_imo          |
      | 238-RemitAddInf-tss_l_sanc_ship_mmsi#p4                   | Remittance Additional Information against Local Sanctions Ship MMSI               | tss_l_sanc_ship_mmsi         |
      | 238-RemitAddInf-tss_l_sanc_ship_mmsi#p4                   | Remittance Creditor Reference against Local Sanctions Ship MMSI                   | tss_l_sanc_ship_mmsi         |
      | 238-RemitAddInf-tss_l_sanc_ship_mmsi#p4                   | Return Reason Additional Information against Local Sanctions Ship MMSI            | tss_l_sanc_ship_mmsi         |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Charges Information Party BIC against Local Sanctions Entity BIC6                 | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Creditor Agent BIC against Local Sanctions Entity BIC6                            | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Creditor BICORBEI against Local Sanctions Entity BIC6                             | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Creditor Scheme BICORBEI against Local Sanctions Entity BIC6                      | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Debtor Agent BIC against Local Sanctions Entity BIC6                              | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Debtor BICORBEI against Local Sanctions Entity BIC6                               | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Header Instructed Agent BIC against Local Sanctions Entity BIC6                   | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Header Instructing Agent BIC against Local Sanctions Entity BIC6                  | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Instructed Agent BIC against Local Sanctions Entity BIC6                          | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Original Creditor Scheme BICORBEI against Local Sanctions Entity BIC6             | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Original Debtor Agent BIC against Local Sanctions Entity BIC6                     | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Remittance Additional Information against Local Sanctions Entity BIC6             | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Remittance Creditor Reference against Local Sanctions Entity BIC6                 | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Remittance Invoicee BICORBEI against Local Sanctions Entity BIC6                  | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Return Reason Additional Information against Local Sanctions Entity BIC6          | tss_l_sanc_ent_bic6           |
#      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Return Reason Originator BICORBEI against Local Sanctions Entity BIC6             | tss_l_sanc_ent_bic6           |
      | 240-RemitInfUnstrctrd-tss_l_sanc_ship_mmsi#p8             | Remittance Information Unstructured against Local Sanctions Ship MMSI             | tss_l_sanc_ship_mmsi         |
      | 242-RemitInfUnstrctrd-tss_l_sanc_ship_name#p8             | Remittance Information Unstructured against Local Sanctions Ship Name             | tss_l_sanc_ship_name         |
      | 243-CrdtrSchmAddrssLn-tss_loc_b_alias#p4                  | Creditor Scheme Address Line against Location Name                                | tss_loc_b_alias              |
#      | 244-RtrnRsnOrgntrAddrssLn-tss_loc_b_alias#p4               | Return Reason Originator Address Line against Location Name                       | tss_loc_b_alias               |
#      | 414-RtrnRsnOrigAddrssLn-tss_g_sanc_ent_name#p4             | Return Reason Originator Address Line against Global Sanctions Entity Name        | tss_g_sanc_ent_name           |
#      | 246-UltmtDbtrCntctDtlsNm-tss_loc_b_alias#p8                | Ultimate Debtor Contact Details Name against Location Name                        | tss_loc_b_alias               |
#      | 246-UltmtDbtrCntctDtlsNm-tss_loc_b_alias#p8                | Ultimate Debtor Private Issuer against Location Name                              | tss_loc_b_alias               |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Creditor BICORBEI against Location ISO                                            | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Instructed Agent BIC against Location ISO                                         | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Original Creditor Scheme Country against Location ISO                             | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Original Debtor Agent BIC against Location ISO                                    | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Remittance Invoicee BICORBEI against Location ISO                                 | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Remittance Invoicee Country of Residence against Location ISO                     | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Remittance Invoicer Organization Issuer against Location ISO                      | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Return Reason Additional Information against Location Name                        | tss_loc_b_name                |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Return Reason Originator BICORBEI against Location ISO                            | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Return Reason Originator Country of Residence against Location ISO                | tss_loc_b_iso                 |
#      | 258-UltmtCrdtrPrvtIssr-tss_loc_b_iso#p8                    | Ultimate Creditor Private Issuer against Location ISO                             | tss_loc_b_iso                 |
#      | 258-UltmtCrdtrPrvtIssr-tss_loc_b_iso#p8                    | Ultimate Debtor Country against Location ISO                                      | tss_loc_b_iso                 |
#      | 258-UltmtCrdtrPrvtIssr-tss_loc_b_iso#p8                    | Ultimate Debtor Private Issuer against Location ISO                               | tss_loc_b_iso                 |
      | 261-DbtrAddrssLn-tss_loc_b_name#p4                        | Debtor Address Line against Location Name                                         | tss_loc_b_name               |
      | 261-DbtrAddrssLn-tss_loc_b_name#p4                        | Remittance Invoicee Town Name against Location Name                               | tss_loc_b_name               |
      | 261-DbtrAddrssLn-tss_loc_b_name#p4                        | Remittance Invoicer Contact Details Name against Location Name                    | tss_loc_b_name               |
      | 261-DbtrAddrssLn-tss_loc_b_name#p4                        | Remittance Invoicer Organization Issuer against Location Name                     | tss_loc_b_name               |
      | 262-RemitInfUnstrctrd-tss_loc_b_name#p8                   | Remittance Information Unstructured against Location Name                         | tss_loc_b_name               |
      | 262-RemitInfUnstrctrd-tss_loc_b_name#p8                   | Ultimate Creditor Contact Details Name against Location Name                      | tss_loc_b_name               |
      | 262-RemitInfUnstrctrd-tss_loc_b_name#p8                   | Ultimate Creditor Private Issuer against Location Name                            | tss_loc_b_name               |
      | 268-OrgnlCrdtrSchmAddrsLn-tss_loc_c_alias#p4              | Original Creditor Scheme Address Line against Location Name                       | tss_loc_c_alias              |
      | 268-OrgnlCrdtrSchmAddrsLn-tss_loc_c_alias#p4              | Original Creditor Scheme Town Name against Location Name                          | tss_loc_c_alias              |
      | 268-OrgnlCrdtrSchmAddrsLn-tss_loc_c_alias#p4              | Remittance Invoicer Address Line against Location Name                            | tss_loc_c_alias              |
      | 268-OrgnlCrdtrSchmAddrsLn-tss_loc_c_alias#p4              | Return Reason Additional Information against Location Name                        | tss_loc_c_alias              |
      | 272-UltmtDbtrNm-tss_loc_c_alias#p8                        | Ultimate Debtor Name against Location Name                                        | tss_loc_c_alias              |
      | 272-UltmtDbtrNm-tss_loc_c_alias#p8                        | Ultimate Debtor Organization Issuer against Location Name                         | tss_loc_c_alias              |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Charges Information Party BIC against Location ISO                                | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Creditor Scheme Country against Location ISO                                      | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Debtor Country against Location ISO                                               | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Header Instructed Agent BIC against Location ISO                                  | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Original Creditor Scheme BICORBEI against Location ISO                            | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Original Creditor Scheme Country of Residence against Location ISO                | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Remittance Additional Information against Location Name                           | tss_loc_c_name                |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Remittance Invoicee Private Issuer against Location ISO                           | tss_loc_c_iso                 |
      | 433-RtrnRsnOrigAddrssLn-tss_g_sanc_ind_alias_fil#p4       | Return Reason Originator Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_alias_fil     |
#      | 283-UltmtCrdtrOrgIssr-tss_loc_c_iso#p8                     | Ultimate Creditor Organization Issuer against Location ISO                        | tss_loc_c_iso                 |
#      | 283-UltmtCrdtrOrgIssr-tss_loc_c_iso#p8                     | Ultimate Debtor BICORBEI against Location ISO                                     | tss_loc_c_iso                 |
#      | 283-UltmtCrdtrOrgIssr-tss_loc_c_iso#p8                     | Ultimate Debtor Country of Residence against Location ISO                         | tss_loc_c_iso                 |
#      | 283-UltmtCrdtrOrgIssr-tss_loc_c_iso#p8                     | Ultimate Debtor Organization Issuer against Location ISO                          | tss_loc_c_iso                 |
      | 287-RemitInvcPrvtIssr-tss_loc_c_name#p4                   | Remittance Invoicee Private Issuer against Location Name                          | tss_loc_c_name               |
      | 287-RemitInvcPrvtIssr-tss_loc_c_name#p4                   | Remittance Invoicer Name against Location Name                                    | tss_loc_c_name               |
#      | 461-RtrnRsnOrigAddrssLn-tss_g_sanc_ind_alt_fil#p4          | Return Reason Originator Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_alt_fil        |
#      | 290-UltmtCrdtrAddrssLn-tss_loc_c_name#p8                   | Ultimate Creditor Address Line against Location Name                              | tss_loc_c_name                |
      | 291-UltmtCrdtrNm-tss_loc_c_name#p8                        | Ultimate Creditor Name against Location Name                                      | tss_loc_c_name               |
#      | 292-UltmtCrdtrOrgIssr-tss_loc_c_name#p8                    | Ultimate Creditor Organization Issuer against Location Name                       | tss_loc_c_name                |
#      | 292-UltmtCrdtrOrgIssr-tss_loc_c_name#p8                    | Ultimate Debtor Town Name against Location Name                                   | tss_loc_c_name                |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                     | Creditor Scheme Town Name against Location Name                                   | tss_loc_o_alias              |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                     | Debtor Contact Details Name against Location Name                                 | tss_loc_o_alias              |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                     | Debtor Private Issuer against Location Name                                       | tss_loc_o_alias              |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                     | Original Creditor Scheme Name against Location Name                               | tss_loc_o_alias              |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                     | Remittance Additional Information against Location Name                           | tss_loc_o_alias              |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                     | Remittance Invoicee Address Line against Location Name                            | tss_loc_o_alias              |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Creditor Country of Residence against Location ISO                                | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Creditor Private Issuer against Location ISO                                      | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Creditor Scheme BICORBEI against Location ISO                                     | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Creditor Scheme Country of Residence against Location ISO                         | tss_loc_o_iso                 |
#      | 300b-CrdtrCntrRsdnc-tss_loc_o_iso#p4                       | Debtor Agent BIC against Location ISO                                             | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Debtor BICORBEI against Location ISO                                              | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Debtor Country of Residence against Location ISO                                  | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Debtor Private Issuer against Location ISO                                        | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Instructing Agent BIC against Location ISO                                        | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Remittance Invoicee Organization Issuer against Location ISO                      | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Remittance Invoicer Country against Location ISO                                  | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Remittance Referred Issuer against Location ISO                                   | tss_loc_o_iso                 |
#      | 312-UltmtCrdtrCntr-tss_loc_o_iso#p8                        | Ultimate Creditor Country against Location ISO                                    | tss_loc_o_iso                 |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Creditor Address Line against Location Name                                       | tss_loc_o_name                |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Creditor Contact Details Name against Location Name                               | tss_loc_o_name                |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Creditor Private Issuer against Location Name                                     | tss_loc_o_name                |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Debtor Town Name against Location Name                                            | tss_loc_o_name                |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Remittance Invoicee Contact Details Name against Location Name                    | tss_loc_o_name                |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Remittance Invoicee Organization Issuer against Location Name                     | tss_loc_o_name                |
#      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Remittance Referred Issuer against Location Name                                  | tss_loc_o_name                |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                       | Creditor Account against Global Fraud BBAN                                        | tss_g_fraud_bban             |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                        | Creditor Account against Global Fraud IBAN                                        | tss_g_fraud_iban             |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                       | Debtor Account against Global Fraud BBAN                                          | tss_g_fraud_bban             |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                        | Debtor Account against Global Fraud IBAN                                          | tss_g_fraud_iban             |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                       | Header Settlement Account against Global Fraud BBAN                               | tss_g_fraud_bban             |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                        | Header Settlement Account against Global Fraud IBAN                               | tss_g_fraud_iban             |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                        | Remittance Additional Information against Global Fraud IBAN                       | tss_g_fraud_iban             |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                        | Remittance Creditor Reference against Global Fraud IBAN                           | tss_g_fraud_iban             |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                       | Original Debtor Account against Global Fraud BBAN                                 | tss_g_fraud_bban             |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                       | Original Settlement Account against Global Fraud BBAN                             | tss_g_fraud_bban             |
      | 330-OrgDbtrAcct-tss_g_fraud_iban#p4                       | Original Debtor Account against Global Fraud IBAN                                 | tss_g_fraud_iban             |
      | 330-OrgDbtrAcct-tss_g_fraud_iban#p4                       | Original Settlement Account against Global Fraud IBAN                             | tss_g_fraud_iban             |
      | 334-RemitInfUnstrctrd-tss_g_fraud_iban#p8                 | Remittance Information Unstructured against Global Fraud IBAN                     | tss_g_fraud_iban             |
      | 335-RtrnRsnAddInf-tss_g_fraud_bban#p4                     | Return Reason Additional Information against Global Fraud IBAN                    | tss_g_fraud_iban             |
      | 336-RemitCrdtRef-tss_g_sanc_aircraft_alias#4              | Remittance Creditor Reference against Global Sanctions Aircraft Name              | tss_g_sanc_aircraft_alias    |
      | 337-RemitAddInf-tss_g_sanc_aircraft_alt#p4                | Remittance Additional Information against Global Sanctions Aircraft Name          | tss_g_sanc_aircraft_alt      |
      | 338-RemitAddInf-tss_g_sanc_aircraft_msn#p4                | Remittance Additional Information against Global Sanctions Aircraft MSN           | tss_g_sanc_aircraft_msn      |
      | 338-RemitAddInf-tss_g_sanc_aircraft_msn#p4                | Remittance Creditor Reference against Global Sanctions Aircraft MSN               | tss_g_sanc_aircraft_msn      |
      | 338-RemitAddInf-tss_g_sanc_aircraft_msn#p4                | Return Reason Additional Information against Global Sanctions Aircraft MSN        | tss_g_sanc_aircraft_msn      |
      | 340-RemitInfUnstrctrd-tss_g_sanc_aircraft_msn#p8          | Remittance Information Unstructured against Global Sanctions Aircraft MSN         | tss_g_sanc_aircraft_msn      |
      | 342-RemitInfUnstrctrd-tss_g_sanc_aircraft_name#p8         | Remittance Information Unstructured against Global Sanctions Aircraft Name        | tss_g_sanc_aircraft_name     |
      | 343-RtrnRsnAddInf-tss_g_sanc_aircraft_name#p4             | Return Reason Additional Information against Global Sanctions Aircraft Name       | tss_g_sanc_aircraft_name     |
      | 344-CrdtrAddrLn-tss_g_sanc_ent_alt#p4                     | Creditor Address Line against Global Sanctions Entity Name                        | tss_g_sanc_ent_alt           |
      | 344-CrdtrAddrLn-tss_g_sanc_ent_alt#p4                     | Debtor Address Line against Global Sanctions Entity Name                          | tss_g_sanc_ent_alt           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Contact Details Name against Global Sanctions Entity Name                | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Name against Global Sanctions Entity Name                                | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Organization Issuer against Global Sanctions Entity Name                 | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Private Issuer against Global Sanctions Entity Name                      | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Scheme Address Line against Global Sanctions Entity Name                 | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Scheme Name against Global Sanctions Entity Name                         | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Debtor Organization Issuer against Global Sanctions Entity Name                   | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Debtor Private Issuer against Global Sanctions Entity Name                        | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Original Creditor Scheme Address Line against Global Sanctions Entity Name        | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Original Creditor Scheme Name against Global Sanctions Entity Name                | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Additional Information against Global Sanctions Entity Name            | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Creditor Reference against Global Sanctions Entity Name                | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Creditor Reference Issuer against Global Sanctions Entity Name         | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicee Address Line against Global Sanctions Entity Name             | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicee Contact Details Name against Global Sanctions Entity Name     | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicee Organization Issuer against Global Sanctions Entity Name      | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicee Private Issuer against Global Sanctions Entity Name           | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Address Line against Global Sanctions Entity Name             | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Contact Details Name against Global Sanctions Entity Name     | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Name against Global Sanctions Entity Name                     | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Organization Issuer against Global Sanctions Entity Name      | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Private Issuer against Global Sanctions Entity Name           | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Referred Issuer against Global Sanctions Entity Name                   | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Return Reason Additional Information against Global Sanctions Entity Name         | tss_g_sanc_ent_name           |
#      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Return Reason Originator Name against Global Sanctions Entity Name                | tss_g_sanc_ent_name           |
      | 352-DbtrCntctDtlsNm-tss_g_sanc_ent_alias#p4               | Debtor Contact Details Name against Global Sanctions Entity Name                  | tss_g_sanc_ent_alias         |
      | 352-DbtrCntctDtlsNm-tss_g_sanc_ent_alias#p4               | Debtor Name against Global Sanctions Entity Name                                  | tss_g_sanc_ent_alias         |
      | 352-DbtrCntctDtlsNm-tss_g_sanc_ent_alias#p4               | Remittance Invoicee Name against Global Sanctions Entity Name                     | tss_g_sanc_ent_alias         |
#      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                        | Creditor Account against Global Sanctions Entity BBAN                             | tss_g_sanc_ent_bban           |
#      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                        | Debtor Account against Global Sanctions Entity BBAN                               | tss_g_sanc_ent_bban           |
#      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                        | Header Settlement Account against Global Sanctions Entity BBAN                    | tss_g_sanc_ent_bban           |
#      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                        | Original Debtor Account against Global Sanctions Entity BBAN                      | tss_g_sanc_ent_bban           |
#      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                        | Original Settlement Account against Global Sanctions Entity BBAN                  | tss_g_sanc_ent_bban           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Charges Information Party BIC against Global Sanctions Entity BIC6                | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Creditor Agent BIC against Global Sanctions Entity BIC6                           | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Creditor BICORBEI against Global Sanctions Entity BIC6                            | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Creditor Scheme BICORBEI against Global Sanctions Entity BIC6                     | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Debtor Agent BIC against Global Sanctions Entity BIC6                             | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Debtor BICORBEI against Global Sanctions Entity BIC6                              | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Header Instructed Agent BIC against Global Sanctions Entity BIC6                  | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Instructed Agent BIC against Global Sanctions Entity BIC6                         | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Original Creditor Scheme BICORBEI against Global Sanctions Entity BIC6            | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Original Debtor Agent BIC against Global Sanctions Entity BIC6                    | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Remittance Additional Information against Global Sanctions Entity BIC6            | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Remittance Creditor Reference against Global Sanctions Entity BIC6                | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Remittance Invoicee BICORBEI against Global Sanctions Entity BIC6                 | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Return Reason Additional Information against Global Sanctions Entity BIC6         | tss_g_sanc_ent_bic6           |
#      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Return Reason Originator BICORBEI against Global Sanctions Entity BIC6            | tss_g_sanc_ent_bic6           |
      | 373-RemitInfUnstrctrd-tss_g_sanc_ent_bic6#p8              | Remittance Information Unstructured against Global Sanctions Entity BIC6          | tss_g_sanc_ent_bic6          |
      | 373-RemitInfUnstrctrd-tss_g_sanc_ent_bic6#p8              | Ultimate Creditor BICORBEI against Global Sanctions Entity BIC6                   | tss_g_sanc_ent_bic6          |
      | 373-RemitInfUnstrctrd-tss_g_sanc_ent_bic6#p8              | Ultimate Debtor BICORBEI against Global Sanctions Entity BIC6                     | tss_g_sanc_ent_bic6          |
      | 37-RemitInfUnstrctrd-tss_l_sanc_ent_bic6#p8               | Remittance Information Unstructured against Local Sanctions Entity BIC6           | tss_l_sanc_ent_bic6          |
      | 37-RemitInfUnstrctrd-tss_l_sanc_ent_bic6#p8               | Ultimate Creditor BICORBEI against Local Sanctions Entity BIC6                    | tss_l_sanc_ent_bic6          |
      | 37-RemitInfUnstrctrd-tss_l_sanc_ent_bic6#p8               | Ultimate Debtor BICORBEI against Local Sanctions Entity BIC6                      | tss_l_sanc_ent_bic6          |
#      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Creditor Account against Global Sanctions Entity IBAN                             | tss_g_sanc_ent_iban           |
#      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Debtor Account against Global Sanctions Entity IBAN                               | tss_g_sanc_ent_iban           |
#      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Header Settlement Account against Global Sanctions Entity IBAN                    | tss_g_sanc_ent_iban           |
#      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Original Debtor Account against Global Sanctions Entity IBAN                      | tss_g_sanc_ent_iban           |
#      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Original Settlement Account against Global Sanctions Entity IBAN                  | tss_g_sanc_ent_iban           |
#      | 385-RemitAddInf-tss_g_sanc_ent_iban#p8IN                   | Remittance Additional Information against Global Sanctions Entity IBAN            | tss_g_sanc_ent_iban           |
#      | 385-RemitAddInf-tss_g_sanc_ent_iban#p8IN                   | Remittance Creditor Reference against Global Sanctions Entity IBAN                | tss_g_sanc_ent_iban           |
#      | 387-RemitInfUnstrctrd-tss_g_sanc_ent_iban#p8               | Remittance Information Unstructured against Global Sanctions Entity IBAN          | tss_g_sanc_ent_iban           |
#      | 388-RemitAddInf-tss_g_sanc_ent_iban#p4                     | Return Reason Additional Information against Global Sanctions Entity IBAN         | tss_g_sanc_ent_iban           |
      | 389-RemitAddInf-tss_g_sanc_ent_isin#p4                    | Remittance Additional Information against Global Sanctions Entity ISIN            | tss_g_sanc_ent_isin          |
      | 389-RemitAddInf-tss_g_sanc_ent_isin#p4                    | Remittance Creditor Reference against Global Sanctions Entity ISIN                | tss_g_sanc_ent_isin          |
      | 389-RemitAddInf-tss_g_sanc_ent_isin#p4                    | Return Reason Additional Information against Global Sanctions Entity ISIN         | tss_g_sanc_ent_isin          |
      | 391-RemitInfUnstrctrd-tss_g_sanc_ent_isin#p8              | Remittance Information Unstructured against Global Sanctions Entity ISIN          | tss_g_sanc_ent_isin          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Remittance Information Unstructured against Global Sanctions Entity Name          | tss_g_sanc_ent_name          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Ultimate Creditor Contact Details Name against Global Sanctions Entity Name       | tss_g_sanc_ent_name          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Ultimate Creditor Name against Global Sanctions Entity Name                       | tss_g_sanc_ent_name          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Ultimate Creditor Organization Issuer against Global Sanctions Entity Name        | tss_g_sanc_ent_name          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Ultimate Creditor Private Issuer against Global Sanctions Entity Name             | tss_g_sanc_ent_name          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Ultimate Debtor Organization Issuer against Global Sanctions Entity Name          | tss_g_sanc_ent_name          |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8              | Ultimate Debtor Private Issuer against Global Sanctions Entity Name               | tss_g_sanc_ent_name          |
#      | 502-RtrnRsnOrigAddrssLn-tss_g_sanc_ind_maiden_fil#p4       | Return Reason Originator Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_maiden_fil     |
      | 530-RtrnRsnOrigAddrssLn-tss_g_sanc_ind_name_fil#p4        | Return Reason Originator Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_name_fil      |
#      | 417-UltmtCrdtrAddrssLn-tss_g_sanc_ent_alt#p8               | Ultimate Creditor Address Line against Global Sanctions Entity Name               | tss_g_sanc_ent_alt            |
#      | 417-UltmtCrdtrAddrssLn-tss_g_sanc_ent_alt#p8               | Ultimate Debtor Address Line against Global Sanctions Entity Name                 | tss_g_sanc_ent_alt            |
      | 423-UltmtDbtrCntctDtlsNm-tss_g_sanc_ent_alias#p8          | Ultimate Debtor Contact Details Name against Global Sanctions Entity Name         | tss_g_sanc_ent_alias         |
      | 423-UltmtDbtrCntctDtlsNm-tss_g_sanc_ent_alias#p8          | Ultimate Debtor Name against Global Sanctions Entity Name                         | tss_g_sanc_ent_alias         |
      | 427-CrdtAddrssLn-tss_g_sanc_ind_alias#p4                  | Creditor Address Line against Global Sanctions Individual Name                    | tss_g_sanc_ind_alias         |
      | 427-CrdtAddrssLn-tss_g_sanc_ind_alias#p4                  | Original Creditor Scheme Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alias         |
      | 429-UltmtDbtrCntctDtlsNm-tss_g_sanc_ind_alias#p8          | Ultimate Debtor Contact Details Name against Global Sanctions Individual Name     | tss_g_sanc_ind_alias         |
      | 430-RtrnRsnAddInf-tss_g_sanc_ind_alias_fiil#p4            | Return Reason Additional Information against Global Sanctions Individual Name     | tss_g_sanc_ind_alias_fiil    |
      | 431-RemitInvCntctDtlsNm-tss_g_sanc_ind_alias_fiimiil#p4   | Remittance Invoicer Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_alias_fiimiil |
      | 432-RemitInfUnstrctrd-tss_g_sanc_ind_alias_fil#p8         | Remittance Information Unstructured against Global Sanctions Individual Name      | tss_g_sanc_ind_alias_fil     |
      | 98-RtrnRsnOrigAddrssLn-tss_l_sanc_ent_name#p4             | Return Reason Originator Address Line against Local Sanctions Entity Name         | tss_l_sanc_ent_name          |
      | 434-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_alias_fimil#p4  | Original Creditor Scheme Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_alias_fimil   |
      | 434-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_alias_fimil#p4  | Remittance Invoicer Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_alias_fimil   |
      | 436-UltmtDbtrAddrssLn-tss_g_sanc_ind_alias_fimil#p8       | Ultimate Debtor Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_alias_fimil   |
      | 437-CrdtCntctDtlsNm-tss_g_sanc_ind_alias_fl#p4            | Creditor Contact Details Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alias_fl      |
      | 437-CrdtCntctDtlsNm-tss_g_sanc_ind_alias_fl#p4            | Remittance Additional Information against Global Sanctions Individual Name        | tss_g_sanc_ind_alias_fl      |
      | 439-UltmtDbtrNm-tss_g_sanc_ind_alias_fl#p8                | Ultimate Debtor Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_alias_fl      |
      | 440-DbtrNm-tss_g_sanc_ind_alias_fmiil#p4                  | Debtor Name against Global Sanctions Individual Name                              | tss_g_sanc_ind_alias_fmiil   |
      | 441-UltmtCrdtrNm-tss_g_sanc_ind_alias_fmiil#p8            | Ultimate Creditor Name against Global Sanctions Individual Name                   | tss_g_sanc_ind_alias_fmiil   |
      | 442-RemitInvcrAddrssLn-tss_g_sanc_ind_alias_fmil#p4       | Remittance Invoicer Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_alias_fmil    |
      | 443-CrdtNm-tss_g_sanc_ind_alias_fwl#p4                    | Creditor Name against Global Sanctions Individual Name                            | tss_g_sanc_ind_alias_fwl     |
      | 443-CrdtNm-tss_g_sanc_ind_alias_fwl#p4                    | Remittance Creditor Reference against Global Sanctions Individual Name            | tss_g_sanc_ind_alias_fwl     |
      | 445-DbtrAddrssLn-tss_g_sanc_ind_alias_miil#p4             | Debtor Address Line against Global Sanctions Individual Name                      | tss_g_sanc_ind_alias_miil    |
      | 445-DbtrAddrssLn-tss_g_sanc_ind_alias_miil#p4             | Remittance Invoicee Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_alias_miil    |
      | 447-UltmtCrdtrAddrssLn-tss_g_sanc_ind_alias_miil#p8       | Ultimate Creditor Address Line against Global Sanctions Individual Name           | tss_g_sanc_ind_alias_miil    |
      | 448-DbtrCntctDtlsNm-tss_g_sanc_ind_alias_mil#p4           | Debtor Contact Details Name against Global Sanctions Individual Name              | tss_g_sanc_ind_alias_mil     |
      | 449-UltmtCrdtrCntctDtlsNm-tss_g_sanc_ind_alias_mil#p8     | Ultimate Creditor Contact Details Name against Global Sanctions Individual Name   | tss_g_sanc_ind_alias_mil     |
      | 44-RemitAddInf-tss_l_sanc_ent_isin#p4                     | Remittance Additional Information against Local Sanctions Entity ISIN             | tss_l_sanc_ent_isin          |
      | 44-RemitAddInf-tss_l_sanc_ent_isin#p4                     | Remittance Creditor Reference against Local Sanctions Entity ISIN                 | tss_l_sanc_ent_isin          |
      | 44-RemitAddInf-tss_l_sanc_ent_isin#p4                     | Return Reason Additional Information against Local Sanctions Entity ISIN          | tss_l_sanc_ent_isin          |
      | 450-CrdtSchmAddrssLn-tss_g_sanc_ind_alias_ml#p4           | Creditor Scheme Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_alias_ml      |
      | 450-CrdtSchmAddrssLn-tss_g_sanc_ind_alias_ml#p4           | Remittance Invoicee Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_alias_ml      |
      | 450-CrdtSchmAddrssLn-tss_g_sanc_ind_alias_ml#p4           | Return Reason Originator Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alias_ml      |
      | 453-CrdtSchmNm-tss_g_sanc_ind_alias_mwl#p4                | Creditor Scheme Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_alias_mwl     |
      | 453-CrdtSchmNm-tss_g_sanc_ind_alias_mwl#p4                | Remittance Invoicee Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_alias_mwl     |
      | 455-CrdtrAddrssLn-tss_g_sanc_ind_alt#p4                   | Creditor Address Line against Global Sanctions Individual Name                    | tss_g_sanc_ind_alt           |
      | 455-CrdtrAddrssLn-tss_g_sanc_ind_alt#p4                   | Original Creditor Scheme Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alt           |
      | 457-UltmtDbtrCntctDtlsNm-tss_g_sanc_ind_alt#p8            | Ultimate Debtor Contact Details Name against Global Sanctions Individual Name     | tss_g_sanc_ind_alt           |
      | 458-RtrnRsnAddInf-tss_g_sanc_ind_alt_fiil#p4              | Return Reason Additional Information against Global Sanctions Individual Name     | tss_g_sanc_ind_alt_fiil      |
      | 459-RemitInvcrCntctDtlsNm-tss_g_sanc_ind_alt_fiimiil#p4   | Remittance Invoicer Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_alt_fiimiil   |
      | 460-RemitInfUnstrctrd-tss_g_sanc_ind_alt_fil#p8           | Remittance Information Unstructured against Global Sanctions Individual Name      | tss_g_sanc_ind_alt_fil       |
#      | 282-RtrnRsnOrigPrvtIssr-tss_loc_c_iso#p4                   | Return Reason Originator Private Issuer against Location ISO                      | tss_loc_c_iso                 |
      | 462-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_alt_fimil#p4    | Original Creditor Scheme Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_alt_fimil     |
      | 462-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_alt_fimil#p4    | Remittance Invoicer Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_alt_fimil     |
      | 464-UltmtDbtrAddrssLn-tss_g_sanc_ind_alt_fimil#p8         | Ultimate Debtor Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_alt_fimil     |
#      | 465-DbtrCntctDtlsNm-tss_g_sanc_ind_alt_fl#p4               | Creditor Contact Details Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alt_fl         |
#      | 465-DbtrCntctDtlsNm-tss_g_sanc_ind_alt_fl#p4               | Remittance Additional Information against Global Sanctions Individual Name        | tss_g_sanc_ind_alt_fl         |
      | 467-UltmtDbtrNm-tss_g_sanc_ind_alt_fl#p8                  | Ultimate Debtor Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_alt_fl        |
      | 468-DbtrNm-tss_g_sanc_ind_alt_fmiil#p4                    | Debtor Name against Global Sanctions Individual Name                              | tss_g_sanc_ind_alt_fmiil     |
#      | 469-UltmtCrdtrNm-tss_g_sanc_ind_alt_fmiil#p8               | Ultimate Creditor Name against Global Sanctions Individual Name                   | tss_g_sanc_ind_alt_fmiil      |
      | 46-RemitInfUnstrctrd-tss_l_sanc_ent_isin#p8               | Remittance Information Unstructured against Local Sanctions Entity ISIN           | tss_l_sanc_ent_isin          |
      | 470-RemitInvcrAddrssLn-tss_g_sanc_ind_alt_fmil#p4         | Remittance Invoicer Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_alt_fmil      |
      | 471-CrdtrNm-tss_g_sanc_ind_alt_fwl#p4                     | Creditor Name against Global Sanctions Individual Name                            | tss_g_sanc_ind_alt_fwl       |
      | 471-CrdtrNm-tss_g_sanc_ind_alt_fwl#p4                     | Remittance Creditor Reference against Global Sanctions Individual Name            | tss_g_sanc_ind_alt_fwl       |
      | 473-DbtrAddrssLn-tss_g_sanc_ind_alt_miil#p4               | Debtor Address Line against Global Sanctions Individual Name                      | tss_g_sanc_ind_alt_miil      |
      | 473-DbtrAddrssLn-tss_g_sanc_ind_alt_miil#p4               | Remittance Invoicee Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_alt_miil      |
      | 475-UltmtCrdtrAddrssLn-tss_g_sanc_ind_alt_miil#p8         | Ultimate Creditor Address Line against Global Sanctions Individual Name           | tss_g_sanc_ind_alt_miil      |
      | 476-DbtrCntctDtlsNm-tss_g_sanc_ind_alt_mil#p4             | Debtor Contact Details Name against Global Sanctions Individual Name              | tss_g_sanc_ind_alt_mil       |
      | 477-UltmtCrdtrCntctDtlsNm-tss_g_sanc_ind_alt_mil#p8       | Ultimate Creditor Contact Details Name against Global Sanctions Individual Name   | tss_g_sanc_ind_alt_mil       |
      | 478-CrdtrSchmAddrssLn-tss_g_sanc_ind_alt_ml#p4            | Creditor Scheme Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_alt_ml        |
      | 478-CrdtrSchmAddrssLn-tss_g_sanc_ind_alt_ml#p4            | Remittance Invoicee Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_alt_ml        |
      | 478-CrdtrSchmAddrssLn-tss_g_sanc_ind_alt_ml#p4            | Return Reason Originator Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alt_ml        |
      | 481-CrdtSchmNm-tss_g_sanc_ind_alt_mwl#p4                  | Creditor Scheme Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_alt_mwl       |
      | 481-CrdtSchmNm-tss_g_sanc_ind_alt_mwl#p4                  | Remittance Invoicee Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_alt_mwl       |
#      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Creditor Account against Global Sanctions Individual BBAN                         | tss_g_sanc_ind_bban           |
#      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Debtor Account against Global Sanctions Individual BBAN                           | tss_g_sanc_ind_bban           |
#      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Header Settlement Account against Global Sanctions Individual BBAN                | tss_g_sanc_ind_bban           |
#      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Original Debtor Account against Global Sanctions Individual BBAN                  | tss_g_sanc_ind_bban           |
#      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Original Settlement Account against Global Sanctions Individual BBAN              | tss_g_sanc_ind_bban           |
#      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Creditor Account against Global Sanctions Individual IBAN                         | tss_g_sanc_ind_iban           |
#      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Debtor Account against Global Sanctions Individual IBAN                           | tss_g_sanc_ind_iban           |
#      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Header Settlement Account against Global Sanctions Individual IBAN                | tss_g_sanc_ind_iban           |
#      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Original Debtor Account against Global Sanctions Individual IBAN                  | tss_g_sanc_ind_iban           |
#      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Original Settlement Account against Global Sanctions Individual IBAN              | tss_g_sanc_ind_iban           |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4               | Creditor Contact Details Name against Local Sanctions Entity Name                 | tss_l_sanc_ent_alias         |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4               | Creditor Scheme Address Line against Local Sanctions Entity Name                  | tss_l_sanc_ent_alias         |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4               | Creditor Scheme Name against Local Sanctions Entity Name                          | tss_l_sanc_ent_alias         |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4               | Remittance Creditor Reference against Local Sanctions Entity Name                 | tss_l_sanc_ent_alias         |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4               | Remittance Invoicer Organization Issuer against Local Sanctions Entity Name       | tss_l_sanc_ent_alias         |
#      | 492-RemitAddInf-tss_g_sanc_ind_iban#p8IN                   | Remittance Additional Information against Global Sanctions Individual IBAN        | tss_g_sanc_ind_iban           |
#      | 492-RemitAddInf-tss_g_sanc_ind_iban#p8IN                   | Remittance Creditor Reference against Global Sanctions Individual IBAN            | tss_g_sanc_ind_iban           |
#      | 494-RemitInfUnstrctrd-tss_g_sanc_ind_iban#p8               | Remittance Information Unstructured against Global Sanctions Individual IBAN      | tss_g_sanc_ind_iban           |
#      | 495-RemitAddInf-tss_g_sanc_ind_iban#p4                     | Return Reason Additional Information against Global Sanctions Individual IBAN     | tss_g_sanc_ind_iban           |
      | 496-CrdtAddrssLn-tss_g_sanc_ind_maiden#p4                 | Creditor Address Line against Global Sanctions Individual Name                    | tss_g_sanc_ind_maiden        |
      | 496-CrdtAddrssLn-tss_g_sanc_ind_maiden#p4                 | Original Creditor Scheme Name against Global Sanctions Individual Name            | tss_g_sanc_ind_maiden        |
      | 498-UltmtDbtrCntctDtlsNm-tss_g_sanc_ind_maiden#p8         | Ultimate Debtor Contact Details Name against Global Sanctions Individual Name     | tss_g_sanc_ind_maiden        |
#      | 499-RtrnRsnAddInf-tss_g_sanc_ind_maiden_fiil#p4            | Return Reason Additional Information against Global Sanctions Individual Name     | tss_g_sanc_ind_maiden_fiil    |
#      | 500-RemitInvcrCntctDtlsNm-tss_g_sanc_ind_maiden_fiimiil#p4 | Remittance Invoicer Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_maiden_fiimiil |
#      | 501-RemitInfUnstrctrd-tss_g_sanc_ind_maiden_fil#p8         | Remittance Information Unstructured against Global Sanctions Individual Name      | tss_g_sanc_ind_maiden_fil     |
#      | 289-RtrnRsnOrigPrvtIssr-tss_loc_c_name#p4                  | Return Reason Originator Private Issuer against Location Name                     | tss_loc_c_name                |
#      | 503-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_maiden_fimil#p4  | Original Creditor Scheme Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_maiden_fimil   |
#      | 503-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_maiden_fimil#p4  | Remittance Invoicer Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_maiden_fimil   |
#      | 505-UltmtDbtrAddrssLn-tss_g_sanc_ind_maiden_fimil#p8       | Ultimate Debtor Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_maiden_fimil   |
#      | 506-CrdtrCntctDtlsNm-tss_g_sanc_ind_maiden_fl#p4           | Creditor Contact Details Name against Global Sanctions Individual Name            | tss_g_sanc_ind_maiden_fl      |
#      | 506-CrdtrCntctDtlsNm-tss_g_sanc_ind_maiden_fl#p4           | Remittance Additional Information against Global Sanctions Individual Name        | tss_g_sanc_ind_maiden_fl      |
#      | 508-UltmtDbtrNm-tss_g_sanc_ind_maiden_fl#p8                | Ultimate Debtor Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_maiden_fl      |
#      | 509-DbtrNm-tss_g_sanc_ind_maiden_fmiil#p4                  | Debtor Name against Global Sanctions Individual Name                              | tss_g_sanc_ind_maiden_fmiil   |
#      | 510-UltmtCrdtrNm-tss_g_sanc_ind_maiden_fmiil#p8            | Ultimate Creditor Name against Global Sanctions Individual Name                   | tss_g_sanc_ind_maiden_fmiil   |
#      | 511-RemitInvcrAddrssLn-tss_g_sanc_ind_maiden_fmil#p4       | Remittance Invoicer Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_maiden_fmil    |
#      | 512-CrdtrNm-tss_g_sanc_ind_maiden_fwl#p4                   | Creditor Name against Global Sanctions Individual Name                            | tss_g_sanc_ind_maiden_fwl     |
#      | 512-CrdtrNm-tss_g_sanc_ind_maiden_fwl#p4                   | Remittance Creditor Reference against Global Sanctions Individual Name            | tss_g_sanc_ind_maiden_fwl     |
#      | 514-DbtrAddrssLn-tss_g_sanc_ind_maiden_miil#p4             | Debtor Address Line against Global Sanctions Individual Name                      | tss_g_sanc_ind_maiden_miil    |
#      | 514-DbtrAddrssLn-tss_g_sanc_ind_maiden_miil#p4             | Remittance Invoicee Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_maiden_miil    |
#      | 516-UltmtCrdtrAddrssLn-tss_g_sanc_ind_maiden_miil#p8       | Ultimate Creditor Address Line against Global Sanctions Individual Name           | tss_g_sanc_ind_maiden_miil    |
#      | 517-DbtrCntctDtlsNm-tss_g_sanc_ind_maiden_mil#p4           | Debtor Contact Details Name against Global Sanctions Individual Name              | tss_g_sanc_ind_maiden_mil     |
#      | 518-UltmtCrdtrCntctDtlsNm-tss_g_sanc_ind_maiden_mil#p8     | Ultimate Creditor Contact Details Name against Global Sanctions Individual Name   | tss_g_sanc_ind_maiden_mil     |
#      | 519-CrdtrAddrssSchmLn-tss_g_sanc_ind_maiden_ml#p4          | Creditor Scheme Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_maiden_ml      |
#      | 519-CrdtrAddrssSchmLn-tss_g_sanc_ind_maiden_ml#p4          | Remittance Invoicee Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_maiden_ml      |
#      | 519-CrdtrAddrssSchmLn-tss_g_sanc_ind_maiden_ml#p4          | Return Reason Originator Name against Global Sanctions Individual Name            | tss_g_sanc_ind_maiden_ml      |
#      | 522-CrdtrSchmNm-tss_g_sanc_ind_maiden_mwl#p4               | Creditor Scheme Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_maiden_mwl     |
#      | 522-CrdtrSchmNm-tss_g_sanc_ind_maiden_mwl#p4               | Remittance Invoicee Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_maiden_mwl     |
      | 524-CrdtrAddrssLn-tss_g_sanc_ind_name#p4                  | Creditor Address Line against Global Sanctions Individual Name                    | tss_g_sanc_ind_name          |
      | 524-CrdtrAddrssLn-tss_g_sanc_ind_name#p4                  | Original Creditor Scheme Name against Global Sanctions Individual Name            | tss_g_sanc_ind_name          |
      | 526-UltmtDbtrCntctDtlsNm-tss_g_sanc_ind_name#p8           | Ultimate Debtor Contact Details Name against Global Sanctions Individual Name     | tss_g_sanc_ind_name          |
      | 527-RtrnRsnAddInf-tss_g_sanc_ind_name_fiil#p4             | Return Reason Additional Information against Global Sanctions Individual Name     | tss_g_sanc_ind_name_fiil     |
      | 528-RemitInvcrCntctDtlsNm-tss_g_sanc_ind_name_fiimiil#p4  | Remittance Invoicer Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_name_fiimiil  |
      | 529-RemitInfUnstrctrd-tss_g_sanc_ind_name_fil#p8          | Remittance Information Unstructured against Global Sanctions Individual Name      | tss_g_sanc_ind_name_fil      |
#      | 414-RtrnRsnOrigAddrssLn-tss_g_sanc_ent_name#p4             | Return Reason Originator Private Issuer against Global Sanctions Entity Name      | tss_g_sanc_ent_name           |
      | 531-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_name_fimil#p4   | Original Creditor Scheme Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_name_fimil    |
      | 531-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_name_fimil#p4   | Remittance Invoicer Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_name_fimil    |
      | 533-UltmtDbtrAddrssLn-tss_g_sanc_ind_name_fimil#p8        | Ultimate Debtor Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_name_fimil    |
      | 534-CrdtrCntctDtlsNm-tss_g_sanc_ind_name_fl#p4            | Creditor Contact Details Name against Global Sanctions Individual Name            | tss_g_sanc_ind_name_fl       |
      | 534-CrdtrCntctDtlsNm-tss_g_sanc_ind_name_fl#p4            | Remittance Additional Information against Global Sanctions Individual Name        | tss_g_sanc_ind_name_fl       |
      | 536-UltmtDbtrNm-tss_g_sanc_ind_fl#p8                      | Ultimate Debtor Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_name_fl       |
      | 537-DbtrNm-tss_g_sanc_ind_name_fmiil#p4                   | Debtor Name against Global Sanctions Individual Name                              | tss_g_sanc_ind_name_fmiil    |
      | 538-UltmtCrdtrNm-tss_g_sanc_ind_name_fmiil#p8             | Ultimate Creditor Name against Global Sanctions Individual Name                   | tss_g_sanc_ind_name_fmiil    |
      | 539-RemitInvcrAddrssLn-tss_g_sanc_ind_name_fmil#p4        | Remittance Invoicer Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_name_fmil     |
      | 53-UltmtCrdtrAddrssLn-tss_l_sanc_ent_alias#p8             | Ultimate Creditor Address Line against Local Sanctions Entity Name                | tss_l_sanc_ent_alias         |
      | 53-UltmtCrdtrAddrssLn-tss_l_sanc_ent_alias#p8             | Ultimate Creditor Private Issuer against Local Sanctions Entity Name              | tss_l_sanc_ent_alias         |
      | 53-UltmtCrdtrAddrssLn-tss_l_sanc_ent_alias#p8             | Ultimate Debtor Contact Details Name against Local Sanctions Entity Name          | tss_l_sanc_ent_alias         |
      | 53-UltmtCrdtrAddrssLn-tss_l_sanc_ent_alias#p8             | Ultimate Debtor Organization Issuer against Local Sanctions Entity Name           | tss_l_sanc_ent_alias         |
      | 540-CrdtrNm-tss_g_sanc_ind_name_fwl#p4                    | Creditor Name against Global Sanctions Individual Name                            | tss_g_sanc_ind_name_fwl      |
      | 540-CrdtrNm-tss_g_sanc_ind_name_fwl#p4                    | Remittance Creditor Reference against Global Sanctions Individual Name            | tss_g_sanc_ind_name_fwl      |
      | 542-DbtrAddrssLn-tss_g_sanc_ind_name_miil#p4              | Debtor Address Line against Global Sanctions Individual Name                      | tss_g_sanc_ind_name_miil     |
      | 542-DbtrAddrssLn-tss_g_sanc_ind_name_miil#p4              | Remittance Invoicee Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_name_miil     |
      | 544-UltmtCrdtrAddrssLn-tss_g_sanc_ind_name_miil#p8        | Ultimate Creditor Address Line against Global Sanctions Individual Name           | tss_g_sanc_ind_name_miil     |
      | 545-DbtrCntctDtlsNm-tss_g_sanc_ind_name_mil#p4            | Debtor Contact Details Name against Global Sanctions Individual Name              | tss_g_sanc_ind_name_mil      |
      | 546-UltmtCrdtrCntctDtlsNm-tss_g_sanc_ind_name_mil#p8      | Ultimate Creditor Contact Details Name against Global Sanctions Individual Name   | tss_g_sanc_ind_name_mil      |
      | 547-CrdtrSchmAddrssLn-tss_g_sanc_ind_name_ml#p4           | Creditor Scheme Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_name_ml       |
      | 547-CrdtrSchmAddrssLn-tss_g_sanc_ind_name_ml#p4           | Remittance Invoicee Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_name_ml       |
      | 547-CrdtrSchmAddrssLn-tss_g_sanc_ind_name_ml#p4           | Return Reason Originator Name against Global Sanctions Individual Name            | tss_g_sanc_ind_name_ml       |
      | 550-CrdtrSchmNm-tss_g_sanc_ind_name_mwl#p4                | Creditor Scheme Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_name_mwl      |
      | 550-CrdtrSchmNm-tss_g_sanc_ind_name_mwl#p4                | Remittance Invoicee Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_name_mwl      |
      | 552-RemitCrdtrRef-tss_g_sanc_ship_alias#p4                | Remittance Creditor Reference against Global Sanctions Ship Name                  | tss_g_sanc_ship_alias        |
      | 552-RemitCrdtrRef-tss_g_sanc_ship_alias#p4                | Return Reason Additional Information against Global Sanctions Ship Name           | tss_g_sanc_ship_alias        |
      | 554-RemitAddInf-tss_g_sanc_ship_alt#p4                    | Remittance Additional Information against Global Sanctions Ship Name              | tss_g_sanc_ship_alt          |
      | 555-RemitAddInf-tss_g_sanc_ship_imo#p4                    | Remittance Additional Information against Global Sanctions Ship IMO               | tss_g_sanc_ship_imo          |
      | 555-RemitAddInf-tss_g_sanc_ship_imo#p4                    | Remittance Creditor Reference against Global Sanctions Ship IMO                   | tss_g_sanc_ship_imo          |
      | 555-RemitAddInf-tss_g_sanc_ship_imo#p4                    | Return Reason Additional Information against Global Sanctions Ship IMO            | tss_g_sanc_ship_imo          |
      | 557-RemitInfUnstrctrd-tss_g_sanc_ind_ship_imo#p8          | Remittance Information Unstructured against Global Sanctions Ship IMO             | tss_g_sanc_ship_imo          |
      | 559-RemitAddInfo-tss_g_sanc_ship_mmsi#p4                  | Remittance Additional Information against Global Sanctions Ship MMSI              | tss_g_sanc_ship_mmsi         |
      | 559-RemitAddInfo-tss_g_sanc_ship_mmsi#p4                  | Remittance Creditor Reference against Global Sanctions Ship MMSI                  | tss_g_sanc_ship_mmsi         |
      | 559-RemitAddInfo-tss_g_sanc_ship_mmsi#p4                  | Return Reason Additional Information against Global Sanctions Ship MMSI           | tss_g_sanc_ship_mmsi         |
      | 561-RemitInfUnstrctrd-tss_g_sanc_ind_ship_mmsi#p8         | Remittance Information Unstructured against Global Sanctions Ship MMSI            | tss_g_sanc_ship_mmsi         |
      | 563-RemitInfUnstrctrd-tss_g_sanc_ind_ship_name#p8         | Remittance Information Unstructured against Global Sanctions Ship Name            | tss_g_sanc_ship_name         |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                         | Creditor Scheme Name against Location Name                                        | tss_loc_n_alias              |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                         | Debtor Name against Location Name                                                 | tss_loc_n_alias              |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                         | Debtor Organization Issuer against Location Name                                  | tss_loc_n_alias              |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                         | Remittance Creditor Reference against Location Name                               | tss_loc_n_alias              |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                         | Remittance Invoicer Town Name against Location Name                               | tss_loc_n_alias              |
      | 569-UltmtDbtrAddrssLn-tss_loc_n_alias#p8                  | Ultimate Debtor Address Line against Location Name                                | tss_loc_n_alias              |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Creditor Agent BIC against Location ISO                                           | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Creditor Country against Location ISO                                             | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Creditor Organization Issuer against Location ISO                                 | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Debtor Organization Issuer against Location ISO                                   | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Header Instructing Agent BIC against Location ISO                                 | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Creditor Reference Issuer against Location ISO                         | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Invoicee Country against Location ISO                                  | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Invoicer BICORBEI against Location ISO                                 | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Invoicer Country of Residence against Location ISO                     | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Invoicer Private Issuer against Location ISO                           | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Return Reason Originator Country against Location ISO                             | tss_loc_n_iso                 |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Debtor Address Line against Local Sanctions Entity Name                           | tss_l_sanc_ent_alt           |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Debtor Organization Issuer against Local Sanctions Entity Name                    | tss_l_sanc_ent_alt           |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Original Creditor Scheme Address Line against Local Sanctions Entity Name         | tss_l_sanc_ent_alt           |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Original Creditor Scheme Name against Local Sanctions Entity Name                 | tss_l_sanc_ent_alt           |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Remittance Additional Information against Local Sanctions Entity Name             | tss_l_sanc_ent_alt           |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Remittance Invoicee Name against Local Sanctions Entity Name                      | tss_l_sanc_ent_alt           |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                     | Remittance Invoicer Private Issuer against Local Sanctions Entity Name            | tss_l_sanc_ent_alt           |
#      | 581-UltmtCrdtrBICORBEI-tss_loc_n_iso#p8                    | Ultimate Creditor BICORBEI against Location ISO                                   | tss_loc_n_iso                 |
#      | 581-UltmtCrdtrBICORBEI-tss_loc_n_iso#p8                    | Ultimate Creditor Country of Residence against Location ISO                       | tss_loc_n_iso                 |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Creditor Name against Location Name                                               | tss_loc_n_name               |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Creditor Organization Issuer against Location Name                                | tss_loc_n_name               |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Creditor Town Name against Location Name                                          | tss_loc_n_name               |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Remittance Creditor Reference Issuer against Location Name                        | tss_loc_n_name               |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Remittance Invoicee Name against Location Name                                    | tss_loc_n_name               |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Remittance Invoicer Private Issuer against Location Name                          | tss_loc_n_name               |
      | 583-CrdtrNm-tss_loc_n_name#p4                             | Return Reason Originator Name against Location Name                               | tss_loc_n_name               |
      | 590-UltmtCrdtrTwnNm-tss_loc_n_name#p8                     | Ultimate Creditor Town Name against Location Name                                 | tss_loc_n_name               |
      | 64-UltmtCrdtrNm-tss_l_sanc_ent_alt#p8                     | Ultimate Creditor Name against Local Sanctions Entity Name                        | tss_l_sanc_ent_alt           |
      | 64-UltmtCrdtrNm-tss_l_sanc_ent_alt#p8                     | Ultimate Debtor Private Issuer against Local Sanctions Entity Name                | tss_l_sanc_ent_alt           |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                      | Creditor Account against Local Sanctions Entity BBAN                              | tss_l_sanc_ent_bban          |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                      | Debtor Account against Local Sanctions Entity BBAN                                | tss_l_sanc_ent_bban          |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                      | Header Settlement Account against Local Sanctions Entity BBAN                     | tss_l_sanc_ent_bban          |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                      | Original Debtor Account against Local Sanctions Entity BBAN                       | tss_l_sanc_ent_bban          |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                      | Original Settlement Account against Local Sanctions Entity BBAN                   | tss_l_sanc_ent_bban          |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Creditor Account against Local Fraud IBAN                                         | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Debtor Account against Local Fraud IBAN                                           | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Header Settlement Account against Local Fraud IBAN                                | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Original Debtor Account against Local Fraud IBAN                                  | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Original Settlement Account against Local Fraud IBAN                              | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Remittance Additional Information against Local Fraud IBAN                        | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Remittance Creditor Reference against Local Fraud IBAN                            | tss_l_fraud_iban             |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                            | Return Reason Additional Information against Local Fraud IBAN                     | tss_l_fraud_iban             |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Creditor Account against Local Sanctions Entity IBAN                              | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Debtor Account against Local Sanctions Entity IBAN                                | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Header Settlement Account against Local Sanctions Entity IBAN                     | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Original Debtor Account against Local Sanctions Entity IBAN                       | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Original Settlement Account against Local Sanctions Entity IBAN                   | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Remittance Additional Information against Local Sanctions Entity IBAN             | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Remittance Creditor Reference against Local Sanctions Entity IBAN                 | tss_l_sanc_ent_iban          |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                      | Return Reason Additional Information against Local Sanctions Entity IBAN          | tss_l_sanc_ent_iban          |
      | 78-RemitInfUnstrctrd-tss_l_sanc_ent_iban#p8               | Remittance Information Unstructured against Local Sanctions Entity IBAN           | tss_l_sanc_ent_iban          |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Creditor Address Line against Local Sanctions Entity Name                         | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Creditor Name against Local Sanctions Entity Name                                 | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Creditor Organization Issuer against Local Sanctions Entity Name                  | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Creditor Private Issuer against Local Sanctions Entity Name                       | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Debtor Contact Details Name against Local Sanctions Entity Name                   | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Debtor Name against Local Sanctions Entity Name                                   | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Debtor Private Issuer against Local Sanctions Entity Name                         | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Creditor Reference Issuer against Local Sanctions Entity Name          | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicee Address Line against Local Sanctions Entity Name              | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicee Contact Details Name against Local Sanctions Entity Name      | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicee Organization Issuer against Local Sanctions Entity Name       | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicee Private Issuer against Local Sanctions Entity Name            | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicer Address Line against Local Sanctions Entity Name              | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicer Contact Details Name against Local Sanctions Entity Name      | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicer Name against Local Sanctions Entity Name                      | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Referred Issuer against Local Sanctions Entity Name                    | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Return Reason Additional Information against Local Sanctions Entity Name          | tss_l_sanc_ent_name           |
#      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Return Reason Originator Name against Local Sanctions Entity Name                 | tss_l_sanc_ent_name           |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8               | Remittance Information Unstructured against Local Sanctions Entity Name           | tss_l_sanc_ent_name          |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8               | Ultimate Creditor Contact Details Name against Local Sanctions Entity Name        | tss_l_sanc_ent_name          |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8               | Ultimate Creditor Organization Issuer against Local Sanctions Entity Name         | tss_l_sanc_ent_name          |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8               | Ultimate Debtor Address Line against Local Sanctions Entity Name                  | tss_l_sanc_ent_name          |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8               | Ultimate Debtor Name against Local Sanctions Entity Name                          | tss_l_sanc_ent_name          |
      | 98-RtrnRsnOrigAddrssLn-tss_l_sanc_ent_name#p4             | Return Reason Originator Private Issuer against Local Sanctions Entity Name       | tss_l_sanc_ent_name          |
#      | 244-RtrnRsnOrgntrAddrssLn-tss_loc_b_alias#p4               | Return Reason Originator Town Name against Location Name                          | tss_loc_b_alias               |
      | Message Id                                                 | Check                                                                             | Index                         |
      | 105-CrdtrNm-tss_l_sanc_ind_alias#p4                        | Creditor Name against Local Sanctions Individual Name                             | tss_l_sanc_ind_alias          |
      | 105-CrdtrNm-tss_l_sanc_ind_alias#p4                        | Original Creditor Scheme Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alias          |
      | 107-RemitInfUnstrctrd-tss_l_sanc_ind_alias#p8              | Remittance Information Unstructured against Local Sanctions Individual Name       | tss_l_sanc_ind_alias          |
      | 108-RtrnRsnAddInf-tss_l_sanc_ind_alias_fiil#p4             | Return Reason Additional Information against Local Sanctions Individual Name      | tss_l_sanc_ind_alias_fiil     |
      | 109-UltmtCrdtrAddrssLn-tss_l_sanc_ind_alias_fiil#p8        | Ultimate Creditor Address Line against Local Sanctions Individual Name            | tss_l_sanc_ind_alias_fiil     |
      | 110-UltmtCrdtrCnctDtlsNm-tss_l_sanc_ind_alias_fiil#p8      | Ultimate Creditor Contact Details Name against Local Sanctions Individual Name    | tss_l_sanc_ind_alias_fiil     |
      | 111-RemitInvcrCntctDtlsNm-tss_l_sanc_ind_alias_fiimiil#p4  | Remittance Invoicer Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_alias_fiimiil  |
      | 112-DbtrAddrssLn-tss_l_sanc_ind_alias_fil#p4               | Debtor Address Line against Local Sanctions Individual Name                       | tss_l_sanc_ind_alias_fil      |
      | 112-DbtrAddrssLn-tss_l_sanc_ind_alias_fil#p4               | Debtor Name against Local Sanctions Individual Name                               | tss_l_sanc_ind_alias_fil      |
      | 114-CrdtrSchmNm-tss_l_sanc_ind_alias_fimil#p4              | Creditor Scheme Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_alias_fimil    |
      | 115-CrdtrCntctDtlsNm-tss_l_sanc_ind_alias_fl#p4            | Creditor Contact Details Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alias_fl       |
      | 115-CrdtrCntctDtlsNm-tss_l_sanc_ind_alias_fl#p4            | Remittance Creditor Reference against Local Sanctions Individual Name             | tss_l_sanc_ind_alias_fl       |
      | 115-CrdtrCntctDtlsNm-tss_l_sanc_ind_alias_fl#p4            | Return Reason Originator Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alias_fl       |
      | 118-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_alias_fmiil#p4    | Original Creditor Scheme Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_alias_fmiil    |
      | 118-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_alias_fmiil#p4    | Remittance Invoicee Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_alias_fmiil    |
      | 120-RemitInvcrNm-tss_l_sanc_ind_alias_fmil#p4              | Remittance Invoicer Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_alias_fmil     |
      | 121-RtrnRsnOrigAddrssLn-tss_l_sanc_ind_alias_fmil#p4       | Return Reason Originator Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_alias_fmil     |
      | 122-CrdtrAddrssLn-tss_l_sanc_ind_alias_fwl#p4              | Creditor Address Line against Local Sanctions Individual Name                     | tss_l_sanc_ind_alias_fwl      |
      | 122-CrdtrAddrssLn-tss_l_sanc_ind_alias_fwl#p4              | Remittance Additional Information against Local Sanctions Individual Name         | tss_l_sanc_ind_alias_fwl      |
      | 124-UltmtCrdtrNm-tss_l_sanc_ind_alias_fwl#p8               | Ultimate Creditor Name against Local Sanctions Individual Name                    | tss_l_sanc_ind_alias_fwl      |
      | 125-RemitInvcrAddrssLn-tss_l_sanc_alias_miil#p4            | Remittance Invoicer Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_alias_miil     |
      | 126-UlmtDbtrCntctDtlsNm-tss_l_sanc_ind_alias_miil#p8       | Ultimate Debtor Contact Details Name against Local Sanctions Individual Name      | tss_l_sanc_ind_alias_miil     |
      | 127-CrdtrSchmAddrssLn-tss_l_sanc_ind_alias_mil#p4          | Creditor Scheme Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_alias_mil      |
      | 127-CrdtrSchmAddrssLn-tss_l_sanc_ind_alias_mil#p4          | Remittance Invoicee Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_alias_mil      |
      | 129-DbtrCntctDtlsNm-tss_l_sanc_ind_alias_ml#p4             | Debtor Contact Details Name against Local Sanctions Individual Name               | tss_l_sanc_ind_alias_ml       |
      | 130-UltmtDbtrAddrssLn-tss_l_sanc_ind_alias_ml#p8           | Ultimate Debtor Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_alias_ml       |
      | 131-RemitInvcAddrssLn-tss_l_sanc_ind_alias_mwl#p4          | Remittance Invoicee Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_alias_mwl      |
      | 133-CrdtrNm-tss_l_sanc_ind_alt#p4                          | Creditor Name against Local Sanctions Individual Name                             | tss_l_sanc_ind_alt            |
      | 133-CrdtrNm-tss_l_sanc_ind_alt#p4                          | Original Creditor Scheme Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alt            |
      | 135-RemitInfUnstrctrd-tss_l_sanc_ind_alt#p8                | Remittance Information Unstructured against Local Sanctions Individual Name       | tss_l_sanc_ind_alt            |
      | 136-RtrnRsnAddInf-tss_l_sanc_ind_alt_fiil#p4               | Return Reason Additional Information against Local Sanctions Individual Name      | tss_l_sanc_ind_alt_fiil       |
      | 137-UltmtCrdtrAddrssLn-tss_l_sanc_ind_alt_fiil#p8          | Ultimate Creditor Address Line against Local Sanctions Individual Name            | tss_l_sanc_ind_alt_fiil       |
      | 138-UltmtCrdtrCnctDtlsNm-tss_l_sanc_ind_alt_fiil#p8        | Ultimate Creditor Contact Details Name against Local Sanctions Individual Name    | tss_l_sanc_ind_alt_fiil       |
      | 139-DbtrAddrssLn-tss_l_sanc_ind_alt_fiimiil#p4             | Debtor Address Line against Local Sanctions Individual Name                       | tss_l_sanc_ind_alt_fiimiil    |
      | 139-DbtrAddrssLn-tss_l_sanc_ind_alt_fiimiil#p4             | Remittance Invoicer Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_alt_fiimiil    |
      | 13-RemitInfUnstrctrd-tss_l_fraud_iban#p8                   | Remittance Information Unstructured against Local Fraud IBAN                      | tss_l_fraud_iban              |
      | 141-DbtrNm-tss_l_sanc_ind_alt_fil#p4                       | Debtor Name against Local Sanctions Individual Name                               | tss_l_sanc_ind_alt_fil        |
      | 142-CrdtrSchmNm-tss_l_sanc_ind_alt_fimil#p4                | Creditor Scheme Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_alt_fimil      |
      | 143-UltmtDbtrAddrssLn-tss_l_sanc_ind_alt_fimil#p8          | Ultimate Debtor Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_alt_fimil      |
      | 144-CrdtrCntctDtlsNm-tss_l_sanc_ind_alt_fl#p4              | Creditor Contact Details Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alt_fl         |
      | 144-CrdtrCntctDtlsNm-tss_l_sanc_ind_alt_fl#p4              | Remittance Creditor Reference against Local Sanctions Individual Name             | tss_l_sanc_ind_alt_fl         |
      | 144-CrdtrCntctDtlsNm-tss_l_sanc_ind_alt_fl#p4              | Return Reason Originator Name against Local Sanctions Individual Name             | tss_l_sanc_ind_alt_fl         |
      | 147-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_alt_fmiil#p4      | Original Creditor Scheme Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_alt_fmiil      |
      | 147-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_alt_fmiil#p4      | Remittance Invoicee Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_alt_fmiil      |
      | 149-RemitInvcrNm-tss_l_sanc_ind_alt_fmil#p4                | Remittance Invoicer Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_alt_fmil       |
      | 150-RtrnRsnOrigAddrssLn-tss_l_sanc_ind_alt_fmil#p4         | Return Reason Originator Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_alt_fmil       |
      | 151-CrdtrAddrssLn-tss_l_sanc_ind_alt_fwl#p4                | Creditor Address Line against Local Sanctions Individual Name                     | tss_l_sanc_ind_alt_fwl        |
      | 151-CrdtrAddrssLn-tss_l_sanc_ind_alt_fwl#p4                | Remittance Additional Information against Local Sanctions Individual Name         | tss_l_sanc_ind_alt_fwl        |
      | 153-UltmtCrdtrNm-tss_l_sanc_ind_alt_fwl#p8                 | Ultimate Creditor Name against Local Sanctions Individual Name                    | tss_l_sanc_ind_alt_fwl        |
      | 154-RemitInvcrAddrssLn-tss_l_sanc_ind_alt_miil#p4          | Remittance Invoicer Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_alt_miil       |
      | 155-UlmtDbtrCntctDtlsNm-tss_l_sanc_ind_alt_miil#p8         | Ultimate Debtor Contact Details Name against Local Sanctions Individual Name      | tss_l_sanc_ind_alt_miil       |
      | 156-CrdtrSchmAddrssLn-tss_l_sanc_ind_alt_mil#p4            | Creditor Scheme Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_alt_mil        |
      | 156-CrdtrSchmAddrssLn-tss_l_sanc_ind_alt_mil#p4            | Remittance Invoicee Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_alt_mil        |
      | 158-DbtrCntctDtlsNm-tss_l_sanc_ind_alt_ml#p4               | Debtor Contact Details Name against Local Sanctions Individual Name               | tss_l_sanc_ind_alt_ml         |
      | 159-RemitInvcAddrssLn-tss_l_sanc_ind_alt_mwl#p4            | Remittance Invoicee Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_alt_mwl        |
      | 132-UltmtDbtrNm-tss_l_sanc_ind_alias_mwl#p8                | Ultimate Debtor Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_alias_mwl      |
      | 15-RemitInfUnstrctrd-tss_l_sanc_aircraft_alias#p8          | Remittance Information Unstructured against Local Sanctions Aircraft Name         | tss_l_sanc_aircraft_alias     |
      | 160-UltmtDbtrNm-tss_l_sanc_ind_alt_mwl#p8                  | Ultimate Debtor Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_alt_mwl        |
      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Creditor Account against Local Sanctions Individual BBAN                          | tss_l_sanc_ind_bban           |
      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Debtor Account against Local Sanctions Individual BBAN                            | tss_l_sanc_ind_bban           |
      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Header Settlement Account against Local Sanctions Individual BBAN                 | tss_l_sanc_ind_bban           |
      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Original Debtor Account against Local Sanctions Individual BBAN                   | tss_l_sanc_ind_bban           |
      | 161-CrdtrAcc-tss_l_sanc_ind_bban#p4                        | Original Settlement Account against Local Sanctions Individual BBAN               | tss_l_sanc_ind_bban           |
      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Creditor Account against Local Sanctions Individual IBAN                          | tss_l_sanc_ind_iban           |
      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Debtor Account against Local Sanctions Individual IBAN                            | tss_l_sanc_ind_iban           |
      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Header Settlement Account against Local Sanctions Individual IBAN                 | tss_l_sanc_ind_iban           |
      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Original Debtor Account against Local Sanctions Individual IBAN                   | tss_l_sanc_ind_iban           |
      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Original Settlement Account against Local Sanctions Individual IBAN               | tss_l_sanc_ind_iban           |
      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Remittance Additional Information against Local Sanctions Individual IBAN         | tss_l_sanc_ind_iban           |
      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Remittance Creditor Reference against Local Sanctions Individual IBAN             | tss_l_sanc_ind_iban           |
      | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4                        | Return Reason Additional Information against Local Sanctions Individual IBAN      | tss_l_sanc_ind_iban           |
      | 16-RtrnRsnAddInf-tss_l_sanc_aircraft_alias#p4              | Return Reason Additional Information against Local Sanctions Aircraft Name        | tss_l_sanc_aircraft_alias     |
      | 173-RemitInfUnstrctrd-tss_l_sanc_ind_iban#p8               | Remittance Information Unstructured against Local Sanctions Individual IBAN       | tss_l_sanc_ind_iban           |
      | 175-CrdtrNm-tss_l_sanc_ind_maiden#p4                       | Creditor Name against Local Sanctions Individual Name                             | tss_l_sanc_ind_maiden         |
      | 175-CrdtrNm-tss_l_sanc_ind_maiden#p4                       | Remittance Invoicee Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_maiden         |
      | 175-CrdtrNm-tss_l_sanc_ind_maiden#p4                       | Remittance Invoicer Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_maiden         |
#      | 178-OrgnlCrdtrSchmAddrssLn-tss_l_sanc_ind_maiden_fiil      | Original Creditor Scheme Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_maiden_fiil    |
#      | 178-OrgnlCrdtrSchmAddrssLn-tss_l_sanc_ind_maiden_fiil      | Return Reason Originator Name against Local Sanctions Individual Name             | tss_l_sanc_ind_maiden_fiil    |
      | 17-RemitCrdtrRfrnc-tss_l_sanc_aircraft_alt#p4              | Remittance Creditor Reference against Local Sanctions Aircraft Name               | tss_l_sanc_aircraft_alt       |
#      | 180-UltmtCrdtrCntctDtlsNm-tss_l_sanc_ind_maiden_fiil#p8    | Ultimate Creditor Contact Details Name against Local Sanctions Individual Name    | tss_l_sanc_ind_maiden_fiil    |
#      | 181-CrdtrAddrssLn-tss_l_sanc_ind_maiden_fil#p4             | Creditor Address Line against Local Sanctions Individual Name                     | tss_l_sanc_ind_maiden_fil     |
#      | 181-CrdtrAddrssLn-tss_l_sanc_ind_maiden_fil#p4             | Debtor Name against Local Sanctions Individual Name                               | tss_l_sanc_ind_maiden_fil     |
#      | 183-RtrnRsnOrigAddrssLn-tss_l_sanc_ind_maiden_fil#p4       | Return Reason Originator Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_maiden_fil     |
#      | 184-CrdtrCntctDtlsNm-tss_l_sanc_ind_maiden_fl#p4           | Creditor Contact Details Name against Local Sanctions Individual Name             | tss_l_sanc_ind_maiden_fl      |
#      | 184-CrdtrCntctDtlsNm-tss_l_sanc_ind_maiden_fl#p4           | Creditor Scheme Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_maiden_fl      |
#      | 184-CrdtrCntctDtlsNm-tss_l_sanc_ind_maiden_fl#p4           | Remittance Invoicer Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_maiden_fl      |
#      | 187-RemitInvcCntctDtlsNm-tss_l_sanc_ind_maiden_fmiil#p4    | Remittance Invoicee Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_maiden_fmiil   |
#      | 188-RemitInvcrNm-tss_l_sanc_ind_maiden_fmil#p4             | Remittance Invoicer Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_maiden_fmil    |
#      | 189-CrdtrSchmAddrssLn-tss_l_sanc_ind_maiden_fwl#p4         | Creditor Scheme Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_maiden_fwl     |
#      | 189-CrdtrSchmAddrssLn-tss_l_sanc_ind_maiden_fwl#p4         | Original Creditor Scheme Name against Local Sanctions Individual Name             | tss_l_sanc_ind_maiden_fwl     |
      | 18-RemitAddInf-tss_l_sanc_aircraft_msn#p4                  | Remittance Additional Information against Local Sanctions Aircraft MSN            | tss_l_sanc_aircraft_msn       |
      | 18-RemitAddInf-tss_l_sanc_aircraft_msn#p4                  | Remittance Creditor Reference against Local Sanctions Aircraft MSN                | tss_l_sanc_aircraft_msn       |
      | 18-RemitAddInf-tss_l_sanc_aircraft_msn#p4                  | Return Reason Additional Information against Local Sanctions Aircraft MSN         | tss_l_sanc_aircraft_msn       |
#      | 191-UltmtCrdtrNm-tss_l_sanc_ind_maiden_fwl#p8              | Ultimate Creditor Name against Local Sanctions Individual Name                    | tss_l_sanc_ind_maiden_fwl     |
#      | 192-RemitAddInf-tss_l_sanc_ind_maiden_miil#p4              | Remittance Additional Information against Local Sanctions Individual Name         | tss_l_sanc_ind_maiden_miil    |
#      | 193-UltmtDbtrAddrssLn-tss_l_sanc_ind_maiden_miil#p8        | Ultimate Debtor Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_maiden_miil    |
#      | 193-UltmtDbtrAddrssLn-tss_l_sanc_ind_maiden_miil#p8        | Ultimate Debtor Contact Details Name against Local Sanctions Individual Name      | tss_l_sanc_ind_maiden_miil    |
#      | 195-RemitInvcNm-tss_l_sanc_ind_maiden_mil#p4               | Remittance Invoicee Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_maiden_mil     |
#      | 195-RemitInvcNm-tss_l_sanc_ind_maiden_mil#p4               | Return Reason Additional Information against Local Sanctions Individual Name      | tss_l_sanc_ind_maiden_mil     |
#      | 197-DbtrCntctDtlsNm-tss_l_sanc_ind_maiden_ml#p4            | Debtor Contact Details Name against Local Sanctions Individual Name               | tss_l_sanc_ind_maiden_ml      |
#      | 198-RemitInfUnstrctrd-tss_l_sanc_ind_maiden_ml#p8          | Remittance Information Unstructured against Local Sanctions Individual Name       | tss_l_sanc_ind_maiden_ml      |
#      | 198-RemitInfUnstrctrd-tss_l_sanc_ind_maiden_ml#p8          | Ultimate Creditor Address Line against Local Sanctions Individual Name            | tss_l_sanc_ind_maiden_ml      |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                             | Creditor Account against Local Fraud BBAN                                         | tss_l_fraud_bban              |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                             | Debtor Account against Local Fraud BBAN                                           | tss_l_fraud_bban              |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                             | Header Settlement Account against Local Fraud BBAN                                | tss_l_fraud_bban              |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                             | Original Debtor Account against Local Fraud BBAN                                  | tss_l_fraud_bban              |
      | 1-CrdtrAcc-tss_l_fraud_bban#p4                             | Original Settlement Account against Local Fraud BBAN                              | tss_l_fraud_bban              |
#      | 200-DbtrAddrssLn-tss_l_sanc_ind_maiden_mwl#p4              | Debtor Address Line against Local Sanctions Individual Name                       | tss_l_sanc_ind_maiden_mwl     |
#      | 200-DbtrAddrssLn-tss_l_sanc_ind_maiden_mwl#p4              | Remittance Creditor Reference against Local Sanctions Individual Name             | tss_l_sanc_ind_maiden_mwl     |
#      | 202-UltmtDbtrNm-tss_l_sanc_ind_maiden_mwl#p8               | Ultimate Debtor Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_maiden_mwl     |
      | 203-CrdtrNm-tss_l_sanc_ind_name#p4                         | Creditor Name against Local Sanctions Individual Name                             | tss_l_sanc_ind_name           |
      | 203-CrdtrNm-tss_l_sanc_ind_name#p4                         | Original Creditor Scheme Name against Local Sanctions Individual Name             | tss_l_sanc_ind_name           |
      | 205-RemitInfUnstrctrd-tss_l_sanc_ind_name#p8               | Remittance Information Unstructured against Local Sanctions Individual Name       | tss_l_sanc_ind_name           |
      | 206-RtrnRsnAddInf-tss_l_sanc_ind_fiil#p4                   | Return Reason Additional Information against Local Sanctions Individual Name      | tss_l_sanc_ind_name_fiil      |
      | 207-UltmtCrdtrAddrssLn-tss_l_sanc_ind_name_fiil#p8         | Ultimate Creditor Address Line against Local Sanctions Individual Name            | tss_l_sanc_ind_name_fiil      |
      | 208-UltmtCrdtrCnctDtlsNm-tss_l_sanc_ind_name_fiil#p8       | Ultimate Creditor Contact Details Name against Local Sanctions Individual Name    | tss_l_sanc_ind_name_fiil      |
      | 209-RemitInvcrCntctDtlsNm-tss_l_sanc_ind_name_fiimiil#p4   | Remittance Invoicer Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_name_fiimiil   |
      | 20-RemitInfUnstrctrd-tss_l_sanc_aircraft_msn#p8            | Remittance Information Unstructured against Local Sanctions Aircraft MSN          | tss_l_sanc_aircraft_msn       |
      | 210-DbrtAddrssLn-tss_l_sanc_ind_name_fil#p4                | Debtor Address Line against Local Sanctions Individual Name                       | tss_l_sanc_ind_name_fil       |
      | 210-DbrtAddrssLn-tss_l_sanc_ind_name_fil#p4                | Debtor Name against Local Sanctions Individual Name                               | tss_l_sanc_ind_name_fil       |
      | 212-CrdtrSchmNm-tss_l_sanc_ind_name_fimil#p4               | Creditor Scheme Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_name_fimil     |
      | 213-CrdtrCntctDtlsNm-tss_l_sanc_ind_name_fl#p4             | Creditor Contact Details Name against Local Sanctions Individual Name             | tss_l_sanc_ind_name_fl        |
      | 213-CrdtrCntctDtlsNm-tss_l_sanc_ind_name_fl#p4             | Remittance Creditor Reference against Local Sanctions Individual Name             | tss_l_sanc_ind_name_fl        |
      | 213-CrdtrCntctDtlsNm-tss_l_sanc_ind_name_fl#p4             | Return Reason Originator Name against Local Sanctions Individual Name             | tss_l_sanc_ind_name_fl        |
      | 216-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_name_fmiil#p4     | Original Creditor Scheme Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_name_fmiil     |
      | 216-OrigCrdtrSchmAddrssLn-tss_l_sanc_ind_name_fmiil#p4     | Remittance Invoicee Contact Details Name against Local Sanctions Individual Name  | tss_l_sanc_ind_name_fmiil     |
      | 218-RemitInvcrNm-tss_l_sanc_ind_fmil#p4                    | Remittance Invoicer Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_name_fmil      |
      | 219-RtrnRsnOrigAddrssLn-tss_l_sanc_ind_name_fmil#p4        | Return Reason Originator Address Line against Local Sanctions Individual Name     | tss_l_sanc_ind_name_fmil      |
      | 220-CrdtrAddrssLn-tss_l_sanc_ind_name_fwl#p4               | Creditor Address Line against Local Sanctions Individual Name                     | tss_l_sanc_ind_name_fwl       |
      | 220-CrdtrAddrssLn-tss_l_sanc_ind_name_fwl#p4               | Remittance Additional Information against Local Sanctions Individual Name         | tss_l_sanc_ind_name_fwl       |
      | 222-UltmtCrdtrNm-tss_l_sanc_ind_name_fwl#p8                | Ultimate Creditor Name against Local Sanctions Individual Name                    | tss_l_sanc_ind_name_fwl       |
      | 223-RemitInvcrAddrssLn-tss_l_sanc_ind_miil#p4              | Remittance Invoicer Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_name_miil      |
      | 224-UlmtDbtrCntctDtlsNm-tss_l_sanc_ind_name_miil#p8        | Ultimate Debtor Contact Details Name against Local Sanctions Individual Name      | tss_l_sanc_ind_name_miil      |
      | 225-CrdtrSchmAddrssLn-tss_l_sanc_ind_name_mil#p4           | Creditor Scheme Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_name_mil       |
      | 225-CrdtrSchmAddrssLn-tss_l_sanc_ind_name_mil#p4           | Remittance Invoicee Name against Local Sanctions Individual Name                  | tss_l_sanc_ind_name_mil       |
      | 227-DbtrCntctDtlsNm-tss_l_sanc_ind_name_ml#p4              | Debtor Contact Details Name against Local Sanctions Individual Name               | tss_l_sanc_ind_name_ml        |
      | 228-UltmtDbtrAddrssLn-tss_l_sanc_ind_name_ml#p8            | Ultimate Debtor Address Line against Local Sanctions Individual Name              | tss_l_sanc_ind_name_ml        |
      | 229-RemitInvcAddrssLn-tss_l_sanc_ind_name_mwl#p4           | Remittance Invoicee Address Line against Local Sanctions Individual Name          | tss_l_sanc_ind_name_mwl       |
      | 22-RemitAddInf-tss_l_sanc_aircraft_name#p4                 | Remittance Additional Information against Local Sanctions Aircraft Name           | tss_l_sanc_aircraft_name      |
      | 230-UltmtDbtrNm-tss_l_sanc_ind_name_mwl#p8                 | Ultimate Debtor Name against Local Sanctions Individual Name                      | tss_l_sanc_ind_name_mwl       |
      | 231-RemitCrdtrRf-tss_l_sanc_ship_alias#p4                  | Remittance Creditor Reference against Local Sanctions Ship Name                   | tss_l_sanc_ship_alias         |
      | 232-RemitAddInf-tss_l_sanc_ship_alt#p4                     | Remittance Additional Information against Local Sanctions Ship Name               | tss_l_sanc_ship_alt           |
      | 232-RemitAddInf-tss_l_sanc_ship_alt#p4                     | Return Reason Additional Information against Local Sanctions Ship Name            | tss_l_sanc_ship_alt           |
      | 234-RemitAddInf-tss_l_sanc_ship_imo#p4                     | Remittance Additional Information against Local Sanctions Ship IMO                | tss_l_sanc_ship_imo           |
      | 234-RemitAddInf-tss_l_sanc_ship_imo#p4                     | Remittance Creditor Reference against Local Sanctions Ship IMO                    | tss_l_sanc_ship_imo           |
      | 234-RemitAddInf-tss_l_sanc_ship_imo#p4                     | Return Reason Additional Information against Local Sanctions Ship IMO             | tss_l_sanc_ship_imo           |
      | 236-RemitInfUnstrctrd-tss_l_sanc_ship_imo#p8               | Remittance Information Unstructured against Local Sanctions Ship IMO              | tss_l_sanc_ship_imo           |
      | 238-RemitAddInf-tss_l_sanc_ship_mmsi#p4                    | Remittance Additional Information against Local Sanctions Ship MMSI               | tss_l_sanc_ship_mmsi          |
      | 238-RemitAddInf-tss_l_sanc_ship_mmsi#p4                    | Remittance Creditor Reference against Local Sanctions Ship MMSI                   | tss_l_sanc_ship_mmsi          |
      | 238-RemitAddInf-tss_l_sanc_ship_mmsi#p4                    | Return Reason Additional Information against Local Sanctions Ship MMSI            | tss_l_sanc_ship_mmsi          |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Charges Information Party BIC against Local Sanctions Entity BIC6                 | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Creditor Agent BIC against Local Sanctions Entity BIC6                            | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Creditor BICORBEI against Local Sanctions Entity BIC6                             | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Creditor Scheme BICORBEI against Local Sanctions Entity BIC6                      | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Debtor Agent BIC against Local Sanctions Entity BIC6                              | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Debtor BICORBEI against Local Sanctions Entity BIC6                               | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Header Instructed Agent BIC against Local Sanctions Entity BIC6                   | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Header Instructing Agent BIC against Local Sanctions Entity BIC6                  | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Instructed Agent BIC against Local Sanctions Entity BIC6                          | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Original Creditor Scheme BICORBEI against Local Sanctions Entity BIC6             | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Original Debtor Agent BIC against Local Sanctions Entity BIC6                     | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Remittance Additional Information against Local Sanctions Entity BIC6             | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Remittance Creditor Reference against Local Sanctions Entity BIC6                 | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Remittance Invoicee BICORBEI against Local Sanctions Entity BIC6                  | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Return Reason Additional Information against Local Sanctions Entity BIC6          | tss_l_sanc_ent_bic6           |
      | 23-ChrgsInfPrtBIC-tss_l_sanc_ent_bic6#p4                   | Return Reason Originator BICORBEI against Local Sanctions Entity BIC6             | tss_l_sanc_ent_bic6           |
      | 240-RemitInfUnstrctrd-tss_l_sanc_ship_mmsi#p8              | Remittance Information Unstructured against Local Sanctions Ship MMSI             | tss_l_sanc_ship_mmsi          |
      | 242-RemitInfUnstrctrd-tss_l_sanc_ship_name#p8              | Remittance Information Unstructured against Local Sanctions Ship Name             | tss_l_sanc_ship_name          |
      | 243-CrdtrSchmAddrssLn-tss_loc_b_alias#p4                   | Creditor Scheme Address Line against Location Name                                | tss_loc_b_alias               |
      | 244-RtrnRsnOrgntrAddrssLn-tss_loc_b_alias#p4               | Return Reason Originator Address Line against Location Name                       | tss_loc_b_alias               |
      | 414-RtrnRsnOrigAddrssLn-tss_g_sanc_ent_name#p4             | Return Reason Originator Address Line against Global Sanctions Entity Name        | tss_g_sanc_ent_name           |
      | 246-UltmtDbtrCntctDtlsNm-tss_loc_b_alias#p8                | Ultimate Debtor Contact Details Name against Location Name                        | tss_loc_b_alias               |
      | 246-UltmtDbtrCntctDtlsNm-tss_loc_b_alias#p8                | Ultimate Debtor Private Issuer against Location Name                              | tss_loc_b_alias               |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Creditor BICORBEI against Location ISO                                            | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Instructed Agent BIC against Location ISO                                         | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Original Creditor Scheme Country against Location ISO                             | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Original Debtor Agent BIC against Location ISO                                    | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Remittance Invoicee BICORBEI against Location ISO                                 | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Remittance Invoicee Country of Residence against Location ISO                     | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Remittance Invoicer Organization Issuer against Location ISO                      | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Return Reason Additional Information against Location Name                        | tss_loc_b_name                |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Return Reason Originator BICORBEI against Location ISO                            | tss_loc_b_iso                 |
#      | 248-CrdtrBICORBEI-tss_loc_b_iso#p4                         | Return Reason Originator Country of Residence against Location ISO                | tss_loc_b_iso                 |
#      | 258-UltmtCrdtrPrvtIssr-tss_loc_b_iso#p8                    | Ultimate Creditor Private Issuer against Location ISO                             | tss_loc_b_iso                 |
#      | 258-UltmtCrdtrPrvtIssr-tss_loc_b_iso#p8                    | Ultimate Debtor Country against Location ISO                                      | tss_loc_b_iso                 |
#      | 258-UltmtCrdtrPrvtIssr-tss_loc_b_iso#p8                    | Ultimate Debtor Private Issuer against Location ISO                               | tss_loc_b_iso                 |
      | 261-DbtrAddrssLn-tss_loc_b_name#p4                         | Debtor Address Line against Location Name                                         | tss_loc_b_name                |
      | 261-DbtrAddrssLn-tss_loc_b_name#p4                         | Remittance Invoicee Town Name against Location Name                               | tss_loc_b_name                |
      | 261-DbtrAddrssLn-tss_loc_b_name#p4                         | Remittance Invoicer Contact Details Name against Location Name                    | tss_loc_b_name                |
      | 261-DbtrAddrssLn-tss_loc_b_name#p4                         | Remittance Invoicer Organization Issuer against Location Name                     | tss_loc_b_name                |
      | 262-RemitInfUnstrctrd-tss_loc_b_name#p8                    | Remittance Information Unstructured against Location Name                         | tss_loc_b_name                |
      | 262-RemitInfUnstrctrd-tss_loc_b_name#p8                    | Ultimate Creditor Contact Details Name against Location Name                      | tss_loc_b_name                |
      | 262-RemitInfUnstrctrd-tss_loc_b_name#p8                    | Ultimate Creditor Private Issuer against Location Name                            | tss_loc_b_name                |
      | 268-OrgnlCrdtrSchmAddrsLn-tss_loc_c_alias#p4               | Original Creditor Scheme Address Line against Location Name                       | tss_loc_c_alias               |
      | 268-OrgnlCrdtrSchmAddrsLn-tss_loc_c_alias#p4               | Original Creditor Scheme Town Name against Location Name                          | tss_loc_c_alias               |
      | 268-OrgnlCrdtrSchmAddrsLn-tss_loc_c_alias#p4               | Remittance Invoicer Address Line against Location Name                            | tss_loc_c_alias               |
      | 268-OrgnlCrdtrSchmAddrsLn-tss_loc_c_alias#p4               | Return Reason Additional Information against Location Name                        | tss_loc_c_alias               |
      | 272-UltmtDbtrNm-tss_loc_c_alias#p8                         | Ultimate Debtor Name against Location Name                                        | tss_loc_c_alias               |
      | 272-UltmtDbtrNm-tss_loc_c_alias#p8                         | Ultimate Debtor Organization Issuer against Location Name                         | tss_loc_c_alias               |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Charges Information Party BIC against Location ISO                                | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Creditor Scheme Country against Location ISO                                      | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Debtor Country against Location ISO                                               | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Header Instructed Agent BIC against Location ISO                                  | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Original Creditor Scheme BICORBEI against Location ISO                            | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Original Creditor Scheme Country of Residence against Location ISO                | tss_loc_c_iso                 |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Remittance Additional Information against Location Name                           | tss_loc_c_name                |
#      | 274-ChrgsInfPrtBIC-tss_loc_c_iso#p4                        | Remittance Invoicee Private Issuer against Location ISO                           | tss_loc_c_iso                 |
      | 433-RtrnRsnOrigAddrssLn-tss_g_sanc_ind_alias_fil#p4        | Return Reason Originator Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_alias_fil      |
#      | 283-UltmtCrdtrOrgIssr-tss_loc_c_iso#p8                     | Ultimate Creditor Organization Issuer against Location ISO                        | tss_loc_c_iso                 |
#      | 283-UltmtCrdtrOrgIssr-tss_loc_c_iso#p8                     | Ultimate Debtor BICORBEI against Location ISO                                     | tss_loc_c_iso                 |
#      | 283-UltmtCrdtrOrgIssr-tss_loc_c_iso#p8                     | Ultimate Debtor Country of Residence against Location ISO                         | tss_loc_c_iso                 |
#      | 283-UltmtCrdtrOrgIssr-tss_loc_c_iso#p8                     | Ultimate Debtor Organization Issuer against Location ISO                          | tss_loc_c_iso                 |
      | 287-RemitInvcPrvtIssr-tss_loc_c_name#p4                    | Remittance Invoicee Private Issuer against Location Name                          | tss_loc_c_name                |
      | 287-RemitInvcPrvtIssr-tss_loc_c_name#p4                    | Remittance Invoicer Name against Location Name                                    | tss_loc_c_name                |
      | 461-RtrnRsnOrigAddrssLn-tss_g_sanc_ind_alt_fil#p4          | Return Reason Originator Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_alt_fil        |
      | 290-UltmtCrdtrAddrssLn-tss_loc_c_name#p8                   | Ultimate Creditor Address Line against Location Name                              | tss_loc_c_name                |
      | 291-UltmtCrdtrNm-tss_loc_c_name#p8                         | Ultimate Creditor Name against Location Name                                      | tss_loc_c_name                |
      | 292-UltmtCrdtrOrgIssr-tss_loc_c_name#p8                    | Ultimate Creditor Organization Issuer against Location Name                       | tss_loc_c_name                |
      | 292-UltmtCrdtrOrgIssr-tss_loc_c_name#p8                    | Ultimate Debtor Town Name against Location Name                                   | tss_loc_c_name                |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                      | Creditor Scheme Town Name against Location Name                                   | tss_loc_o_alias               |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                      | Debtor Contact Details Name against Location Name                                 | tss_loc_o_alias               |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                      | Debtor Private Issuer against Location Name                                       | tss_loc_o_alias               |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                      | Original Creditor Scheme Name against Location Name                               | tss_loc_o_alias               |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                      | Remittance Additional Information against Location Name                           | tss_loc_o_alias               |
      | 294-CrdtrSchmTwnNm-tss_loc_o_alias#p4                      | Remittance Invoicee Address Line against Location Name                            | tss_loc_o_alias               |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Creditor Country of Residence against Location ISO                                | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Creditor Private Issuer against Location ISO                                      | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Creditor Scheme BICORBEI against Location ISO                                     | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Creditor Scheme Country of Residence against Location ISO                         | tss_loc_o_iso                 |
#      | 300b-CrdtrCntrRsdnc-tss_loc_o_iso#p4                       | Debtor Agent BIC against Location ISO                                             | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Debtor BICORBEI against Location ISO                                              | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Debtor Country of Residence against Location ISO                                  | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Debtor Private Issuer against Location ISO                                        | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Instructing Agent BIC against Location ISO                                        | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Remittance Invoicee Organization Issuer against Location ISO                      | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Remittance Invoicer Country against Location ISO                                  | tss_loc_o_iso                 |
#      | 300-CrdtrCntrRsdnc-tss_loc_o_iso#p4                        | Remittance Referred Issuer against Location ISO                                   | tss_loc_o_iso                 |
#      | 312-UltmtCrdtrCntr-tss_loc_o_iso#p8                        | Ultimate Creditor Country against Location ISO                                    | tss_loc_o_iso                 |
      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Creditor Address Line against Location Name                                       | tss_loc_o_name                |
      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Creditor Contact Details Name against Location Name                               | tss_loc_o_name                |
      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Creditor Private Issuer against Location Name                                     | tss_loc_o_name                |
      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Debtor Town Name against Location Name                                            | tss_loc_o_name                |
      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Remittance Invoicee Contact Details Name against Location Name                    | tss_loc_o_name                |
      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Remittance Invoicee Organization Issuer against Location Name                     | tss_loc_o_name                |
      | 313-CrdtrAddrssLn-tss_loc_o_name#p4                        | Remittance Referred Issuer against Location Name                                  | tss_loc_o_name                |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                        | Creditor Account against Global Fraud BBAN                                        | tss_g_fraud_bban              |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                         | Creditor Account against Global Fraud IBAN                                        | tss_g_fraud_iban              |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                        | Debtor Account against Global Fraud BBAN                                          | tss_g_fraud_bban              |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                         | Debtor Account against Global Fraud IBAN                                          | tss_g_fraud_iban              |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                        | Header Settlement Account against Global Fraud BBAN                               | tss_g_fraud_bban              |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                         | Header Settlement Account against Global Fraud IBAN                               | tss_g_fraud_iban              |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                         | Remittance Additional Information against Global Fraud IBAN                       | tss_g_fraud_iban              |
      | 326-CdtrAcct-tss_g_fraud_iban#p8IN                         | Remittance Creditor Reference against Global Fraud IBAN                           | tss_g_fraud_iban              |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                        | Original Debtor Account against Global Fraud BBAN                                 | tss_g_fraud_bban              |
      | 324-OrgDbtrAcct-tss_g_fraud_bban#p4                        | Original Settlement Account against Global Fraud BBAN                             | tss_g_fraud_bban              |
      | 330-OrgDbtrAcct-tss_g_fraud_iban#p4                        | Original Debtor Account against Global Fraud IBAN                                 | tss_g_fraud_iban              |
      | 330-OrgDbtrAcct-tss_g_fraud_iban#p4                        | Original Settlement Account against Global Fraud IBAN                             | tss_g_fraud_iban              |
      | 334-RemitInfUnstrctrd-tss_g_fraud_iban#p8                  | Remittance Information Unstructured against Global Fraud IBAN                     | tss_g_fraud_iban              |
      | 335-RtrnRsnAddInf-tss_g_fraud_bban#p4                      | Return Reason Additional Information against Global Fraud IBAN                    | tss_g_fraud_iban              |
      | 336-RemitCrdtRef-tss_g_sanc_aircraft_alias#4               | Remittance Creditor Reference against Global Sanctions Aircraft Name              | tss_g_sanc_aircraft_alias     |
      | 337-RemitAddInf-tss_g_sanc_aircraft_alt#p4                 | Remittance Additional Information against Global Sanctions Aircraft Name          | tss_g_sanc_aircraft_alt       |
      | 338-RemitAddInf-tss_g_sanc_aircraft_msn#p4                 | Remittance Additional Information against Global Sanctions Aircraft MSN           | tss_g_sanc_aircraft_msn       |
      | 338-RemitAddInf-tss_g_sanc_aircraft_msn#p4                 | Remittance Creditor Reference against Global Sanctions Aircraft MSN               | tss_g_sanc_aircraft_msn       |
      | 338-RemitAddInf-tss_g_sanc_aircraft_msn#p4                 | Return Reason Additional Information against Global Sanctions Aircraft MSN        | tss_g_sanc_aircraft_msn       |
      | 340-RemitInfUnstrctrd-tss_g_sanc_aircraft_msn#p8           | Remittance Information Unstructured against Global Sanctions Aircraft MSN         | tss_g_sanc_aircraft_msn       |
      | 342-RemitInfUnstrctrd-tss_g_sanc_aircraft_name#p8          | Remittance Information Unstructured against Global Sanctions Aircraft Name        | tss_g_sanc_aircraft_name      |
      | 343-RtrnRsnAddInf-tss_g_sanc_aircraft_name#p4              | Return Reason Additional Information against Global Sanctions Aircraft Name       | tss_g_sanc_aircraft_name      |
      | 344-CrdtrAddrLn-tss_g_sanc_ent_alt#p4                      | Creditor Address Line against Global Sanctions Entity Name                        | tss_g_sanc_ent_alt            |
      | 344-CrdtrAddrLn-tss_g_sanc_ent_alt#p4                      | Debtor Address Line against Global Sanctions Entity Name                          | tss_g_sanc_ent_alt            |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Contact Details Name against Global Sanctions Entity Name                | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Name against Global Sanctions Entity Name                                | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Organization Issuer against Global Sanctions Entity Name                 | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Private Issuer against Global Sanctions Entity Name                      | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Scheme Address Line against Global Sanctions Entity Name                 | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Creditor Scheme Name against Global Sanctions Entity Name                         | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Debtor Organization Issuer against Global Sanctions Entity Name                   | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Debtor Private Issuer against Global Sanctions Entity Name                        | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Original Creditor Scheme Address Line against Global Sanctions Entity Name        | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Original Creditor Scheme Name against Global Sanctions Entity Name                | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Additional Information against Global Sanctions Entity Name            | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Creditor Reference against Global Sanctions Entity Name                | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Creditor Reference Issuer against Global Sanctions Entity Name         | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicee Address Line against Global Sanctions Entity Name             | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicee Contact Details Name against Global Sanctions Entity Name     | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicee Organization Issuer against Global Sanctions Entity Name      | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicee Private Issuer against Global Sanctions Entity Name           | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Address Line against Global Sanctions Entity Name             | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Contact Details Name against Global Sanctions Entity Name     | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Name against Global Sanctions Entity Name                     | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Organization Issuer against Global Sanctions Entity Name      | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Invoicer Private Issuer against Global Sanctions Entity Name           | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Remittance Referred Issuer against Global Sanctions Entity Name                   | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Return Reason Additional Information against Global Sanctions Entity Name         | tss_g_sanc_ent_name           |
      | 345-CrdtCntctDtlsNm-tss_g_sanc_ent_name#p4                 | Return Reason Originator Name against Global Sanctions Entity Name                | tss_g_sanc_ent_name           |
      | 352-DbtrCntctDtlsNm-tss_g_sanc_ent_alias#p4                | Debtor Contact Details Name against Global Sanctions Entity Name                  | tss_g_sanc_ent_alias          |
      | 352-DbtrCntctDtlsNm-tss_g_sanc_ent_alias#p4                | Debtor Name against Global Sanctions Entity Name                                  | tss_g_sanc_ent_alias          |
      | 352-DbtrCntctDtlsNm-tss_g_sanc_ent_alias#p4                | Remittance Invoicee Name against Global Sanctions Entity Name                     | tss_g_sanc_ent_alias          |
      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                        | Creditor Account against Global Sanctions Entity BBAN                             | tss_g_sanc_ent_bban           |
      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                        | Debtor Account against Global Sanctions Entity BBAN                               | tss_g_sanc_ent_bban           |
      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                        | Header Settlement Account against Global Sanctions Entity BBAN                    | tss_g_sanc_ent_bban           |
      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                        | Original Debtor Account against Global Sanctions Entity BBAN                      | tss_g_sanc_ent_bban           |
      | 353-CdtrAcct-tss_g_sanc_ent_bban#p4                        | Original Settlement Account against Global Sanctions Entity BBAN                  | tss_g_sanc_ent_bban           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Charges Information Party BIC against Global Sanctions Entity BIC6                | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Creditor Agent BIC against Global Sanctions Entity BIC6                           | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Creditor BICORBEI against Global Sanctions Entity BIC6                            | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Creditor Scheme BICORBEI against Global Sanctions Entity BIC6                     | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Debtor Agent BIC against Global Sanctions Entity BIC6                             | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Debtor BICORBEI against Global Sanctions Entity BIC6                              | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Header Instructed Agent BIC against Global Sanctions Entity BIC6                  | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Instructed Agent BIC against Global Sanctions Entity BIC6                         | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Original Creditor Scheme BICORBEI against Global Sanctions Entity BIC6            | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Original Debtor Agent BIC against Global Sanctions Entity BIC6                    | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Remittance Additional Information against Global Sanctions Entity BIC6            | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Remittance Creditor Reference against Global Sanctions Entity BIC6                | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Remittance Invoicee BICORBEI against Global Sanctions Entity BIC6                 | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Return Reason Additional Information against Global Sanctions Entity BIC6         | tss_g_sanc_ent_bic6           |
      | 359-ChrgsInfPrtBIC-tss_g_sanc_ent_bic6#p4                  | Return Reason Originator BICORBEI against Global Sanctions Entity BIC6            | tss_g_sanc_ent_bic6           |
      | 373-RemitInfUnstrctrd-tss_g_sanc_ent_bic6#p8               | Remittance Information Unstructured against Global Sanctions Entity BIC6          | tss_g_sanc_ent_bic6           |
      | 373-RemitInfUnstrctrd-tss_g_sanc_ent_bic6#p8               | Ultimate Creditor BICORBEI against Global Sanctions Entity BIC6                   | tss_g_sanc_ent_bic6           |
      | 373-RemitInfUnstrctrd-tss_g_sanc_ent_bic6#p8               | Ultimate Debtor BICORBEI against Global Sanctions Entity BIC6                     | tss_g_sanc_ent_bic6           |
      | 37-RemitInfUnstrctrd-tss_l_sanc_ent_bic6#p8                | Remittance Information Unstructured against Local Sanctions Entity BIC6           | tss_l_sanc_ent_bic6           |
      | 37-RemitInfUnstrctrd-tss_l_sanc_ent_bic6#p8                | Ultimate Creditor BICORBEI against Local Sanctions Entity BIC6                    | tss_l_sanc_ent_bic6           |
      | 37-RemitInfUnstrctrd-tss_l_sanc_ent_bic6#p8                | Ultimate Debtor BICORBEI against Local Sanctions Entity BIC6                      | tss_l_sanc_ent_bic6           |
      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Creditor Account against Global Sanctions Entity IBAN                             | tss_g_sanc_ent_iban           |
      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Debtor Account against Global Sanctions Entity IBAN                               | tss_g_sanc_ent_iban           |
      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Header Settlement Account against Global Sanctions Entity IBAN                    | tss_g_sanc_ent_iban           |
      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Original Debtor Account against Global Sanctions Entity IBAN                      | tss_g_sanc_ent_iban           |
      | 380-CdtrAcct-tss_g_sanc_ent_iban#p4                        | Original Settlement Account against Global Sanctions Entity IBAN                  | tss_g_sanc_ent_iban           |
      | 385-RemitAddInf-tss_g_sanc_ent_iban#p8IN                   | Remittance Additional Information against Global Sanctions Entity IBAN            | tss_g_sanc_ent_iban           |
      | 385-RemitAddInf-tss_g_sanc_ent_iban#p8IN                   | Remittance Creditor Reference against Global Sanctions Entity IBAN                | tss_g_sanc_ent_iban           |
      | 387-RemitInfUnstrctrd-tss_g_sanc_ent_iban#p8               | Remittance Information Unstructured against Global Sanctions Entity IBAN          | tss_g_sanc_ent_iban           |
      | 388-RemitAddInf-tss_g_sanc_ent_iban#p4                     | Return Reason Additional Information against Global Sanctions Entity IBAN         | tss_g_sanc_ent_iban           |
      | 389-RemitAddInf-tss_g_sanc_ent_isin#p4                     | Remittance Additional Information against Global Sanctions Entity ISIN            | tss_g_sanc_ent_isin           |
      | 389-RemitAddInf-tss_g_sanc_ent_isin#p4                     | Remittance Creditor Reference against Global Sanctions Entity ISIN                | tss_g_sanc_ent_isin           |
      | 389-RemitAddInf-tss_g_sanc_ent_isin#p4                     | Return Reason Additional Information against Global Sanctions Entity ISIN         | tss_g_sanc_ent_isin           |
      | 391-RemitInfUnstrctrd-tss_g_sanc_ent_isin#p8               | Remittance Information Unstructured against Global Sanctions Entity ISIN          | tss_g_sanc_ent_isin           |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8               | Remittance Information Unstructured against Global Sanctions Entity Name          | tss_g_sanc_ent_name           |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8               | Ultimate Creditor Contact Details Name against Global Sanctions Entity Name       | tss_g_sanc_ent_name           |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8               | Ultimate Creditor Name against Global Sanctions Entity Name                       | tss_g_sanc_ent_name           |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8               | Ultimate Creditor Organization Issuer against Global Sanctions Entity Name        | tss_g_sanc_ent_name           |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8               | Ultimate Creditor Private Issuer against Global Sanctions Entity Name             | tss_g_sanc_ent_name           |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8               | Ultimate Debtor Organization Issuer against Global Sanctions Entity Name          | tss_g_sanc_ent_name           |
      | 401-RemitInfUnstrctrd-tss_g_sanc_ent_name#p8               | Ultimate Debtor Private Issuer against Global Sanctions Entity Name               | tss_g_sanc_ent_name           |
#      | 502-RtrnRsnOrigAddrssLn-tss_g_sanc_ind_maiden_fil#p4       | Return Reason Originator Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_maiden_fil     |
      | 530-RtrnRsnOrigAddrssLn-tss_g_sanc_ind_name_fil#p4         | Return Reason Originator Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_name_fil       |
      | 417-UltmtCrdtrAddrssLn-tss_g_sanc_ent_alt#p8               | Ultimate Creditor Address Line against Global Sanctions Entity Name               | tss_g_sanc_ent_alt            |
      | 417-UltmtCrdtrAddrssLn-tss_g_sanc_ent_alt#p8               | Ultimate Debtor Address Line against Global Sanctions Entity Name                 | tss_g_sanc_ent_alt            |
      | 423-UltmtDbtrCntctDtlsNm-tss_g_sanc_ent_alias#p8           | Ultimate Debtor Contact Details Name against Global Sanctions Entity Name         | tss_g_sanc_ent_alias          |
      | 423-UltmtDbtrCntctDtlsNm-tss_g_sanc_ent_alias#p8           | Ultimate Debtor Name against Global Sanctions Entity Name                         | tss_g_sanc_ent_alias          |
      | 427-CrdtAddrssLn-tss_g_sanc_ind_alias#p4                   | Creditor Address Line against Global Sanctions Individual Name                    | tss_g_sanc_ind_alias          |
      | 427-CrdtAddrssLn-tss_g_sanc_ind_alias#p4                   | Original Creditor Scheme Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alias          |
      | 429-UltmtDbtrCntctDtlsNm-tss_g_sanc_ind_alias#p8           | Ultimate Debtor Contact Details Name against Global Sanctions Individual Name     | tss_g_sanc_ind_alias          |
      | 430-RtrnRsnAddInf-tss_g_sanc_ind_alias_fiil#p4             | Return Reason Additional Information against Global Sanctions Individual Name     | tss_g_sanc_ind_alias_fiil     |
      | 431-RemitInvCntctDtlsNm-tss_g_sanc_ind_alias_fiimiil#p4    | Remittance Invoicer Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_alias_fiimiil  |
      | 432-RemitInfUnstrctrd-tss_g_sanc_ind_alias_fil#p8          | Remittance Information Unstructured against Global Sanctions Individual Name      | tss_g_sanc_ind_alias_fil      |
      | 98-RtrnRsnOrigAddrssLn-tss_l_sanc_ent_name#p4              | Return Reason Originator Address Line against Local Sanctions Entity Name         | tss_l_sanc_ent_name           |
      | 434-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_alias_fimil#p4   | Original Creditor Scheme Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_alias_fimil    |
      | 434-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_alias_fimil#p4   | Remittance Invoicer Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_alias_fimil    |
      | 436-UltmtDbtrAddrssLn-tss_g_sanc_ind_alias_fimil#p8        | Ultimate Debtor Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_alias_fimil    |
      | 437-CrdtCntctDtlsNm-tss_g_sanc_ind_alias_fl#p4             | Creditor Contact Details Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alias_fl       |
      | 437-CrdtCntctDtlsNm-tss_g_sanc_ind_alias_fl#p4             | Remittance Additional Information against Global Sanctions Individual Name        | tss_g_sanc_ind_alias_fl       |
      | 439-UltmtDbtrNm-tss_g_sanc_ind_alias_fl#p8                 | Ultimate Debtor Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_alias_fl       |
      | 440-DbtrNm-tss_g_sanc_ind_alias_fmiil#p4                   | Debtor Name against Global Sanctions Individual Name                              | tss_g_sanc_ind_alias_fmiil    |
      | 441-UltmtCrdtrNm-tss_g_sanc_ind_alias_fmiil#p8             | Ultimate Creditor Name against Global Sanctions Individual Name                   | tss_g_sanc_ind_alias_fmiil    |
      | 442-RemitInvcrAddrssLn-tss_g_sanc_ind_alias_fmil#p4        | Remittance Invoicer Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_alias_fmil     |
      | 443-CrdtNm-tss_g_sanc_ind_alias_fwl#p4                     | Creditor Name against Global Sanctions Individual Name                            | tss_g_sanc_ind_alias_fwl      |
      | 443-CrdtNm-tss_g_sanc_ind_alias_fwl#p4                     | Remittance Creditor Reference against Global Sanctions Individual Name            | tss_g_sanc_ind_alias_fwl      |
      | 445-DbtrAddrssLn-tss_g_sanc_ind_alias_miil#p4              | Debtor Address Line against Global Sanctions Individual Name                      | tss_g_sanc_ind_alias_miil     |
      | 445-DbtrAddrssLn-tss_g_sanc_ind_alias_miil#p4              | Remittance Invoicee Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_alias_miil     |
      | 447-UltmtCrdtrAddrssLn-tss_g_sanc_ind_alias_miil#p8        | Ultimate Creditor Address Line against Global Sanctions Individual Name           | tss_g_sanc_ind_alias_miil     |
      | 448-DbtrCntctDtlsNm-tss_g_sanc_ind_alias_mil#p4            | Debtor Contact Details Name against Global Sanctions Individual Name              | tss_g_sanc_ind_alias_mil      |
      | 449-UltmtCrdtrCntctDtlsNm-tss_g_sanc_ind_alias_mil#p8      | Ultimate Creditor Contact Details Name against Global Sanctions Individual Name   | tss_g_sanc_ind_alias_mil      |
      | 44-RemitAddInf-tss_l_sanc_ent_isin#p4                      | Remittance Additional Information against Local Sanctions Entity ISIN             | tss_l_sanc_ent_isin           |
      | 44-RemitAddInf-tss_l_sanc_ent_isin#p4                      | Remittance Creditor Reference against Local Sanctions Entity ISIN                 | tss_l_sanc_ent_isin           |
      | 44-RemitAddInf-tss_l_sanc_ent_isin#p4                      | Return Reason Additional Information against Local Sanctions Entity ISIN          | tss_l_sanc_ent_isin           |
      | 450-CrdtSchmAddrssLn-tss_g_sanc_ind_alias_ml#p4            | Creditor Scheme Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_alias_ml       |
      | 450-CrdtSchmAddrssLn-tss_g_sanc_ind_alias_ml#p4            | Remittance Invoicee Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_alias_ml       |
      | 450-CrdtSchmAddrssLn-tss_g_sanc_ind_alias_ml#p4            | Return Reason Originator Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alias_ml       |
      | 453-CrdtSchmNm-tss_g_sanc_ind_alias_mwl#p4                 | Creditor Scheme Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_alias_mwl      |
      | 453-CrdtSchmNm-tss_g_sanc_ind_alias_mwl#p4                 | Remittance Invoicee Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_alias_mwl      |
      | 455-CrdtrAddrssLn-tss_g_sanc_ind_alt#p4                    | Creditor Address Line against Global Sanctions Individual Name                    | tss_g_sanc_ind_alt            |
      | 455-CrdtrAddrssLn-tss_g_sanc_ind_alt#p4                    | Original Creditor Scheme Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alt            |
      | 457-UltmtDbtrCntctDtlsNm-tss_g_sanc_ind_alt#p8             | Ultimate Debtor Contact Details Name against Global Sanctions Individual Name     | tss_g_sanc_ind_alt            |
      | 458-RtrnRsnAddInf-tss_g_sanc_ind_alt_fiil#p4               | Return Reason Additional Information against Global Sanctions Individual Name     | tss_g_sanc_ind_alt_fiil       |
      | 459-RemitInvcrCntctDtlsNm-tss_g_sanc_ind_alt_fiimiil#p4    | Remittance Invoicer Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_alt_fiimiil    |
      | 460-RemitInfUnstrctrd-tss_g_sanc_ind_alt_fil#p8            | Remittance Information Unstructured against Global Sanctions Individual Name      | tss_g_sanc_ind_alt_fil        |
#      | 282-RtrnRsnOrigPrvtIssr-tss_loc_c_iso#p4                   | Return Reason Originator Private Issuer against Location ISO                      | tss_loc_c_iso                 |
      | 462-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_alt_fimil#p4     | Original Creditor Scheme Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_alt_fimil      |
      | 462-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_alt_fimil#p4     | Remittance Invoicer Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_alt_fimil      |
      | 464-UltmtDbtrAddrssLn-tss_g_sanc_ind_alt_fimil#p8          | Ultimate Debtor Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_alt_fimil      |
      | 465-DbtrCntctDtlsNm-tss_g_sanc_ind_alt_fl#p4               | Creditor Contact Details Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alt_fl         |
      | 465-DbtrCntctDtlsNm-tss_g_sanc_ind_alt_fl#p4               | Remittance Additional Information against Global Sanctions Individual Name        | tss_g_sanc_ind_alt_fl         |
      | 467-UltmtDbtrNm-tss_g_sanc_ind_alt_fl#p8                   | Ultimate Debtor Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_alt_fl         |
      | 468-DbtrNm-tss_g_sanc_ind_alt_fmiil#p4                     | Debtor Name against Global Sanctions Individual Name                              | tss_g_sanc_ind_alt_fmiil      |
      | 469-UltmtCrdtrNm-tss_g_sanc_ind_alt_fmiil#p8               | Ultimate Creditor Name against Global Sanctions Individual Name                   | tss_g_sanc_ind_alt_fmiil      |
      | 46-RemitInfUnstrctrd-tss_l_sanc_ent_isin#p8                | Remittance Information Unstructured against Local Sanctions Entity ISIN           | tss_l_sanc_ent_isin           |
      | 470-RemitInvcrAddrssLn-tss_g_sanc_ind_alt_fmil#p4          | Remittance Invoicer Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_alt_fmil       |
      | 471-CrdtrNm-tss_g_sanc_ind_alt_fwl#p4                      | Creditor Name against Global Sanctions Individual Name                            | tss_g_sanc_ind_alt_fwl        |
      | 471-CrdtrNm-tss_g_sanc_ind_alt_fwl#p4                      | Remittance Creditor Reference against Global Sanctions Individual Name            | tss_g_sanc_ind_alt_fwl        |
      | 473-DbtrAddrssLn-tss_g_sanc_ind_alt_miil#p4                | Debtor Address Line against Global Sanctions Individual Name                      | tss_g_sanc_ind_alt_miil       |
      | 473-DbtrAddrssLn-tss_g_sanc_ind_alt_miil#p4                | Remittance Invoicee Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_alt_miil       |
      | 475-UltmtCrdtrAddrssLn-tss_g_sanc_ind_alt_miil#p8          | Ultimate Creditor Address Line against Global Sanctions Individual Name           | tss_g_sanc_ind_alt_miil       |
      | 476-DbtrCntctDtlsNm-tss_g_sanc_ind_alt_mil#p4              | Debtor Contact Details Name against Global Sanctions Individual Name              | tss_g_sanc_ind_alt_mil        |
      | 477-UltmtCrdtrCntctDtlsNm-tss_g_sanc_ind_alt_mil#p8        | Ultimate Creditor Contact Details Name against Global Sanctions Individual Name   | tss_g_sanc_ind_alt_mil        |
      | 478-CrdtrSchmAddrssLn-tss_g_sanc_ind_alt_ml#p4             | Creditor Scheme Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_alt_ml         |
      | 478-CrdtrSchmAddrssLn-tss_g_sanc_ind_alt_ml#p4             | Remittance Invoicee Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_alt_ml         |
      | 478-CrdtrSchmAddrssLn-tss_g_sanc_ind_alt_ml#p4             | Return Reason Originator Name against Global Sanctions Individual Name            | tss_g_sanc_ind_alt_ml         |
      | 481-CrdtSchmNm-tss_g_sanc_ind_alt_mwl#p4                   | Creditor Scheme Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_alt_mwl        |
      | 481-CrdtSchmNm-tss_g_sanc_ind_alt_mwl#p4                   | Remittance Invoicee Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_alt_mwl        |
      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Creditor Account against Global Sanctions Individual BBAN                         | tss_g_sanc_ind_bban           |
      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Debtor Account against Global Sanctions Individual BBAN                           | tss_g_sanc_ind_bban           |
      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Header Settlement Account against Global Sanctions Individual BBAN                | tss_g_sanc_ind_bban           |
      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Original Debtor Account against Global Sanctions Individual BBAN                  | tss_g_sanc_ind_bban           |
      | 483-CdtrAcct-tss_g_sanc_ind_bban#p4                        | Original Settlement Account against Global Sanctions Individual BBAN              | tss_g_sanc_ind_bban           |
      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Creditor Account against Global Sanctions Individual IBAN                         | tss_g_sanc_ind_iban           |
      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Debtor Account against Global Sanctions Individual IBAN                           | tss_g_sanc_ind_iban           |
      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Header Settlement Account against Global Sanctions Individual IBAN                | tss_g_sanc_ind_iban           |
      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Original Debtor Account against Global Sanctions Individual IBAN                  | tss_g_sanc_ind_iban           |
      | 487-CdtrAcct-tss_g_sanc_ind_iban#p4                        | Original Settlement Account against Global Sanctions Individual IBAN              | tss_g_sanc_ind_iban           |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4                | Creditor Contact Details Name against Local Sanctions Entity Name                 | tss_l_sanc_ent_alias          |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4                | Creditor Scheme Address Line against Local Sanctions Entity Name                  | tss_l_sanc_ent_alias          |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4                | Creditor Scheme Name against Local Sanctions Entity Name                          | tss_l_sanc_ent_alias          |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4                | Remittance Creditor Reference against Local Sanctions Entity Name                 | tss_l_sanc_ent_alias          |
      | 48-CrdtrCntctDtlsNm-tss_l_sanc_ent_alias#p4                | Remittance Invoicer Organization Issuer against Local Sanctions Entity Name       | tss_l_sanc_ent_alias          |
      | 492-RemitAddInf-tss_g_sanc_ind_iban#p8IN                   | Remittance Additional Information against Global Sanctions Individual IBAN        | tss_g_sanc_ind_iban           |
      | 492-RemitAddInf-tss_g_sanc_ind_iban#p8IN                   | Remittance Creditor Reference against Global Sanctions Individual IBAN            | tss_g_sanc_ind_iban           |
      | 494-RemitInfUnstrctrd-tss_g_sanc_ind_iban#p8               | Remittance Information Unstructured against Global Sanctions Individual IBAN      | tss_g_sanc_ind_iban           |
      | 495-RemitAddInf-tss_g_sanc_ind_iban#p4                     | Return Reason Additional Information against Global Sanctions Individual IBAN     | tss_g_sanc_ind_iban           |
      | 496-CrdtAddrssLn-tss_g_sanc_ind_maiden#p4                  | Creditor Address Line against Global Sanctions Individual Name                    | tss_g_sanc_ind_maiden         |
      | 496-CrdtAddrssLn-tss_g_sanc_ind_maiden#p4                  | Original Creditor Scheme Name against Global Sanctions Individual Name            | tss_g_sanc_ind_maiden         |
      | 498-UltmtDbtrCntctDtlsNm-tss_g_sanc_ind_maiden#p8          | Ultimate Debtor Contact Details Name against Global Sanctions Individual Name     | tss_g_sanc_ind_maiden         |
#      | 499-RtrnRsnAddInf-tss_g_sanc_ind_maiden_fiil#p4            | Return Reason Additional Information against Global Sanctions Individual Name     | tss_g_sanc_ind_maiden_fiil    |
#      | 500-RemitInvcrCntctDtlsNm-tss_g_sanc_ind_maiden_fiimiil#p4 | Remittance Invoicer Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_maiden_fiimiil |
#      | 501-RemitInfUnstrctrd-tss_g_sanc_ind_maiden_fil#p8         | Remittance Information Unstructured against Global Sanctions Individual Name      | tss_g_sanc_ind_maiden_fil     |
      | 289-RtrnRsnOrigPrvtIssr-tss_loc_c_name#p4                  | Return Reason Originator Private Issuer against Location Name                     | tss_loc_c_name                |
#      | 503-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_maiden_fimil#p4  | Original Creditor Scheme Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_maiden_fimil   |
#      | 503-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_maiden_fimil#p4  | Remittance Invoicer Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_maiden_fimil   |
#      | 505-UltmtDbtrAddrssLn-tss_g_sanc_ind_maiden_fimil#p8       | Ultimate Debtor Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_maiden_fimil   |
#      | 506-CrdtrCntctDtlsNm-tss_g_sanc_ind_maiden_fl#p4           | Creditor Contact Details Name against Global Sanctions Individual Name            | tss_g_sanc_ind_maiden_fl      |
#      | 506-CrdtrCntctDtlsNm-tss_g_sanc_ind_maiden_fl#p4           | Remittance Additional Information against Global Sanctions Individual Name        | tss_g_sanc_ind_maiden_fl      |
#      | 508-UltmtDbtrNm-tss_g_sanc_ind_maiden_fl#p8                | Ultimate Debtor Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_maiden_fl      |
#      | 509-DbtrNm-tss_g_sanc_ind_maiden_fmiil#p4                  | Debtor Name against Global Sanctions Individual Name                              | tss_g_sanc_ind_maiden_fmiil   |
#      | 510-UltmtCrdtrNm-tss_g_sanc_ind_maiden_fmiil#p8            | Ultimate Creditor Name against Global Sanctions Individual Name                   | tss_g_sanc_ind_maiden_fmiil   |
#      | 511-RemitInvcrAddrssLn-tss_g_sanc_ind_maiden_fmil#p4       | Remittance Invoicer Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_maiden_fmil    |
#      | 512-CrdtrNm-tss_g_sanc_ind_maiden_fwl#p4                   | Creditor Name against Global Sanctions Individual Name                            | tss_g_sanc_ind_maiden_fwl     |
#      | 512-CrdtrNm-tss_g_sanc_ind_maiden_fwl#p4                   | Remittance Creditor Reference against Global Sanctions Individual Name            | tss_g_sanc_ind_maiden_fwl     |
#      | 514-DbtrAddrssLn-tss_g_sanc_ind_maiden_miil#p4             | Debtor Address Line against Global Sanctions Individual Name                      | tss_g_sanc_ind_maiden_miil    |
#      | 514-DbtrAddrssLn-tss_g_sanc_ind_maiden_miil#p4             | Remittance Invoicee Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_maiden_miil    |
#      | 516-UltmtCrdtrAddrssLn-tss_g_sanc_ind_maiden_miil#p8       | Ultimate Creditor Address Line against Global Sanctions Individual Name           | tss_g_sanc_ind_maiden_miil    |
#      | 517-DbtrCntctDtlsNm-tss_g_sanc_ind_maiden_mil#p4           | Debtor Contact Details Name against Global Sanctions Individual Name              | tss_g_sanc_ind_maiden_mil     |
#      | 518-UltmtCrdtrCntctDtlsNm-tss_g_sanc_ind_maiden_mil#p8     | Ultimate Creditor Contact Details Name against Global Sanctions Individual Name   | tss_g_sanc_ind_maiden_mil     |
#      | 519-CrdtrAddrssSchmLn-tss_g_sanc_ind_maiden_ml#p4          | Creditor Scheme Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_maiden_ml      |
#      | 519-CrdtrAddrssSchmLn-tss_g_sanc_ind_maiden_ml#p4          | Remittance Invoicee Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_maiden_ml      |
#      | 519-CrdtrAddrssSchmLn-tss_g_sanc_ind_maiden_ml#p4          | Return Reason Originator Name against Global Sanctions Individual Name            | tss_g_sanc_ind_maiden_ml      |
#      | 522-CrdtrSchmNm-tss_g_sanc_ind_maiden_mwl#p4               | Creditor Scheme Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_maiden_mwl     |
#      | 522-CrdtrSchmNm-tss_g_sanc_ind_maiden_mwl#p4               | Remittance Invoicee Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_maiden_mwl     |
      | 524-CrdtrAddrssLn-tss_g_sanc_ind_name#p4                   | Creditor Address Line against Global Sanctions Individual Name                    | tss_g_sanc_ind_name           |
      | 524-CrdtrAddrssLn-tss_g_sanc_ind_name#p4                   | Original Creditor Scheme Name against Global Sanctions Individual Name            | tss_g_sanc_ind_name           |
      | 526-UltmtDbtrCntctDtlsNm-tss_g_sanc_ind_name#p8            | Ultimate Debtor Contact Details Name against Global Sanctions Individual Name     | tss_g_sanc_ind_name           |
      | 527-RtrnRsnAddInf-tss_g_sanc_ind_name_fiil#p4              | Return Reason Additional Information against Global Sanctions Individual Name     | tss_g_sanc_ind_name_fiil      |
      | 528-RemitInvcrCntctDtlsNm-tss_g_sanc_ind_name_fiimiil#p4   | Remittance Invoicer Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_name_fiimiil   |
      | 529-RemitInfUnstrctrd-tss_g_sanc_ind_name_fil#p8           | Remittance Information Unstructured against Global Sanctions Individual Name      | tss_g_sanc_ind_name_fil       |
      | 414-RtrnRsnOrigAddrssLn-tss_g_sanc_ent_name#p4             | Return Reason Originator Private Issuer against Global Sanctions Entity Name      | tss_g_sanc_ent_name           |
      | 531-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_name_fimil#p4    | Original Creditor Scheme Address Line against Global Sanctions Individual Name    | tss_g_sanc_ind_name_fimil     |
      | 531-OrgnlCrdtrSchmAddrssLn-tss_g_sanc_ind_name_fimil#p4    | Remittance Invoicer Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_name_fimil     |
      | 533-UltmtDbtrAddrssLn-tss_g_sanc_ind_name_fimil#p8         | Ultimate Debtor Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_name_fimil     |
      | 534-CrdtrCntctDtlsNm-tss_g_sanc_ind_name_fl#p4             | Creditor Contact Details Name against Global Sanctions Individual Name            | tss_g_sanc_ind_name_fl        |
      | 534-CrdtrCntctDtlsNm-tss_g_sanc_ind_name_fl#p4             | Remittance Additional Information against Global Sanctions Individual Name        | tss_g_sanc_ind_name_fl        |
      | 536-UltmtDbtrNm-tss_g_sanc_ind_fl#p8                       | Ultimate Debtor Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_name_fl        |
      | 537-DbtrNm-tss_g_sanc_ind_name_fmiil#p4                    | Debtor Name against Global Sanctions Individual Name                              | tss_g_sanc_ind_name_fmiil     |
      | 538-UltmtCrdtrNm-tss_g_sanc_ind_name_fmiil#p8              | Ultimate Creditor Name against Global Sanctions Individual Name                   | tss_g_sanc_ind_name_fmiil     |
      | 539-RemitInvcrAddrssLn-tss_g_sanc_ind_name_fmil#p4         | Remittance Invoicer Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_name_fmil      |
      | 53-UltmtCrdtrAddrssLn-tss_l_sanc_ent_alias#p8              | Ultimate Creditor Address Line against Local Sanctions Entity Name                | tss_l_sanc_ent_alias          |
      | 53-UltmtCrdtrAddrssLn-tss_l_sanc_ent_alias#p8              | Ultimate Creditor Private Issuer against Local Sanctions Entity Name              | tss_l_sanc_ent_alias          |
      | 53-UltmtCrdtrAddrssLn-tss_l_sanc_ent_alias#p8              | Ultimate Debtor Contact Details Name against Local Sanctions Entity Name          | tss_l_sanc_ent_alias          |
      | 53-UltmtCrdtrAddrssLn-tss_l_sanc_ent_alias#p8              | Ultimate Debtor Organization Issuer against Local Sanctions Entity Name           | tss_l_sanc_ent_alias          |
      | 540-CrdtrNm-tss_g_sanc_ind_name_fwl#p4                     | Creditor Name against Global Sanctions Individual Name                            | tss_g_sanc_ind_name_fwl       |
      | 540-CrdtrNm-tss_g_sanc_ind_name_fwl#p4                     | Remittance Creditor Reference against Global Sanctions Individual Name            | tss_g_sanc_ind_name_fwl       |
      | 542-DbtrAddrssLn-tss_g_sanc_ind_name_miil#p4               | Debtor Address Line against Global Sanctions Individual Name                      | tss_g_sanc_ind_name_miil      |
      | 542-DbtrAddrssLn-tss_g_sanc_ind_name_miil#p4               | Remittance Invoicee Name against Global Sanctions Individual Name                 | tss_g_sanc_ind_name_miil      |
      | 544-UltmtCrdtrAddrssLn-tss_g_sanc_ind_name_miil#p8         | Ultimate Creditor Address Line against Global Sanctions Individual Name           | tss_g_sanc_ind_name_miil      |
      | 545-DbtrCntctDtlsNm-tss_g_sanc_ind_name_mil#p4             | Debtor Contact Details Name against Global Sanctions Individual Name              | tss_g_sanc_ind_name_mil       |
      | 546-UltmtCrdtrCntctDtlsNm-tss_g_sanc_ind_name_mil#p8       | Ultimate Creditor Contact Details Name against Global Sanctions Individual Name   | tss_g_sanc_ind_name_mil       |
      | 547-CrdtrSchmAddrssLn-tss_g_sanc_ind_name_ml#p4            | Creditor Scheme Address Line against Global Sanctions Individual Name             | tss_g_sanc_ind_name_ml        |
      | 547-CrdtrSchmAddrssLn-tss_g_sanc_ind_name_ml#p4            | Remittance Invoicee Address Line against Global Sanctions Individual Name         | tss_g_sanc_ind_name_ml        |
      | 547-CrdtrSchmAddrssLn-tss_g_sanc_ind_name_ml#p4            | Return Reason Originator Name against Global Sanctions Individual Name            | tss_g_sanc_ind_name_ml        |
      | 550-CrdtrSchmNm-tss_g_sanc_ind_name_mwl#p4                 | Creditor Scheme Name against Global Sanctions Individual Name                     | tss_g_sanc_ind_name_mwl       |
      | 550-CrdtrSchmNm-tss_g_sanc_ind_name_mwl#p4                 | Remittance Invoicee Contact Details Name against Global Sanctions Individual Name | tss_g_sanc_ind_name_mwl       |
      | 552-RemitCrdtrRef-tss_g_sanc_ship_alias#p4                 | Remittance Creditor Reference against Global Sanctions Ship Name                  | tss_g_sanc_ship_alias         |
      | 552-RemitCrdtrRef-tss_g_sanc_ship_alias#p4                 | Return Reason Additional Information against Global Sanctions Ship Name           | tss_g_sanc_ship_alias         |
      | 554-RemitAddInf-tss_g_sanc_ship_alt#p4                     | Remittance Additional Information against Global Sanctions Ship Name              | tss_g_sanc_ship_alt           |
      | 555-RemitAddInf-tss_g_sanc_ship_imo#p4                     | Remittance Additional Information against Global Sanctions Ship IMO               | tss_g_sanc_ship_imo           |
      | 555-RemitAddInf-tss_g_sanc_ship_imo#p4                     | Remittance Creditor Reference against Global Sanctions Ship IMO                   | tss_g_sanc_ship_imo           |
      | 555-RemitAddInf-tss_g_sanc_ship_imo#p4                     | Return Reason Additional Information against Global Sanctions Ship IMO            | tss_g_sanc_ship_imo           |
      | 557-RemitInfUnstrctrd-tss_g_sanc_ind_ship_imo#p8           | Remittance Information Unstructured against Global Sanctions Ship IMO             | tss_g_sanc_ship_imo           |
      | 559-RemitAddInfo-tss_g_sanc_ship_mmsi#p4                   | Remittance Additional Information against Global Sanctions Ship MMSI              | tss_g_sanc_ship_mmsi          |
      | 559-RemitAddInfo-tss_g_sanc_ship_mmsi#p4                   | Remittance Creditor Reference against Global Sanctions Ship MMSI                  | tss_g_sanc_ship_mmsi          |
      | 559-RemitAddInfo-tss_g_sanc_ship_mmsi#p4                   | Return Reason Additional Information against Global Sanctions Ship MMSI           | tss_g_sanc_ship_mmsi          |
      | 561-RemitInfUnstrctrd-tss_g_sanc_ind_ship_mmsi#p8          | Remittance Information Unstructured against Global Sanctions Ship MMSI            | tss_g_sanc_ship_mmsi          |
      | 563-RemitInfUnstrctrd-tss_g_sanc_ind_ship_name#p8          | Remittance Information Unstructured against Global Sanctions Ship Name            | tss_g_sanc_ship_name          |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                          | Creditor Scheme Name against Location Name                                        | tss_loc_n_alias               |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                          | Debtor Name against Location Name                                                 | tss_loc_n_alias               |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                          | Debtor Organization Issuer against Location Name                                  | tss_loc_n_alias               |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                          | Remittance Creditor Reference against Location Name                               | tss_loc_n_alias               |
      | 564-CrdtSchmNm-tss_loc_n_alias#p4                          | Remittance Invoicer Town Name against Location Name                               | tss_loc_n_alias               |
      | 569-UltmtDbtrAddrssLn-tss_loc_n_alias#p8                   | Ultimate Debtor Address Line against Location Name                                | tss_loc_n_alias               |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Creditor Agent BIC against Location ISO                                           | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Creditor Country against Location ISO                                             | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Creditor Organization Issuer against Location ISO                                 | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Debtor Organization Issuer against Location ISO                                   | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Header Instructing Agent BIC against Location ISO                                 | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Creditor Reference Issuer against Location ISO                         | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Invoicee Country against Location ISO                                  | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Invoicer BICORBEI against Location ISO                                 | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Invoicer Country of Residence against Location ISO                     | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Remittance Invoicer Private Issuer against Location ISO                           | tss_loc_n_iso                 |
#      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                          | Return Reason Originator Country against Location ISO                             | tss_loc_n_iso                 |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                      | Debtor Address Line against Local Sanctions Entity Name                           | tss_l_sanc_ent_alt            |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                      | Debtor Organization Issuer against Local Sanctions Entity Name                    | tss_l_sanc_ent_alt            |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                      | Original Creditor Scheme Address Line against Local Sanctions Entity Name         | tss_l_sanc_ent_alt            |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                      | Original Creditor Scheme Name against Local Sanctions Entity Name                 | tss_l_sanc_ent_alt            |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                      | Remittance Additional Information against Local Sanctions Entity Name             | tss_l_sanc_ent_alt            |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                      | Remittance Invoicee Name against Local Sanctions Entity Name                      | tss_l_sanc_ent_alt            |
      | 57-DbtrAddrssLn-tss_l_sanc_ent_alt#p4                      | Remittance Invoicer Private Issuer against Local Sanctions Entity Name            | tss_l_sanc_ent_alt            |
#      | 581-UltmtCrdtrBICORBEI-tss_loc_n_iso#p8                    | Ultimate Creditor BICORBEI against Location ISO                                   | tss_loc_n_iso                 |
#      | 581-UltmtCrdtrBICORBEI-tss_loc_n_iso#p8                    | Ultimate Creditor Country of Residence against Location ISO                       | tss_loc_n_iso                 |
      | 583-CrdtrNm-tss_loc_n_name#p4                              | Creditor Name against Location Name                                               | tss_loc_n_name                |
      | 583-CrdtrNm-tss_loc_n_name#p4                              | Creditor Organization Issuer against Location Name                                | tss_loc_n_name                |
      | 583-CrdtrNm-tss_loc_n_name#p4                              | Creditor Town Name against Location Name                                          | tss_loc_n_name                |
      | 583-CrdtrNm-tss_loc_n_name#p4                              | Remittance Creditor Reference Issuer against Location Name                        | tss_loc_n_name                |
      | 583-CrdtrNm-tss_loc_n_name#p4                              | Remittance Invoicee Name against Location Name                                    | tss_loc_n_name                |
      | 583-CrdtrNm-tss_loc_n_name#p4                              | Remittance Invoicer Private Issuer against Location Name                          | tss_loc_n_name                |
      | 583-CrdtrNm-tss_loc_n_name#p4                              | Return Reason Originator Name against Location Name                               | tss_loc_n_name                |
      | 590-UltmtCrdtrTwnNm-tss_loc_n_name#p8                      | Ultimate Creditor Town Name against Location Name                                 | tss_loc_n_name                |
      | 64-UltmtCrdtrNm-tss_l_sanc_ent_alt#p8                      | Ultimate Creditor Name against Local Sanctions Entity Name                        | tss_l_sanc_ent_alt            |
      | 64-UltmtCrdtrNm-tss_l_sanc_ent_alt#p8                      | Ultimate Debtor Private Issuer against Local Sanctions Entity Name                | tss_l_sanc_ent_alt            |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                       | Creditor Account against Local Sanctions Entity BBAN                              | tss_l_sanc_ent_bban           |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                       | Debtor Account against Local Sanctions Entity BBAN                                | tss_l_sanc_ent_bban           |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                       | Header Settlement Account against Local Sanctions Entity BBAN                     | tss_l_sanc_ent_bban           |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                       | Original Debtor Account against Local Sanctions Entity BBAN                       | tss_l_sanc_ent_bban           |
      | 67-CrdtrAccnt-tss_l_sanc_ent_bban#p4                       | Original Settlement Account against Local Sanctions Entity BBAN                   | tss_l_sanc_ent_bban           |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                             | Creditor Account against Local Fraud IBAN                                         | tss_l_fraud_iban              |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                             | Debtor Account against Local Fraud IBAN                                           | tss_l_fraud_iban              |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                             | Header Settlement Account against Local Fraud IBAN                                | tss_l_fraud_iban              |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                             | Original Debtor Account against Local Fraud IBAN                                  | tss_l_fraud_iban              |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                             | Original Settlement Account against Local Fraud IBAN                              | tss_l_fraud_iban              |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                             | Remittance Additional Information against Local Fraud IBAN                        | tss_l_fraud_iban              |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                             | Remittance Creditor Reference against Local Fraud IBAN                            | tss_l_fraud_iban              |
      | 6-CrdtrAcc-tss_l_fraud_iban#p4                             | Return Reason Additional Information against Local Fraud IBAN                     | tss_l_fraud_iban              |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                       | Creditor Account against Local Sanctions Entity IBAN                              | tss_l_sanc_ent_iban           |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                       | Debtor Account against Local Sanctions Entity IBAN                                | tss_l_sanc_ent_iban           |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                       | Header Settlement Account against Local Sanctions Entity IBAN                     | tss_l_sanc_ent_iban           |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                       | Original Debtor Account against Local Sanctions Entity IBAN                       | tss_l_sanc_ent_iban           |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                       | Original Settlement Account against Local Sanctions Entity IBAN                   | tss_l_sanc_ent_iban           |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                       | Remittance Additional Information against Local Sanctions Entity IBAN             | tss_l_sanc_ent_iban           |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                       | Remittance Creditor Reference against Local Sanctions Entity IBAN                 | tss_l_sanc_ent_iban           |
      | 71-CrdtrAccnt-tss_l_sanc_ent_iban#p4                       | Return Reason Additional Information against Local Sanctions Entity IBAN          | tss_l_sanc_ent_iban           |
      | 78-RemitInfUnstrctrd-tss_l_sanc_ent_iban#p8                | Remittance Information Unstructured against Local Sanctions Entity IBAN           | tss_l_sanc_ent_iban           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Creditor Address Line against Local Sanctions Entity Name                         | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Creditor Name against Local Sanctions Entity Name                                 | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Creditor Organization Issuer against Local Sanctions Entity Name                  | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Creditor Private Issuer against Local Sanctions Entity Name                       | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Debtor Contact Details Name against Local Sanctions Entity Name                   | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Debtor Name against Local Sanctions Entity Name                                   | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Debtor Private Issuer against Local Sanctions Entity Name                         | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Creditor Reference Issuer against Local Sanctions Entity Name          | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicee Address Line against Local Sanctions Entity Name              | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicee Contact Details Name against Local Sanctions Entity Name      | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicee Organization Issuer against Local Sanctions Entity Name       | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicee Private Issuer against Local Sanctions Entity Name            | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicer Address Line against Local Sanctions Entity Name              | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicer Contact Details Name against Local Sanctions Entity Name      | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Invoicer Name against Local Sanctions Entity Name                      | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Remittance Referred Issuer against Local Sanctions Entity Name                    | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Return Reason Additional Information against Local Sanctions Entity Name          | tss_l_sanc_ent_name           |
      | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4                    | Return Reason Originator Name against Local Sanctions Entity Name                 | tss_l_sanc_ent_name           |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8                | Remittance Information Unstructured against Local Sanctions Entity Name           | tss_l_sanc_ent_name           |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8                | Ultimate Creditor Contact Details Name against Local Sanctions Entity Name        | tss_l_sanc_ent_name           |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8                | Ultimate Creditor Organization Issuer against Local Sanctions Entity Name         | tss_l_sanc_ent_name           |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8                | Ultimate Debtor Address Line against Local Sanctions Entity Name                  | tss_l_sanc_ent_name           |
      | 88-RemitInfUnstrctrd-tss_l_sanc_ent_name#p8                | Ultimate Debtor Name against Local Sanctions Entity Name                          | tss_l_sanc_ent_name           |
      | 98-RtrnRsnOrigAddrssLn-tss_l_sanc_ent_name#p4              | Return Reason Originator Private Issuer against Local Sanctions Entity Name       | tss_l_sanc_ent_name           |
      | 244-RtrnRsnOrgntrAddrssLn-tss_loc_b_alias#p4               | Return Reason Originator Town Name against Location Name                          | tss_loc_b_alias               |


  @73-2
  @Positive
  @Functional
  @ignore
  @P2
  @Checks
  @Indexes
  @api
  Scenario Outline: Verify that SEPA message hit <Check> and <Index> on "<Match Data>" data
    Given SEPA message with id "<Message Id>" was sent and have created an alert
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

