@all
@screen
@P2
@CaseAltinnBAU
Feature: [BAU][P2] Screen BAU - Case Altinn

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"


  @DNBES-197
  @DNBES-10
  Scenario: [DNBES-197][DNBES-10] Post submission data - not possible do add empty Decision Økokrim
    When I create case with type: "AML - Suspicious Activity" and Submit to Altinn
    And I click Key Action button with label: "Enter Post Submission Data"
    And I enter value: "Test" to text field: "PS_CASE_NO_OKO"
    And I select value: "MT-report used for analysis" from dropdown list with name: "PS_DECISION_OKO"
    And I click button with label: "Save"
    And I click Key Action button with label: "Enter Post Submission Data"
    And I enter value: "Test2" to text field: "PS_CASE_NO_OKO"
    And I click button with label: "Save"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Post Submission Data"
    And I see following columns in section
      | COLUMN NAME            | SECTION NAME         |
      | Date                   | Post Submission Data |
      | Reported By            | Post Submission Data |
      | Økokrim Case Reference | Post Submission Data |
      | Decision Økokrim       | Post Submission Data |
      | Performed By           | Post Submission Data |
    Then I see value: "Test2" in field: "cell_DNB_ALT_FullList_AltinnCaseReferenceStatic" in row: "1" in section name: "Post Submission Data"
    And I logout from application

  @DNBES-199
  Scenario: [DNBES-199] When case in status Altinn Review with attached Corporate Manual Customer which is Implicated it is not possible to perform Unlink action (link Case to New Corporate Customer)
    When I create new Case with narrativeCase: "Test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I hove over element with title: "Create Customer"
    And I click element with label: "Corporate"
    And I enter value: "Test Company" to text field: "COMPANY_NAME" in popup section
    And I select value: "Norway" from dropdown list with name: "COUNTRY_OF_RESIDENCE" in popup section
    And I click button with label: "Submit" in popup section
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I hove over element with title: "Create Customer"
    And I click element with label: "Corporate"
    And I enter value: "Test Company2" to text field: "COMPANY_NAME" in popup section
    And I select value: "Norway" from dropdown list with name: "COUNTRY_OF_RESIDENCE" in popup section
    And I click button with label: "Submit" in popup section
    And I create Altinn Report with caseReasons: "Annet"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I see success containing message: "Workflow action completed."
    And I logout from application

    # DNBES-205 Post Submission Data validated in different scenarios
    # DNBES-201 AltInn Submission validated in different scenarios
    # DNBES-289 Creating Cases validated in different scenarios

  @DNBES-25
  Scenario: [DNBES-25] Altinn case reason should be editable from everywhere in the case
    When I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "PAUL RUDD"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I select value: "Korrupsjon" from dropdown list with name: "INTERNAL_CASE_REASON_STRAFF"
    And I select value: "Digitalvaluta Kryptovaluta" from dropdown list with name: "INTERNAL_CASE_REASON_PRODUKT"
    And I select value: "CEO/BEC Fraud" from dropdown list with name: "INTERNAL_CASE_REASON_MODUS"
    And I select value: "Kontaktet annet finansforetak" from dropdown list with name: "INTERNAL_CASE_REASON_TILTAK"
    And I select value: "BM - 07700" from dropdown list with name: "MT2_BUS_AREA"
    And I click button with label: "Save"
    Then I see case status: "Altinn Review"
    When I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                         |
      | Korrupsjon                    | pairRight fieldspan_DNB_Altinn_Straffebestemmelser |
      | CEO/BEC Fraud                 | pairRight fieldspan_DNB_Altinn_Modus               |
      | Digitalvaluta Kryptovaluta    | pairRight fieldspan_DNB_Altinn_Produkt             |
      | Kontaktet annet finansforetak | pairRight fieldspan_DNB_Altinn_Tiltak              |
    When I click Key Action button with label: "Change Altinn Case Reason"
    And I select value: "Narkotika" from dropdown list with name: "INTERNAL_CASE_REASON_STRAFF"
    And I select value: "Internasjonale betalinger" from dropdown list with name: "INTERNAL_CASE_REASON_PRODUKT"
    And I select value: "Dokumentfalsk" from dropdown list with name: "INTERNAL_CASE_REASON_MODUS"
    And I select value: "Sendt avvikling" from dropdown list with name: "INTERNAL_CASE_REASON_TILTAK"
    And I click button with label: "Save"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    Then I see following values in field
      | VALUE                     | FIELD NAME                                         |
      | Narkotika                 | pairRight fieldspan_DNB_Altinn_Straffebestemmelser |
      | Dokumentfalsk             | fieldspan_DNB_Altinn_Modus                         |
      | Internasjonale betalinger | fieldspan_DNB_Altinn_Produkt                       |
      | Sendt avvikling           | fieldspan_DNB_Altinn_Tiltak                        |
    And I logout from application

  @DNBES-301
  Scenario: [DNBES-301] Internal Reason Codes: Modus, Produkt, Tiltak are not shown after Return for Update action
    When I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "PAUL RUDD"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I select value: "Korrupsjon" from dropdown list with name: "INTERNAL_CASE_REASON_STRAFF"
    And I select value: "Digitalvaluta Kryptovaluta" from dropdown list with name: "INTERNAL_CASE_REASON_PRODUKT"
    And I select value: "CEO/BEC Fraud" from dropdown list with name: "INTERNAL_CASE_REASON_MODUS"
    And I select value: "Kontaktet annet finansforetak" from dropdown list with name: "INTERNAL_CASE_REASON_TILTAK"
    And I select value: "BM - 07700" from dropdown list with name: "MT2_BUS_AREA"
    And I click button with label: "Save"
    Then I see case status: "Altinn Review"
    When I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                         |
      | Korrupsjon                    | pairRight fieldspan_DNB_Altinn_Straffebestemmelser |
      | CEO/BEC Fraud                 | pairRight fieldspan_DNB_Altinn_Modus               |
      | Digitalvaluta Kryptovaluta    | pairRight fieldspan_DNB_Altinn_Produkt             |
      | Kontaktet annet finansforetak | pairRight fieldspan_DNB_Altinn_Tiltak              |
    When I click Key Action button with label: "Return for Update"
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I click button with label: "Save"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    Then I see following values in field
      | VALUE                         | FIELD NAME                                         |
      | Korrupsjon                    | pairRight fieldspan_DNB_Altinn_Straffebestemmelser |
      | CEO/BEC Fraud                 | pairRight fieldspan_DNB_Altinn_Modus               |
      | Digitalvaluta Kryptovaluta    | pairRight fieldspan_DNB_Altinn_Produkt             |
      | Kontaktet annet finansforetak | pairRight fieldspan_DNB_Altinn_Tiltak              |
    And I logout from application