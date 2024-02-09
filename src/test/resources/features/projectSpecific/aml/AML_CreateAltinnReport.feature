@all
@aml
@P2
@CreateAltinnReport
Feature: [AML][P2][DNBPLATMIG-576][DNBPLATMIG-2633][DNBPLATMIG-3056][DNBPLATMIG-2982] AML - In Create Altinn Report, there is possible to select many values from Reason-codes fields, check data in Reporting Institution

  Background:
    Given I open environment

  @DNBPLATMIG-576
    @DNBPLATMIG-2633
    @DNBPLATMIG-3056
    @DNBPLATMIG-2982
  Scenario Outline: [AC S1][AC S2] Create Altinn Report - Create new case and in Altinn Case Report select many values from
  Reason-codes fields and check this data in Reporting Institution
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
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
    And I click button with label: "Save"
    And I run test for following jira stories: "DNBPLATMIG-428,DNBPLATMIG-576"
    And I select value: "Ja" from dropdown list with name: "MT2_TERR_FIN"
    And I run test for following jira stories: "DNBPLATMIG-427,DNBPLATMIG-576,DNBPLATMIG-861"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I select value: "BM - 07700" from dropdown list with name: "MT2_BUS_AREA"
    Then I see value: "65133 - BRANCH 0018" in field: "pairRight fieldspan_DNB_AML_BranchName"
    And I see value: "BA86763 - Hanne Ness ÅseVibstad Dødsbo" in field: "pairRight fieldspan_DNB_AML_ABEmployeeName"
    When I run test for following jira stories: "DNBPLATMIG-426,DNBPLATMIG-483,DNBPLATMIG-3056"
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
    Then I see value: "Institution" in field: "pairRight fieldspan_DNB_AML_Case_ReportingExternalInst"
    When I run test for following jira stories: "DNBPLATMIG-572,DNBPLATMIG-431,DNBPLATMIG-894"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    Then I see value: "Test" in text field: "CASE_NARRATIVE"
    And I see following values in field
      | VALUE                                                                                      | FIELD NAME                                         |
      | BRANCH 0018                                                                                | pairRight fieldspan_DNB_Altinn_Name                |
      | Arbeidslivskriminalitet, Konkurskriminalitet                                               | pairRight fieldspan_DNB_Altinn_Straffebestemmelser |
      | E - pengeforetak                                                                           | pairRight fieldspan_DNB_Altinn_Produkt             |
      | CEO/BEC Fraud, Dokumentfalsk, Sosialmanipulering                                           | pairRight fieldspan_DNB_Altinn_Modus               |
      | Kontaktet annet finansforetak, Rapportert på annet forhold enn indika, Sendt anbefaling FO | pairRight fieldspan_DNB_Altinn_Tiltak              |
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
