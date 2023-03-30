@all
@common
@P2
@CaseAltinnBAU
Feature: [BAU][P2] Case Altinn

  Background:
    Given I open environment


  @DNBES-197
  @DNBES-10
  Scenario: Altinn Case Screen - Post submission data - not possible do add empty Decision Økokrim
    When I log into application by login: "admin" and password: "password"
    And I create case with type: "AML - Suspicious Activity" and Submit to Altinn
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
    And I see value: "Test2" in field: "cell_DNB_ALT_FullList_AltinnCaseReferenceStatic" in row: "1" in section name: "Post Submission Data"
    And I logout from application

  @DNBES-199
  Scenario: Altinn Case Screen - When case in status Altinn Review with attached Corporate Manual Customer which is
  implicated it is not possible to perform Unlink action
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "Test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerId: "760105000"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I link Case to New Customer as Main Subject with customerId: "760105000"
    And I create Altinn Report with caseReasons: "Annet"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I see success containing message: "Workflow action completed."
    And I logout from application

  @DNBES-199
  Scenario: Altinn Case Screen - When case in status Altinn Review with attached Corporate Manual Customer which is Implicated it is not possible to perform Unlink action (link Case to New Corporate Customer)
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "Test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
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

  @DNBES-199
  Scenario: Altinn Case Screen - When case in status Altinn Accepted with attached Corporate Manual Customer which is Implicated it is not possible to perform Unlink action
    When I log into application by login: "admin" and password: "password"
    And I create case with type: "AML - Suspicious Activity" and Submit to Altinn
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I do not see icon button with hint: "Unlink Customer from Case"
    And I logout from application


  @DNBES-199
  Scenario: Altinn Case Screen - When case in status Altinn Review with attached Corporate Manual Customer which is Implicated it is not possible to perform Unlink action (link Case to New Corporate Customer)
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "Test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I hove over element with title: "Create Customer"
    And I click element with label: "Corporate"
    And I enter value: "Test Company3" to text field: "COMPANY_NAME" in popup section
    And I select value: "Norway" from dropdown list with name: "COUNTRY_OF_RESIDENCE" in popup section
    And I click button with label: "Submit" in popup section
    And I create Altinn Report with caseReasons: "Annet"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field "UNLINK_IMG_SRC" in section name: "Customers"
    And I see success containing message: "Workflow action completed."
    And I logout from application

  @DNBES-205
  Scenario: Altinn Case Screen - Post submission data - not possible do add empty Decision Økokrim
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Manual", organizationUnit: "Norway Markets"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    And I link Case to New Customer as Main Subject with customerId: "760105000"
    And I create Altinn Report with caseReasons: "Annet"
    And I see case status: "Altinn Review"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    And I see following values in field
      | VALUE           | FIELD NAME   |
      | DNB Bank Norway | NAME_RI      |
      | admin lastname  | CONT_NAME_RI |
    And I Submit to Altinn
    And I click AML Key Action button with label: "Enter Post Submission Data"
    And I enter value: "Test" to text field: "PS_CASE_NO_OKO"
    And I click button with label: "Save"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Post Submission Data"
#    And I do not see any value in column name: "Decision Økokrim" in section: "Post Submission Data"
    And I logout from application

  @DNBES-201
  Scenario: Altinn Case Screen - ENK-Single owner companies issues while submitting altinn because they don't have first name
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
#    When I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_NAME_CUSTOMERS" where "FIRST_NAME is null AND CUSTOMER_NAME='AMERIRESOURCE TECHNOLOGIES INC-Z2X'"
#    Then I link Case to New Customer as Main Subject with customerId: "144010500"
    And I create Altinn Report with caseReasons: "Annet"
    And I Submit to Altinn
    And I logout from application

  @DNBES-25
  Scenario: Altinn Case Screen - Altinn case reason should be editable from everywhere in the case
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "PAUL RUDD"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I select value: "Korrupsjon" from dropdown list with name: "INTERNAL_CASE_REASON_STRAFF"
    And I select value: "Digitalvaluta Kryptovaluta" from dropdown list with name: "INTERNAL_CASE_REASON_PRODUKT"
    And I select value: "CEO/BEC Fraud" from dropdown list with name: "INTERNAL_CASE_REASON_MODUS"
    And I select value: "Kontaktet annet finansforetak" from dropdown list with name: "INTERNAL_CASE_REASON_TILTAK"
    And I select value: "BM - 07700" from dropdown list with name: "MT2_BUS_AREA"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    And I see following values in field
      | VALUE                         | FIELD NAME      |
      | Korrupsjon                    | IREASON_STRAFF  |
      | CEO/BEC Fraud                 | IREASON_MODUS   |
      | Digitalvaluta Kryptovaluta    | IREASON_PRODUKT |
      | Kontaktet annet finansforetak | IREASON_TILTAK  |
    And I click Key Action button with label: "Change Altinn Case Reason"
    And I select value: "Narkotika" from dropdown list with name: "INTERNAL_CASE_REASON_STRAFF"
    And I select value: "Internasjonale betalinger" from dropdown list with name: "INTERNAL_CASE_REASON_PRODUKT"
    And I select value: "Dokumentfalsk" from dropdown list with name: "INTERNAL_CASE_REASON_MODUS"
    And I select value: "Sendt avvikling" from dropdown list with name: "INTERNAL_CASE_REASON_TILTAK"
    And I click button with label: "Save"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    And I see following values in field
      | VALUE                     | FIELD NAME      |
      | Narkotika                 | IREASON_STRAFF  |
      | Dokumentfalsk             | IREASON_MODUS   |
      | Internasjonale betalinger | IREASON_PRODUKT |
      | Sendt avvikling           | IREASON_TILTAK  |
    And I logout from application


  @DNBES-301
  Scenario: Altinn Case Screen - Internal Reason Codes: Modus, Produkt, Tiltak are not shown after Return for Update action
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "PAUL RUDD"
    And I click Key Action button with label: "Create Altinn Report"
    And I run test for following jira stories: "DNBPLATMIG-3292"
    Then I see following values in field
      | VALUE                                                 | FIELD NAME                   |
      | Stråperson                                            | INTERNAL_CASE_REASON_MODUS   |
      | DNB Boligkreditt                                      | INTERNAL_CASE_REASON_PRODUKT |
      | Digitalvaluta Kryptovaluta                            | INTERNAL_CASE_REASON_PRODUKT |
      | Prepay card Utenlandske betalingsformidlere           | INTERNAL_CASE_REASON_PRODUKT |
      | Villedende og uriktig selskaps informasjon            | INTERNAL_CASE_REASON_STRAFF  |
      | Annen Økonomisk Kriminalitet Andre straffbare forhold | INTERNAL_CASE_REASON_STRAFF  |
      | Utbytte bedrageri Bedrageri                           | INTERNAL_CASE_REASON_STRAFF  |
      | Prostitusjon/ menneskehandel Menneskehandel           | INTERNAL_CASE_REASON_STRAFF  |
    And I clear step specific jiras
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I select value: "Korrupsjon" from dropdown list with name: "INTERNAL_CASE_REASON_STRAFF"
    And I select value: "Digitalvaluta Kryptovaluta" from dropdown list with name: "INTERNAL_CASE_REASON_PRODUKT"
    And I select value: "CEO/BEC Fraud" from dropdown list with name: "INTERNAL_CASE_REASON_MODUS"
    And I select value: "Kontaktet annet finansforetak" from dropdown list with name: "INTERNAL_CASE_REASON_TILTAK"
    And I select value: "BM - 07700" from dropdown list with name: "MT2_BUS_AREA"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    And I see following values in field
      | VALUE                         | FIELD NAME      |
      | Korrupsjon                    | IREASON_STRAFF  |
      | CEO/BEC Fraud                 | IREASON_MODUS   |
      | Digitalvaluta Kryptovaluta    | IREASON_PRODUKT |
      | Kontaktet annet finansforetak | IREASON_TILTAK  |
    And I click Key Action button with label: "Return for Update"
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I click button with label: "Save"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Reporting Institution"
    And I see following values in field
      | VALUE                         | FIELD NAME      |
      | Korrupsjon                    | IREASON_STRAFF  |
      | CEO/BEC Fraud                 | IREASON_MODUS   |
      | Digitalvaluta Kryptovaluta    | IREASON_PRODUKT |
      | Kontaktet annet finansforetak | IREASON_TILTAK  |
    And I logout from application


  @DNBES-289
  Scenario: Altinn Case Screen - We are not able to create Altinn cases on the AML-Employee type/sub-type cases
    When I log into application by login: "admin" and password: "password"
    And I create case with type: "AML - Employee", org_unit: "Norway Eiendom" and run Create Altinn Report
    And I see success containing message: "Workflow action completed."
    And I logout from application


  @DNBES-289
  Scenario: Altinn Case Screen - We are not able to create Altinn cases on the AML-External Employee type/sub-type cases
    When I log into application by login: "admin" and password: "password"
    And I create case with type: "AML - External Employee", org_unit: "Norway Eiendom" and run Create Altinn Report
    And I see success containing message: "Workflow action completed."
    And I logout from application

