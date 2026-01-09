#@all
#@smoke
#@P2
#@Smoke_SubmitToAltInnPageValidation
Feature: [DNBPLATMIG-427][DNBPLATMIG-428][DNBPLATMIG-576][DNBPLATMIG-783][DNBPLATMIG-861][DNBPLATMIG-2633][DNBPLATMIG-3056][DNBPLATMIG-2982][DNBPLATMIG-3124] Smoke - Validation of Submit To AltInn Page

  ####### Turn off Altinn related test cases
  
#  Background:
#    Given I open environment
#
#    @DNBPLATMIG-427
#    @DNBPLATMIG-428
#    @DNBPLATMIG-576
#    @DNBPLATMIG-783
#    @DNBPLATMIG-861
#    @DNBPLATMIG-2633
#    @DNBPLATMIG-3056
#    @DNBPLATMIG-2982
#    @DNBPLATMIG-3124
#  Scenario Outline: [AC S1][AC S2] Validation of Submit To AltInn Page
#    When I log into application by login: "admin" and password: "password"
#    And I create new Case with narrativeCase: "Test", type: "<type>", organizationUnit: "Norway Eiendom"
#    And I link Case to New Customer as Main Subject with customerName: "<customer>"
#    And I click AML Key Action button with label: "Create Altinn Report"
#    Then I do not see value: "Altinn Review" in field: "ALTINN_STATUS_NAME"
#    But I see value: "Norway Eiendom" in field: "pairRight fieldspan_DNB_AML_OrgUnit"
#    And I see value: "Nei" in dropdown list with name: "MT2_TERR_FIN"
#    And I see following values in dropdown field
#      | VALUE                                             | DROPDOWN FIELD NAME          |
#      | Annet                                             | MT2_REASON_ID                |
#      | Blanding av person-/firmatransaksjoner            | MT2_REASON_ID                |
#      | Destinasjon                                       | MT2_REASON_ID                |
#      | Dokumentasjon                                     | MT2_REASON_ID                |
#      | FN-lister (eller tilsvarende lister)              | MT2_REASON_ID                |
#      | Implisertes identitet                             | MT2_REASON_ID                |
#      | Implisertes oppførsel                             | MT2_REASON_ID                |
#      | Kontante transaksjoner                            | MT2_REASON_ID                |
#      | Meldt tidligere                                   | MT2_REASON_ID                |
#      | Midlenes opprinnelse                              | MT2_REASON_ID                |
#      | Mottakers identitet                               | MT2_REASON_ID                |
#      | Overførsler av midler til/fra utlandet            | MT2_REASON_ID                |
#      | Unormal aktivitet på konto                        | MT2_REASON_ID                |
#      | Unormal bruk av bankkort/smartkort el.            | MT2_REASON_ID                |
#      | Økonomisk Utroskap                                | INTERNAL_CASE_REASON_STRAFF  |
#      | Arbeidslivskriminalitet                           | INTERNAL_CASE_REASON_STRAFF  |
#      | Brudd på Aksjeloven                               | INTERNAL_CASE_REASON_STRAFF  |
#      | Heleri/ hvitvasking etter straffeloven            | INTERNAL_CASE_REASON_STRAFF  |
#      | Konkurskriminalitet                               | INTERNAL_CASE_REASON_STRAFF  |
#      | Korrupsjon                                        | INTERNAL_CASE_REASON_STRAFF  |
#      | Narkotika                                         | INTERNAL_CASE_REASON_STRAFF  |
#      | Prostitusjon/ menneskehandel Menneskehandel       | INTERNAL_CASE_REASON_STRAFF  |
#      | Regnskapsovertredelser                            | INTERNAL_CASE_REASON_STRAFF  |
#      | Skattesvik                                        | INTERNAL_CASE_REASON_STRAFF  |
#      | Terrorfinansiering                                | INTERNAL_CASE_REASON_STRAFF  |
#      | Trygdebedrageri                                   | INTERNAL_CASE_REASON_STRAFF  |
#      | Underslag                                         | INTERNAL_CASE_REASON_STRAFF  |
#      | Utbytte bedrageri Bedrageri                       | INTERNAL_CASE_REASON_STRAFF  |
#      | Ytterlig informasjon tidligere rapportert forhold | INTERNAL_CASE_REASON_STRAFF  |
#      | CEO/BEC Fraud                                     | INTERNAL_CASE_REASON_MODUS   |
#      | Dokumentfalsk                                     | INTERNAL_CASE_REASON_MODUS   |
#      | Fiktiv fakturering                                | INTERNAL_CASE_REASON_MODUS   |
#      | ID tyveri / utnyttelse                            | INTERNAL_CASE_REASON_MODUS   |
#      | Investeringsbedrageri                             | INTERNAL_CASE_REASON_MODUS   |
#      | Katalogselskap / falske fakturaer                 | INTERNAL_CASE_REASON_MODUS   |
#      | Kredittmaksimering                                | INTERNAL_CASE_REASON_MODUS   |
#      | Muldyr                                            | INTERNAL_CASE_REASON_MODUS   |
#      | Sosialmanipulering                                | INTERNAL_CASE_REASON_MODUS   |
#      | Uttaksledd                                        | INTERNAL_CASE_REASON_MODUS   |
#      | Digitalvaluta Kryptovaluta                        | INTERNAL_CASE_REASON_PRODUKT |
#      | E - pengeforetak                                  | INTERNAL_CASE_REASON_PRODUKT |
#      | Internasjonale betalinger                         | INTERNAL_CASE_REASON_PRODUKT |
#      | Markets-produkter                                 | INTERNAL_CASE_REASON_PRODUKT |
#      | Mediemonitorering                                 | INTERNAL_CASE_REASON_PRODUKT |
#      | Prepay card Utenlandske betalingsformidlere       | INTERNAL_CASE_REASON_PRODUKT |
#      | Statsgarantier og kontantstøtte Covid 19          | INTERNAL_CASE_REASON_PRODUKT |
#      | Trade Finance-produkter                           | INTERNAL_CASE_REASON_PRODUKT |
#      | Kontaktet annet finansforetak                     | INTERNAL_CASE_REASON_TILTAK  |
#      | Rapportert på annet forhold enn indika            | INTERNAL_CASE_REASON_TILTAK  |
#      | Sendt anbefaling FO                               | INTERNAL_CASE_REASON_TILTAK  |
#      | Sendt avvikling                                   | INTERNAL_CASE_REASON_TILTAK  |
#      | Sendt orientering FO and Videre analyse           | INTERNAL_CASE_REASON_TILTAK  |
#    When I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
#    And I select values: "CEO/BEC Fraud" from multi-choice list with name: "INTERNAL_CASE_REASON_MODUS"
#    And I click button with label: "Save"
#    Then I see success containing message: "CFG-20009 - Workflow action completed."
#    And I logout from application
#
#    Examples:
#      | type         | customer  |
#      | AML - Manual | PAUL RUDD |