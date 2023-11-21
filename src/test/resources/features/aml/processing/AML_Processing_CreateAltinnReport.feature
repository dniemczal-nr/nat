@all
@aml
@P2
@CreateAltinnReport
Feature: [AML][P2][DNBPLATMIG-576][DNBPLATMIG-2633][DNBPLATMIG-3056][DNBPLATMIG-2982] Processing - In Create Altinn Report, there is possible to select many values from Reason-codes fields, check data in Reporting Institution

  Background:
    Given I open environment

  @DNBPLATMIG-576
    @DNBPLATMIG-2633
    @DNBPLATMIG-3056
    @DNBPLATMIG-2982
  Scenario Outline: [AC S1][AC S2] Create Altinn Report - Create new case and in Altinn Case Report select many values from
  Reason-codes fields and check this data in Reporting Institution
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "Test", type: "<domain>", organizationUnit: "Norway Eiendom"
    #    Edit Branch NO
    And I run test for following jira stories: "DNBPLATMIG-968,DNBPLATMIG-1039"
    And I click button with label: "Change Reported By"
    And I enter value: "BA86762" to text field: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "000017" to text field: "DNB_REPORTING_BRANCH"
    And I enter value: "Institution" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    Then I see following values in field
      | VALUE       | FIELD NAME                                             |
      | BA86762     | pairRight fieldspan_DNB_AML_Case_ReportingEmployeeAB   |
      | 000017      | pairRight fieldspan_DNB_AML_Case_ReportingBranch_ID    |
      | BRANCH 0017 | pairRight fieldspan_DNB_AML_Case_ReportingBranchName   |
      | Institution | pairRight fieldspan_DNB_AML_Case_ReportingExternalInst |
    When I click button with label: "Change Reported By"
    And I enter value: "BA86763" to text field: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "000018" to text field: "DNB_REPORTING_BRANCH"
    And I click button with label: "Save"
    #  link Customer to case
    And I link Case to New Customer as Main Subject with customerName: "<customer>"
#    Create Altinn Report
    And I click element with label: "Case Details"
    And I click AML Key Action button with label: "Create Altinn Report"
    And I run test for following jira stories: "DNBPLATMIG-2982"
    Then I do not see value: "Altinn Review" in field: "ALTINN_STATUS_NAME"
    When I clear step specific jiras
    And I run test for following jira stories: "DNBPLATMIG-783,DNBPLATMIG-576"
    Then I see value: "Norway Eiendom" in field: "pairRight fieldspan_DNB_AML_OrgUnit"
    And I see value: "Nei" in dropdown list with name: "MT2_TERR_FIN"
    When I click button with label: "Save"
    And I run test for following jira stories: "DNBPLATMIG-428,DNBPLATMIG-576"
    And I select value: "Ja" from dropdown list with name: "MT2_TERR_FIN"
    And I run test for following jira stories: "DNBPLATMIG-427,DNBPLATMIG-576,DNBPLATMIG-861"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    Then I see following values in dropdown field
      | VALUE                                  | DROPDOWN FIELD NAME |
      | Annet                                  | MT2_REASON_ID       |
      | Blanding av person-/firmatransaksjoner | MT2_REASON_ID       |
      | Destinasjon                            | MT2_REASON_ID       |
      | Dokumentasjon                          | MT2_REASON_ID       |
      | FN-lister (eller tilsvarende lister)   | MT2_REASON_ID       |
      | Implisertes identitet                  | MT2_REASON_ID       |
      | Implisertes oppførsel                  | MT2_REASON_ID       |
      | Kontante transaksjoner                 | MT2_REASON_ID       |
      | Meldt tidligere                        | MT2_REASON_ID       |
      | Midlenes opprinnelse                   | MT2_REASON_ID       |
      | Mottakers identitet                    | MT2_REASON_ID       |
      | Overførsler av midler til/fra utlandet | MT2_REASON_ID       |
      | Unormal aktivitet på konto             | MT2_REASON_ID       |
      | Unormal bruk av bankkort/smartkort el. | MT2_REASON_ID       |
    When I select value: "BM - 07700" from dropdown list with name: "MT2_BUS_AREA"
    Then I see value: "65133 - BRANCH 0018" in field: "pairRight fieldspan_DNB_AML_BranchName"
    And I see value: "BA86763 - Hanne Ness ÅseVibstad Dødsbo" in field: "pairRight fieldspan_DNB_AML_ABEmployeeName"
    When I run test for following jira stories: "DNBPLATMIG-3124"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME          |
      | Økonomisk Utroskap                                | INTERNAL_CASE_REASON_STRAFF  |
      | Arbeidslivskriminalitet                           | INTERNAL_CASE_REASON_STRAFF  |
      | Brudd på Aksjeloven                               | INTERNAL_CASE_REASON_STRAFF  |
      | Heleri/ hvitvasking etter straffeloven            | INTERNAL_CASE_REASON_STRAFF  |
      | Konkurskriminalitet                               | INTERNAL_CASE_REASON_STRAFF  |
      | Korrupsjon                                        | INTERNAL_CASE_REASON_STRAFF  |
      | Narkotika                                         | INTERNAL_CASE_REASON_STRAFF  |
      | Prostitusjon/ menneskehandel                      | INTERNAL_CASE_REASON_STRAFF  |
      | Regnskapsovertredelser                            | INTERNAL_CASE_REASON_STRAFF  |
      | Skattesvik                                        | INTERNAL_CASE_REASON_STRAFF  |
      | Terrorfinansiering                                | INTERNAL_CASE_REASON_STRAFF  |
      | Trygdebedrageri                                   | INTERNAL_CASE_REASON_STRAFF  |
      | Underslag                                         | INTERNAL_CASE_REASON_STRAFF  |
      | Utbytte bedrageri                                 | INTERNAL_CASE_REASON_STRAFF  |
      | Ytterlig informasjon tidligere rapportert forhold | INTERNAL_CASE_REASON_STRAFF  |
      | CEO/BEC Fraud                                     | INTERNAL_CASE_REASON_MODUS   |
      | Dokumentfalsk                                     | INTERNAL_CASE_REASON_MODUS   |
      | Fiktiv fakturering                                | INTERNAL_CASE_REASON_MODUS   |
      | ID tyveri / utnyttelse                            | INTERNAL_CASE_REASON_MODUS   |
      | Investeringsbedrageri                             | INTERNAL_CASE_REASON_MODUS   |
      | Katalogselskap / falske fakturaer                 | INTERNAL_CASE_REASON_MODUS   |
      | Kredittmaksimering                                | INTERNAL_CASE_REASON_MODUS   |
      | Muldyr                                            | INTERNAL_CASE_REASON_MODUS   |
      | Sosialmanipulering                                | INTERNAL_CASE_REASON_MODUS   |
      | Uttaksledd                                        | INTERNAL_CASE_REASON_MODUS   |
      | Digitalvaluta                                     | INTERNAL_CASE_REASON_PRODUKT |
      | E - pengeforetak                                  | INTERNAL_CASE_REASON_PRODUKT |
      | Internasjonale betalinger                         | INTERNAL_CASE_REASON_PRODUKT |
      | Markets-produkter                                 | INTERNAL_CASE_REASON_PRODUKT |
      | Mediemonitorering                                 | INTERNAL_CASE_REASON_PRODUKT |
      | Prepay card                                       | INTERNAL_CASE_REASON_PRODUKT |
      | Statsgarantier og kontantstøtte Covid 19          | INTERNAL_CASE_REASON_PRODUKT |
      | Trade Finance-produkter                           | INTERNAL_CASE_REASON_PRODUKT |
      | Kontaktet annet finansforetak                     | INTERNAL_CASE_REASON_TILTAK  |
      | Rapportert på annet forhold enn indika            | INTERNAL_CASE_REASON_TILTAK  |
      | Sendt anbefaling FO                               | INTERNAL_CASE_REASON_TILTAK  |
      | Sendt avvikling                                   | INTERNAL_CASE_REASON_TILTAK  |
      | Sendt orientering FO and Videre analyse           | INTERNAL_CASE_REASON_TILTAK  |
    When I clear step specific jiras
    And I run test for following jira stories: "DNBPLATMIG-426,DNBPLATMIG-483,DNBPLATMIG-3056"
    And I select values: "Konkurskriminalitet|Arbeidslivskriminalitet" from multi-choice list with name: "INTERNAL_CASE_REASON_STRAFF"
#    And I do not see value: "Annen Økonomisk Kriminalitet" in list with name: "INTERNAL_CASE_REASON_STRAFF"
    And I select values: "Konkurskriminalitet|Arbeidslivskriminalitet" from multi-choice list with name: "INTERNAL_CASE_REASON_STRAFF"
    And I select value: "E - pengeforetak" from dropdown list with name: "INTERNAL_CASE_REASON_PRODUKT"
    And I select values: "Dokumentfalsk|CEO/BEC Fraud|Sosialmanipulering" from multi-choice list with name: "INTERNAL_CASE_REASON_MODUS"
    And I run test for following jira stories: "DNBPLATMIG-2332"
    And I select values: "Kontaktet annet finansforetak|Sendt anbefaling FO|Rapportert på annet forhold enn indika" from multi-choice list with name: "INTERNAL_CASE_REASON_TILTAK"
    And I clear step specific jiras
    And I click button with label: "Save"
    And I run test for following jira stories: "DNBPLATMIG-1039"
    Then I see value: "Institution" in field: "DNB_REPORTING_EXTERNAL_INST"
    When I run test for following jira stories: "DNBPLATMIG-572,DNBPLATMIG-431,DNBPLATMIG-894"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    Then I see value: "Test" in text field: "CASE_NARRATIVE"
    And I see following values in field
      | VALUE                                                                                      | FIELD NAME      |
      | BRANCH 0018                                                                                | BR_NAME_RI      |
      | Arbeidslivskriminalitet, Konkurskriminalitet                                               | IREASON_STRAFF  |
      | E - pengeforetak                                                                           | IREASON_PRODUKT |
      | CEO/BEC Fraud, Dokumentfalsk, Sosialmanipulering                                           | IREASON_MODUS   |
      | Kontaktet annet finansforetak, Rapportert på annet forhold enn indika, Sendt anbefaling FO | IREASON_TILTAK  |
    And I logout from application

    Examples:
      | domain                       | customer        |
      | AML                          | HENRY CAVILL    |
      | AML - Suspicious Activity    | JEREMY CLARCSON |
      | AML - Manual                 | PAUL RUDD       |
      | AML - External               | FREYA ALLAN     |
      | AML - External Employee      | VALENTIN CORIC  |
      | AML - Employee               | GEORGE CLOONEY  |
      | CDD - Employee               | HENRY CAVILL    |
      | CDD - Customer Acceptance    | JEREMY CLARCSON |
      | ODD - Employee               | PAUL RUDD       |
      | CDD - ODD                    | FREYA ALLAN     |
      | WLM                          | VALENTIN CORIC  |
      | WLM - Sanctions & PEP        | GEORGE CLOONEY  |
      | WLM - Filtering Transactions | HENRY CAVILL    |
      | WLM - Employee               | JEREMY CLARCSON |
