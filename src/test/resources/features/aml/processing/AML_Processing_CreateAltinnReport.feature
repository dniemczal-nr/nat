@all
@common
@P2
@CreateAltinnReport
Feature: [AML][P2] Processing - In Create Altinn Report, there is possible to select many values from Reason-codes fields, check data in Reporting Institution

  Background:
    Given I open environment

  @DNBPLATMIG-576
  @DNBPLATMIG-2633
  Scenario:  Create Altinn Report - Create new case and in Altinn Case Report select many values from Reason-codes fields and check this data in Reporting Institution
    When I log into application by login: "admin" and password: "password"
    And I create new AML Case with narrativeCase: "Test test Create Altinn Report", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    #    Edit Branch NO
    When I run test for following jira stories: "DNBPLATMIG-968,DNBPLATMIG-1039"
    And I see following values in field
      | VALUE       | FIELD NAME                |
      | BA86763     | DNB_REPORTING_EMPLOYEE    |
      | 000018      | DNB_REPORTING_BRANCH      |
      | BRANCH 0018 | DNB_REPORTING_BRANCH_NAME |
    And I click button with label: "Change Reported By"
    And I enter value: "BA86762" to text field: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "000017" to text field: "DNB_REPORTING_BRANCH"
    And I enter value: "Institution" to text field: "DNB_REPORTING_EXTERNAL_INST"
    And I click button with label: "Save"
    And I see following values in field
      | VALUE       | FIELD NAME                  |
      | BA86762     | DNB_REPORTING_EMPLOYEE      |
      | 000017      | DNB_REPORTING_BRANCH        |
      | BRANCH 0017 | DNB_REPORTING_BRANCH_NAME   |
      | Institution | DNB_REPORTING_EXTERNAL_INST |
    And I click button with label: "Change Reported By"
    And I enter value: "BA86763" to text field: "DNB_REPORTING_EMPLOYEE"
    And I enter value: "000018" to text field: "DNB_REPORTING_BRANCH"
    And I click button with label: "Save"
    #  link Customer to case
    And I link Case to New Customer as Main Subject with customerName: "%A%"
#    Create Altinn Report
    And I click element with label: "Case Details"
    And I click AML Key Action button with label: "Create Altinn Report"
    When I run test for following jira stories: "DNBPLATMIG-783,DNBPLATMIG-576"
    And I see value: "Norway Eiendom" in field: "ORGUNIT_NAME"
    And I see value: "Nei" in field: "MT2_TERR_FIN"
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-428,DNBPLATMIG-576"
    And I select value: "Ja" from dropdown list with name: "MT2_TERR_FIN"
    When I run test for following jira stories: "DNBPLATMIG-427,DNBPLATMIG-576,DNBPLATMIG-861"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I see following values in dropdown field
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
      | Midlenes                               | MT2_REASON_ID       |
      | Mottakers identitet                    | MT2_REASON_ID       |
      | Overførsler av midler til/fra utlandet | MT2_REASON_ID       |
      | Unormal aktivitet på konto             | MT2_REASON_ID       |
      | Unormal bruk av bankkort/smartkort el. | MT2_REASON_ID       |
    And I select value: "BM - 07700" from dropdown list with name: "MT2_BUS_AREA"
    And I see value: "65133 - BRANCH 0018" in field: "BRANCH_NAME"
    And I see value: "BA86763 - Hanne Ness ÅseVibstad Dødsbo" in field: "EMPLOYEE_NAME"
    When I run test for following jira stories: "DNBPLATMIG-426,DNBPLATMIG-483"
    And I select values: "Konkurskriminalitet|Arbeidslivskriminalitet" from multi-choice list with name: "INTERNAL_CASE_REASON_STRAFF"
    And I select value: "E - pengeforetak" from dropdown list with name: "INTERNAL_CASE_REASON_PRODUKT"
    And I select values: "Dokumentfalsk|CEO/BEC Fraud|Sosialmanipulering" from multi-choice list with name: "INTERNAL_CASE_REASON_MODUS"
    When I run test for following jira stories: "DNBPLATMIG-2332"
    And I select values: "Kontaktet annet finansforetak|Sendt anbefaling FO|Rapportert på annet forhold enn indika" from multi-choice list with name: "INTERNAL_CASE_REASON_TILTAK"
    And I clear step specific jiras
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-1039"
    And I see value: "Institution" in field: "DNB_REPORTING_EXTERNAL_INST"
    When I run test for following jira stories: "DNBPLATMIG-572,DNBPLATMIG-431,DNBPLATMIG-894"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    And I see value: "Test test Create Altinn Report" in field: "CASE_NARRATIVE"
    And I see value: "BRANCH 0018" in field: "BR_NAME_RI"
    And I see value: "Arbeidslivskriminalitet, Konkurskriminalitet" in field: "IREASON_STRAFF"
    And I see value: "E - pengeforetak" in field: "IREASON_PRODUKT"
    And I see value: "CEO/BEC Fraud, Dokumentfalsk, Sosialmanipulering" in field: "IREASON_MODUS"
    And I see value: "Kontaktet annet finansforetak, Rapportert på annet forhold enn indika, Sendt anbefaling FO" in field: "IREASON_TILTAK"
    And I logout from application
    Then I am on login page
