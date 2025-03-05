Feature: Validate the navigations of Netreveal application

  #----------------------->Author Muthu  BAE
  @LBGAML-24145 @Regression @Sprint-113
  Scenario Outline: Markets - RFB & LBCM Alert Segregation_1_l2fmuk_Create Alert
    Given User logs into Netreveal Application"L2investigatorfmuk"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<AlertName>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then verify FMBookEntity is present
    And verify UpdateFMBookEntity is present
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by Alert ID "<AlertTypeOrSubType>"
    And Open Alert
    Then verify FMBookEntity is present
    And verify UpdateFMBookEntity is present
    And Logout
    Given User logs into Netreveal Application"L2investigatoruk"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType1>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then verify FMBookEntity is not present
    And verify UpdateFMBookEntity is not present
    And Logout

    Examples: 
      | ReportingSortCode | AlertTypeOrSubType      | AlertName | AlertTypeOrSubType1 |
      |            111111 | AML - Financial Markets | Test      | AML - Manual SAR    |

  @LBGAML-24145 @Regression @Sprint-113
  Scenario Outline: Markets - RFB & LBCM Alert Segregation_3_l2fmuk_Update FM Book Entity
    Given User logs into Netreveal Application"L2investigatorfmuk"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And verify UpdateFMBookEntity dropdown values and cancel button
    And UpdateFMBookEntity
    Then verify UpdateFMBookEntity value is "LBCM"
    And Verify Alert audit details "Update FM Book Entity","Update FM Book Entity User Comment: Testing Practice","L2 FM Investigator","New","New","LBCM"
    And Logout

    Examples: 
      | ReportingSortCode | AlertTypeOrSubType      | AlertName |
      |            111111 | AML - Financial Markets | Test      |

  @LBGAML-24145 @Regression @Sprint-113
  Scenario Outline: Markets - RFB & LBCM Alert Segregation_2_l2fmuk_Key Action_Update FM Book Entity
    Given User logs into Netreveal Application"L2investigatorfmuk"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType1>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And verify UpdateFMBookEntity is present
    And ToBeInvestigated
    And verify UpdateFMBookEntity is present
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And verify UpdateFMBookEntity is present
    And Unlink
    And verify UpdateFMBookEntity is present
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType1>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to current case "<SuccessMessage>"
    And verify UpdateFMBookEntity is present
    And Unlink Alert from case
    And verify UpdateFMBookEntity is present
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType1>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to existing case "%C%","<AlertTypeOrSubType1>","<SuccessMessage>"
    And verify UpdateFMBookEntity is present
    And Unlink Alert from case
    And verify UpdateFMBookEntity is present
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType1>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by Alert ID ""
    And Assign to me "<SuccessMessage>"
    And verify UpdateFMBookEntity is present
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source and status "01/01/2023","","Inactive","<status>","<AlertTypeOrSubType1>",""
    And Open Alert
    And verify UpdateFMBookEntity is present
    And Logout

    Examples: 
      | CASE_NAME | status                   | AlertTypeOrSubType1     | ReportingSortCode | AlertTypeOrSubType | CASE_DESCRIPTION | SuccessMessage                         |
      | Test      | Closed as Non Suspicious | AML - Financial Markets |            111111 | AML - Manual SAR   | Automation Test  | CFG-20009 - Workflow action completed. |

  #Below Scenario need to click non-consent alerts
  #@LBGAML-24145  @Sprint-113
  Scenario Outline: Markets - RFB & LBCM Alert Segregation_4_l2fmuk_without FM Book Entity Value
    Given User logs into Netreveal Application"l1investigatoruk"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And RequestCloseAlert "Team Leader UK","GG_NetReveal_UK_Team_Leader"
    And Verify"<SuccessMessage>"is displayed
    And Logout
    Given User logs into Netreveal Application"l2investigatoruk"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And CloseAlertAsNoNSuspicious
    And Verify"<SuccessMessage>"is displayed
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by status "08/03/2020-03/05/2023","Active","New"
    And Open Alert
    And CloseAlertAsNoNSuspicious
    And Verify"<SuccessMessage>"is displayed
    And Logout
    Given User logs into Netreveal Application"l2investigatorplusl2cb"
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by status "08/03/2020-03/05/2023","Active","To Be Investigated"
    And Select one Alert ""
    And Link Alert to new case mass
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by status "08/03/2020-03/05/2023","Active","To Be Investigated"
    And Select three Alerts ""
    And Link Alert to new case mass
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType2>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application"l2investigatoruk"
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source and status "01/01/2023","","Active","To Be Investigated","AML - Manual SAR",""
    And Select one Alert ""
    And Link Alert to current case mass
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source and status "01/01/2023","","Active","To Be Investigated","AML - Manual SAR",""
    And Select three Alerts ""
    And Link Alert to current case mass
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And Link to current case "<SuccessMessage>"
    And Verify"<SuccessMessage>"is displayed
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source and status "01/01/2023","","Active","To Be Investigated","<AlertTypeOrSubType>",""
    And Select one Alert ""
    And Link Alert to existing case mass
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source and status "01/01/2023","","Active","To Be Investigated","<AlertTypeOrSubType>",""
    And Select three Alerts ""
    And Link Alert to existing case mass
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And Link to existing case "c%","","<SuccessMessage>"
    And Verify"<SuccessMessage>"is displayed
    And Logout

    Examples: 
      | AlertTypeOrSubType2         | ReportingSortCode | AlertTypeOrSubType | AlertTypeOrSubType1     | AlertName | Message                                                            | SuccessMessage                         |
      | AML - Corresponding Banking |            111111 | AML - Manual SAR   | AML - Financial Markets | Test      | FM Book Entity value to be updated to perform the action requested | CFG-20009 - Workflow action completed. |

  #@LBGAML-24145 @Regression @Sprint-113
  Scenario Outline: Markets - RFB & LBCM Alert Segregation_5_l2fmuk_Key Action_Update FM Book Entity_Audit
    Given User logs into Netreveal Application"L2investigatorfmuk"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","111111","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And CloseAlertAsNoNSuspicious
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source and status "01/01/2023","","Active","New","<AlertTypeOrSubType>",""
    And Open Alert
    And CloseAlertAsNoNSuspicious
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source and status "01/01/2023","","Active","To Be Investigated","<AlertTypeOrSubType>",""
    And Select one Alert "A202305101941"
    And Link Alert to new case mass
    And Verify"<Message>"is displayed
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","111111","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    And Verify"<Message>"is displayed
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source and status "01/01/2023","","Active","To Be Investigated","<AlertTypeOrSubType>",""
    And Open Alert
    And ToBeInvestigated
    And Verify"<Message>"is displayed
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source and status "01/01/2023","","Active","To Be Investigated","<AlertTypeOrSubType>",""
    And Select three Alerts "A202305101941,A202305101943,A202305101944"
    And Link Alert to current case mass
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","111111","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And Link to current case "<SuccessMessage>"
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source and status "01/01/2023","","Active","To Be Investigated","<AlertTypeOrSubType>",""
    And Select one Alert "A202305101941"
    And Link Alert to existing case mass
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source and status "01/01/2023","","Active","To Be Investigated","<AlertTypeOrSubType>",""
    And Select three Alerts ""
    And Link Alert to existing case mass
    And Verify"<Message>"is displayed
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","111111","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And Link to existing case "","","<SuccessMessage>"
    And Logout

    Examples: 
      | ReportingSortCode | AlertTypeOrSubType1 | AlertTypeOrSubType      | AlertName | Message                                                            |
      |            111111 | AML - Manual SAR    | AML - Financial Markets | Test      | FM Book Entity value to be updated to perform the action requested |

  @LBGAML-24144 @LBGAML-25966 @Sprint-113 @Sprint-119
  Scenario Outline: Markets - Get Next / Queues_1_LBG Financial Markets Daily Auto TM
    Given User logs into Netreveal Application lbgdev User
    When NavigateToAdministationAndQueingAndManageQueues
    And Search"<Queue>"and Verify "<Queue>"inManageQueues
    Then verify QueueDetails CompletedExpression "<query>"
    And verify QueueDetails "<Queue>","Alert Queue","AML","Exp - <Queue>"
    And Logout

    Examples: 
      | Queue                               | query   | Expression                                |
      | LBG Financial Markets Daily Auto TM | Query 1 | Exp - LBG Financial Markets Daily Auto TM |

  #| LBG Financial Markets Monthly Auto TM                  | Query 2 | Exp - LBG Financial Markets Monthly Auto TM                  |
  #| LBG Financial Markets Triage Manual Alerts             | Query 3 | Exp - LBG Financial Markets Triage Manual Alerts             |
  #| LBG Financial Markets To Be Investigated Manual Alerts | Query 4 | Exp - LBG Financial Markets To Be Investigated Manual Alerts |
  @LBGAML-24144-1 @LBGAML-25966 @Sprint-113 @Regression @Sprint-119
  Scenario Outline: Markets - Get Next / Queues_6_New Queues / Subscribers / Get Next
    Given User logs into Netreveal Application"TeamLeaderuk"
    When NavigateToAdministationAndQueuingandRoutingAndManageSubscribers
    And Search for users "<UserName>","<InGroup>" in Manage Subscribers
    Then Verify matching user "<UserName>" is displayed
    And Subscribe "<QueueName>"
    And Unsubscribe "<QueueName>"
    And Logout

    Examples: 
      | username     | UserName           | InGroup                         | QueueName        |
      | TeamLeaderuk | L2 FM Investigator | GG_NetReveal_UK_FM_Investigator | LBG Shared Queue |

  @LBGAML-24384 @Sprint-113 @Regression
  Scenario Outline: Markets Trade Tab List View Copy to CSV_01_Customers
    Given User logs into Netreveal Application"<username>"
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And SearchCustomer"UT_CUS_017%","<CustomerType>"
    And ClickTradesTab
    And VerifyExporttoCSV
    And Logout

    Examples: 
      | username         | password     |
      | L2investigatoruk | LBGPassword1 |

  @LBGAML-24147 @Sprint-113 @Regression
  Scenario Outline: _Markets - Dashboard to include RFB/LBCM_01_Queue Name
    Given User logs into Netreveal Application PP SupervisorUKUser
    When NavigateToGroupWorkAndAllAlertsAndFMAlert
    Then verify FMAlertDashboard QueueName Section Queues
    And Select "<QueueName>" QueueName in FMAlertDashboard
    And UnSelect "<QueueName>" QueueName in FMAlertDashboard
    And verify FMBookEntity QueueName Section Queues
    And Select "<QueueName1>" Graphs in FMAlertDashboard
    And UnSelect "<QueueName1>" Graphs in FMAlertDashboard
    And verify AlertFrequencyTypeTotal QueueName Section Queues
    #And Select "<QueueName3>" Graphs in FMAlertDashboard
    #And UnSelect "<QueueName3>" Graphs in FMAlertDashboard
    And Select "<QueueName2>" Graphs in FMAlertDashboard
    And UnSelect "<QueueName2>" Graphs in FMAlertDashboard
    And Logout

    Examples: 
      | QueueName | QueueName1 | QueueName2 | QueueName3 |
      | No Queue  | Undefined( | null(      | Monthly(   |

  @LBGAML-24147 @Sprint-113 @Regression
  Scenario: Markets - Dashboard to include RFB/LBCM_04_users
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    Then verify FMAlertDashboard QueueName Section Queues
    And Logout
    Given User logs into Netreveal Application PP L1UKUser
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    Then verify FMAlertDashboard QueueName Section Queues
    And Logout
    Given User logs into Netreveal Application"l2investigatoruk"
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    Then verify FMAlertDashboard QueueName Section Queues
    And Logout

  #------------------------------ Sprint - 114 ----------------------------------#
  #------------------------------------------------------------------------------#
  @LBGAML-24146=1 @Regression @Sprint-114
  Scenario Outline: Markets - Permissions_2_FM Alert with different User Roles
    Given User logs into Netreveal Application"<UserName>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","111111","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Logout

    Examples: 
      | UserName               | AlertTypeOrSubType      | Password  |
      | l1investigatoruk       | AML - Financial Markets | Password1 |
      | l2investigatoruk       | AML - Financial Markets | Password1 |
      | Techopsuk              | AML - Financial Markets | Password1 |
      | l2invconsents          | AML - Financial Markets | Password1 |
      | l2plusl1consents       | AML - Financial Markets | Password1 |
      | l2investigatorplusl1cb | AML - Financial Markets | Password1 |
      | l2investigatorplusl2cb | AML - Financial Markets | Password1 |
      | l1cbplusl1consents     | AML - Financial Markets | Password1 |
      | l1cbplusl2consents     | AML - Financial Markets | Password1 |
      | l2cbplusl2consents     | AML - Financial Markets | Password1 |

  #| Teammanageruk          | AML - Financial Markets | Password1 |
  #| temamangaerconsents    | AML - Financial Markets | Password1 |
  #| teamleaderuk           | AML - Financial Markets | Password1 |
  #| teamleaderconsents     | AML - Financial Markets | Password1 |
  @LBGAML-24146 @Regression @Sprint-114
  Scenario Outline: Markets - Permissions_3_Alert Workflow
    Given User logs into Netreveal Application PP L1UKUser
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And UpdateFMBookEntity
    And RequestCloseAlert "<AssignedTo>","<Groups>"
    Then Verify case status "Close Requested"
    And Logout
    Given User logs into Netreveal Application PP SupervisorUKUser
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by Alert ID ""
    And Open Alert
    And CloseAlertAsNoNSuspicious
    When Logout
    Given User logs into Netreveal Application PP QACheckUKUser
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by Alert ID ""
    And Open Alert
    And Verify case status "Closed Non Suspicious"
    When QA review
    #Then Verify alert status"QA Review"
    When Reopen Alert
    And Logout
    Given User logs into Netreveal Application PP L2UKUser
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by status "","Active","Triage"
    And Open Alert
    Then Verify key action "Close as Non Suspicious"
    And Verify key action "Link to Current Case"
    And Verify key action "Link to Existing Case"
    And Verify key action "Link to New Case"
    And Verify key action "To Be Investigated"
    And Verify key action "Update Consent"
    And Verify key action "Create Case - Manage Customer"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Verify key action "Close as Non Suspicious"
    And Verify key action "To Be Investigated"
    And Verify key action "Update FM Book Entity"
    And ToBeInvestigated
    Then Verify key action "Close as Non Suspicious"
    And Verify key action "Link to Current Case"
    And Verify key action "Link to Existing Case"
    And Verify key action "Link to New Case"
    And Verify key action "Update FM Book Entity"
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    Then Verify Alert status "Linked"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to current case "<SuccessMessage>"
    Then Verify Alert status "Linked"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to existing case "C%","","<SuccessMessage>"
    Then Verify Alert status "Linked"
    And Logout

    Examples: 
      | AlertTypeOrSubType      | AlertTypeOrSubType      | ReportingSortCode | Groups                      | AssignedTo | SuccessMessage                         |
      | AML - Financial Markets | AML - Financial Markets |            111111 | GG_NetReveal_UK_Team_Leader |            | CFG-20009 - Workflow action completed. |

  @LBGAML-24146-1
  Scenario Outline: Markets - Permissions_04_Create Alert from various location
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","Consent"
    And NavigateToBackOfficeAndSubjectsAndCustomers
    And SearchCustomerByCustomerID "UT_CUS_018_REF"
    And SelectOneCustomerFromSearchResult
    And CreateAlertOnCustomer
    And NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And Search associated party "Test",""
    And SelectOneCustomerFromSearchResult
    And CreateAlertOnCustomer
    And NavigateToBackOfficeAndSubjectsAndCounterParties
    And SearchByCounterpartyID "100188%"
    And SelectOneCounterPartyFromSearchResult
    And CreateAlertOnCustomer
    And NavigateToBackOfficeAndAccounts
    And Search Account by Sort Code "<ReportingSortCode>"
    And SelectOneCustomerFromSearchResult
    And CreateAlertOnCustomer
    And NavigateToBackOfficeAndTransactions
    And SearchTransactionByAccountID "00004300001000%"
    And SelectOneTranscation
    And CreateAlertOnCustomer
    And Logout

    Examples: 
      | AlertTypeOrSubType      | ReportingSortCode | CustomerType | CustomerName    | CustomerID1    | CreatedBetween | AlertTypeOrSubType      | AlertTypeOrSubType1         | AlertID | SuccessMessage                         |
      | AML - Financial Markets |            111111 | Personal     | AutomationTest2 | UT_CUS_018_REF | 31/07/2016     | AML - Financial Markets | AML - Correspondent Banking |         | CFG-20009 - Workflow action completed. |

  @LBGAML-24146=1 @Regression @Sprint-114
  Scenario Outline: Markets - Permissions_7_Case Workflow
    Given User logs into Netreveal Application PP L1UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    Then Verify case status "Under Investigation"
    And Move case to Pending state
    Then Verify case status "Pending"
    And Information Received
    And Verify case status "Under Investigation"
    And Request Close case "Team Leader UK","GG_NetReveal_UK_Team_Leader"
    And Logout
    Given User logs into Netreveal Application PP SupervisorUKUser
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Verify case status "AML Decision Complete - Closed"
    And Manage customers
    And Verify case status "Customer Management Decisioning - Not Reported"
    And Verify the Case Audit Details"Manage Customer(s)","","","<Name1>","AML Decision Complete - Closed","<ToStatus>","Other"
    And Logout

    Examples: 
      | Name1          | CaseClosing_Reason     | ToStatus                                       | CASE_NAME | CASE_DESCRIPTION   | CaseType                | SuccessMessage                         | ORGANIZATION_UNIT |
      | Team Leader UK | Investigation Complete | Customer Management Decisioning - Not Reported | Test      | Automation Testing | AML - Financial Markets | CFG-20009 - Workflow action completed. | United Kingdom    |

  @LBGAML-24146 @Regression @Sprint-114
  Scenario Outline: Markets - Permissions_7_Case Workflow
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details ""
    When Validate defence request details ""
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    And Update "<SARID>"
    And Logout
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    And Verify case status "AML Decision Complete - Reported and Closed"
    When Manage customers
    And Verify case status "Customer Management Decisioning - Reported"
    And Logout

    Examples: 
      | Consent | CASE_NAME | CASE_DESCRIPTION   | ORGANIZATION_UNIT | SARID  | CustomerType | CustomerName | CaseType                | AlertTypeOrSubType1         | AlertId | ReportingSortCode | SuccessMessage                         | RequestDefence |
      | Consent | Test      | Automation Testing | United Kingdom    | 112233 | Personal     | Test         | AML - Financial Markets | AML - Correspondent Banking |         |            111111 | CFG-20009 - Workflow action completed. | DAML           |

  @LBGAML-25266 @TMENDURE-37182 @Regression @Sprint-114 @issue
  Scenario Outline: 1-DEFECT-LBGAML_Linked to LBGAML-24145 testing_1_Create Case > Create Alert > Link Alert to Case
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<Description>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by Alert ID " "
    And Select one Alert ""
    And Link Alert to current case mass
    And Verify Alert audit details "Link To Current Case","Change alert status to Linked","L2 Investigator UK","To Be Investigated","Linked","To Be Investigated"
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<Description>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by type or subtype "<AlertTypeOrSubType>"
    And Select three Alerts "A%"
    And Link Alert to current case mass
    And VerifyExporttoCSV
    And Logout

    Examples: 
      | UserName         | CASE_NAME | ORGANIZATION_UNIT | Description | AlertTypeOrSubType      | AlertTypeOrSubType1         | ReportingSortCode | SuccessMessage                         | Password  |
      | l2investigatoruk | TestCase  | United Kingdom    | Test        | AML - Financial Markets | AML - Correspondent Banking |            111111 | CFG-20009 - Workflow action completed. | Password1 |

  @LBGAML-25266 @TMENDURE-37182 @Regression @Sprint-114 @issue
  Scenario Outline: 1-DEFECT-LBGAML_Linked to LBGAML-24145 testing_1_Create Case > Create Alert > Link Alert to Case
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<Description>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by Alert ID " "
    And Select one Alert ""
    And Link Alert to current case mass
    And Verify Alert audit details "Link To Current Case","Change alert status to Linked","L2 Investigator UK","To Be Investigated","Linked","To Be Investigated"
    And Logout

    Examples: 
      | UserName         | CASE_NAME      | ORGANIZATION_UNIT | Description | AlertTypeOrSubType      | AlertTypeOrSubType1         | ReportingSortCode | SuccessMessage                         |
      | l2investigatoruk | AutomationTest | United Kingdom    | Test        | AML - Financial Markets | AML - Correspondent Banking |            111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Muthu  BAE
  @LBGAML-25163 @Regression @Sprint-114
  Scenario Outline: TMENDURE-36690 Moles Print option in downloading a large file with duplicate records_Search Historic Alerts
    Given User logs into Netreveal Application"L2investigatoruk"
    When NavigateToGroupWorkAndHistoricAlertsAndSearchHistoricAlerts
    And SearchHistoricAlertByAlertID "1380021001"
    And OpenHistoricAlert
    And ClickDisclosureTab
    Then VerifyDisclosureCodeAndSubmissionAndElmerInterIDValuesInHistoricAlert
    And ClickPrintButton
    And VerifyPrintDisclosureDetails
    And Logout

    Examples: 
      | ReportingSortCode | AlertTypeOrSubType      | AlertName | AlertTypeOrSubType1 |
      |            111111 | AML - Financial Markets | Test      | AML - Manual SAR    |

  #------------------------>Author Prasanth BAE
  @LBGAML-25263-12 @TMENDURE-37152 @Sprint-114
  Scenario Outline: Error displaying when user clicks on print-1
    Given User logs into Netreveal Application"<UserName>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And CreateCase-ManageCustomers
    Then Verify case status "Customer Management Decisioning - Not Reported"
    And AssignMyAlerts "<user>"," "
    And Print Alert Details

    Examples: 
      | UserName         | user               | Description | AlertTypeOrSubType      | ReportingSortCode | SuccessMessage                         | AlertOrgUnit   |
      | l2investigatoruk | L2 Investigator UK | Test        | AML - Financial Markets |            111111 | CFG-20009 - Workflow action completed. | United Kingdom |

  #------------------------>Author Prasanth BAE
  @LBGAML-24142
  Scenario Outline: - command and control for financial market Drop down
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    Then Verify relevent results are displayed on all three tabs
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","Cases","AML All Financial Markets Cases","Case Status","Count of Cases","<Series>","<GraphType>"
    Then Verify relevent results are displayed on all three tabs
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "AML Disclosures","All Disclosures","AML All Financial Markets Disclosures","Disclosure Status","Count of Disclosures","<Series>","<GraphType>"
    Then Verify relevent results are displayed on all three tabs

    Examples: 
      | Channel | DataSource | Category                         | Dimension    | Metric          | Series | GraphType |
      | AML     | Alerts     | AML All Financial Markets Alerts | Alert Source | Count of Alerts |        | Bar       |

  #------------------------>Author Prasanth BAE
  @LBGAML-24143
  Scenario Outline: Markets - command and contro RFB/LBCM Reporting
    Given User logs into Netreveal Application"L2investigatorfmuk"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "Test","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And UpdateFMBookEntity
    And Logout
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    Then Verify FmBookEntity value on Detailed view tab

    Examples: 
      | ReportingSortCode | AlertTypeOrSubType      | Channel | DataSource | Dimension | Metric          | Series | GraphType |
      |            111111 | AML - Financial Markets | AML     | Alerts     | Alert Age | Count of Alerts |        | Bar       |

  #------------------------>Author Prasanth BAE
  @LBGAML-24391
  Scenario Outline: Markets - Trade tab list view search functionality
    Given User logs into Netreveal Application"L2investigatorfmuk"
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And SearchCustomer"<CustomerName>","<CustomerType>"
    And ClickTradesTab
    Then Verify Trade Timestamp,settlement date fields are displayed
    And Verify Timestamp,settlementdate are displayed in interactive search view
    And Verify err msg for search without entering any data
    And Verify search result for timeStamp from "<timeStamp_from>"
    And Verify search result for timeStamp to "<timeStamp_to>"
    And Verify search result for settlement date from "<settlementDate_from>"
    And Verify search result for settlement date to "<settlementDate_to>"
    And Verify search result for "<timeStamp_from>","<settlementDate_from>"
    And Fileter Trade Timestamp from "<timeStamp_from>"
    And Fileter Trade Settlement date from "<settlementDate_from>"

    Examples: 
      | CustomerName | timeStamp_from | timeStamp_to | settlementDate_from | settlementDate_to |
      | UT_CUS_021%  | 01/05/2021     | 28/02/2021   | 01/05/2021          | 01/05/2021        |

  #------------------------>Author Prasanth BAE
  @LBGAML-21578
  Scenario Outline: Filters are not working in trade tab
    Given User logs into Netreveal Application"L2investigatorfmuk"
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And SearchCustomer"<CustomerName>","<CustomerType>"
    And ClickTradesTab
    And Verify search result for "<timeStamp_from>","<settlementDate_from>"
    And Fileter Trade Timestamp from "<timeStamp_from>"
    And Fileter Trade Settlement date from "<settlementDate_from>"

    Examples: 
      | CustomerName | timeStamp_from | settlementDate_from |
      | UT_CUS_021%  | 01/05/2021     | 01/05/2021          |

  #----------------------->Author Muthu  BAE
  #NEED TO BE UPDATE
  @LBGAML-25618 @TMENDURE-37925 @Sprint-116
  Scenario Outline: Financial Markets 12M Dashboard displaying trades which are outside 12m date range
    Given User logs into Netreveal Application"<username>"
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And SearchCustomer"UT_CUS_033%","<CustomerType>"
    And ClickTradesTab
    And Logout

    Examples: 
      | username         |
      | L2investigatoruk |

  #----------------------->Author Muthu  BAE
  @LBGAML-25665 @TMENDURE-37580 @Sprint-116
  Scenario Outline: AML Financial Markets related C&C Reports showing branch name and account number information in multiple times
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    Then On summary tab verify "AML - Correspondent Banking","AML - Suspicious Activity",""link is fully displayed
    And On Detailed View tab verify All Sections are displayed
    And ExportDetailedView
    And Logout

    Examples: 
      | Channel | DataSource | Category                | Dimension | Metric          | Series | GraphType |
      | AML     | Alerts     | AML - Financial Markets | Alert Age | Count of Alerts | Bar    |           |

  @LBGAML-25664 @TMENDURE-38321 @Sprint-117 @Regression
  Scenario Outline: FM readonly Users able to assign FM ticket to themselves by performing assign to me action
    Given User logs into Netreveal Application"<UserName>"
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","To Be Investigated"
    And Assign to me "<message>"
    #And ClickAssignToMeAndVerify "<message>"
    And Logout

    #And Open case
    Examples: 
      | message                                                     | CreatedBetween | UserName         | ActiveInactive | AlertTypeOrSubType      | AlertSource | SuccessMessage                         |
      | CFG-20009 - Workflow action completed.                      | 01/01/2023     | L1investigatoruk | Active         | AML - Financial Markets |             | CFG-20009 - Workflow action completed. |
      | CFG-20009 - Workflow action completed.                      | 01/01/2023     | L2investigatoruk | Active         | AML - Financial Markets |             | CFG-20009 - Workflow action completed. |
      | CFG-20009 - Workflow action completed.                      | 01/01/2023     | TeamLeaderuk     | Active         | AML - Financial Markets |             | CFG-20009 - Workflow action completed. |
      | CFG-20009 - Workflow action completed.                      | 01/01/2023     | techopsuk        | Active         | AML - Financial Markets |             | CFG-20009 - Workflow action completed. |
      | WRN5801 - You do not have permission to perform this action | 01/01/2023     | L1investigatoruk | Active         | AML - Financial Markets | SM          | CFG-20009 - Workflow action completed. |
      | WRN5801 - You do not have permission to perform this action | 01/01/2023     | L2investigatoruk | Active         | AML - Financial Markets | SM          | CFG-20009 - Workflow action completed. |
      | WRN5801 - You do not have permission to perform this action | 01/01/2023     | TeamLeaderuk     | Active         | AML - Financial Markets | SM          | CFG-20009 - Workflow action completed. |

  @LBGAML-25721 @TMENDURE-38507 @Sprint-117 @Regression
  Scenario Outline: Case C&C report doesnt showing the FM customer management cases
    Given User logs into Netreveal Application"<UserName>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Name>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And UpdateFMBookEntity
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    When ManageCustomer(s)"Sanctions","<Name>"
    Then Verify case status "Customer Management Decisioning - Not Reported"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Name>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Manage customers
    Then Verify case status "Customer Management Decisioning - Not Reported"
    And Logout
    Given User logs into Netreveal Application hrcmukhybrid User
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Name>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<Name>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    When Update "123213"
    Then Verify case status "<CaseStatus1>"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToGroupWorkAndAllCases
    And Search by case ID and verify ""
    And Consent assumed
    And Manage customers
    Then Verify case status "<CaseStatus2>"
    #And CustomerDecisionComplete(Atlease 1 Exit)
    And Logout

    Examples: 
      | Name | CustomerType | CaseStatus2                                    | CaseStatus1                                 | ReportingSortCode | UserName         | AlertOrgUnit   | AlertTypeOrSubType      | SuccessMessage                         | Consent | RequestDefence |
      | Test | Personal     | Customer Management Decisioning - Reported     | AML Decision Complete - Reported and Closed |            111111 | L2investigatoruk | United Kingdom | AML - Financial Markets | CFG-20009 - Workflow action completed. |         |                |
      | Test | Personal     | Customer Management Decisioning - DAML Granted | DAML Awaiting Decision                      |            111111 | L2investigatoruk | United Kingdom | AML - Financial Markets | CFG-20009 - Workflow action completed. | Consent | DAML           |

  @LBGAML-25721 @TMENDURE-38507 @Sprint-117 @Regression
  Scenario Outline: Case C&C report doesnt showing the FM customer management cases
    Given User logs into Netreveal Application PP SupervisorUKUser
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    And ExportDetailedView
    And Logout

    Examples: 
      | Channel | DataSource | Category  | Dimension   | Metric         | Series | GraphType |
      | AML     | Cases      | AML Cases | Case Status | Count of Cases | Bar    |           |

  @LBGAML-25832 @TMENDURE-38647 @Sprint-117 @Regression
  Scenario Outline: HRCM cases in Customer Management statuses dont have Assign button_01
    Given User logs into Netreveal Application hrcmukhybrid User
    When NavigateToGroupWorkAndAllCases
    And Search case by status and verify "<CreatedBetween>","<status>"
    And Open case
    And AssignMyAlerts "<Username>"," "
    And Logout

    Examples: 
      | CreatedBetween | Status                                                      | Name                                 | Username           |
      | 01/01/2023     | Customer Management Decisioning - Not Reported              | GG_NetReveal_UK_Investigator-Level-2 | L2 Investigator UK |
      | 01/01/2023     | Customer Management Decisioning - Reported                  | GG_NetReveal_UK_Investigator-Level-2 | L2 Investigator UK |
      | 01/01/2023     | Customer Management Decisioning - Not Reported Pending Exit | GG_NetReveal_UK_Investigator-Level-2 | L2 Investigator UK |
      | 01/01/2023     | Customer Management Decisioning - Reported Pending Exit     | GG_NetReveal_UK_Investigator-Level-2 | L2 Investigator UK |

  @LBGAML-25719 @TMENDURE-38503 @Sprint-117 @Regression
  Scenario Outline: FM SM Alert Trade Summary is showing previous FM SM Alert Trade Summary details unless refreshed manually
    Given User logs into Netreveal Application PP SupervisorUKUser
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    Then VerifyTradeSummary
    And Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType      | AlertSource |
      | 01/01/2023     | AML - Financial Markets | SM          |

  @LBGAML-25824 @LBGAML-25741 @TMENDURE-38636 @Sprint-117 @Regression
  Scenario Outline: Tech Ops,TL & Investigator L2 FM Read only users are able to edit Disclosure created on FM Case_3_l2investigatoruk
    Given User logs into Netreveal Application"L2investigatorfmuk"
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Logout
    #Given User logs into Netreveal Application"AdminUk"
    #When Add FM Read Only Group GG_NetReveal_UK_FM_Read-Only�to l2investigatoruk�user
    #And Logout
    Given User logs into Netreveal Application"<Username>"
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    And Edit disclosure
    Then VerifyUserIsNotAbleToModifyAnyValuesWithInTheDisclosure.
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    And Edit disclosure
    And Logout

    #Given User logs into Netreveal Application"AdminUk"
    #When Remove FM Read Only Group�GG_NetReveal_UK_FM_Read-Only from�l2investigatoruk user
    Examples: 
      | Username         | CASE_NAME | CustomerName | CASE_DESCRIPTION | ORGANIZATION_UNIT | CaseType                | SuccessMessage                         | CustomerType |
      | L2investigatoruk | Test      | Test         | AutomationTest   |                   | AML - Financial Markets | CFG-20009 - Workflow action completed. | Personal     |
      | TeamLeaderUK     | Test      | Test         | AutomationTest   |                   | AML - Financial Markets | CFG-20009 - Workflow action completed. | Personal     |
      | Techopsuk        | Test      | Test         | AutomationTest   |                   | AML - Financial Markets | CFG-20009 - Workflow action completed. | Personal     |
      | L1investigatoruk | Test      | Test         | AutomationTest   |                   | AML - Financial Markets | CFG-20009 - Workflow action completed. | Personal     |

  @LBGAML-25672 @TMENDURE-38400 @Sprint-117 @Regression @retest
  Scenario Outline: Alert Details page don't have Case ID as Hyperlink for Financial Market Alert/Cases
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<AlertName>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    Then VerifyCaseIDHyperlinkAndLeadsToRespectiveCaseDetailsScreen
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<AlertName>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to current case "<SuccessMessage>"
    Then VerifyCaseIDHyperlinkAndLeadsToRespectiveCaseDetailsScreen
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<AlertName>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to existing case "<caseID>","","<SuccessMessage>"
    Then VerifyCaseIDHyperlinkAndLeadsToRespectiveCaseDetailsScreen
    And Logout

    Examples: 
      | AlertName      | AlertOrgUnit   | caseID | AlertName | AlertTypeOrSubType      | ReportingSortCode | SuccessMessage                         |
      | AutomationTest | United Kingdom | c%     | Test      | AML - Financial Markets |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-22154 @TMENDURE-30371 @Sprint-117 @Regression
  Scenario Outline: Case ID field missing in Alert Management for FM SM Alerts
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source, status and description "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","","<CaseType>"
    And Open Alert
    And UpdateFMBookEntity
    And Link to current case "<SuccessMessage>"
    Then VerifyCaseIDHyperlinkAndLeadsToRespectiveCaseDetailsScreen
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source, status and description "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","","<CaseType>"
    And Open Alert
    And UpdateFMBookEntity
    And Link to existing case "<caseID>","","<SuccessMessage>"
    Then VerifyCaseIDHyperlinkAndLeadsToRespectiveCaseDetailsScreen
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by source, status and description "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","","<CaseType>"
    And Open Alert
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    Then VerifyCaseIDHyperlinkAndLeadsToRespectiveCaseDetailsScreen
    And Logout

    Examples: 
<<<<<<< HEAD
      | caseID | CASE_NAME | CASE_DESCRIPTION | CaseType                | AlertSource | ReportingSortCode | CreatedBetween | ActiveInactive | AlertStatus        | SuccessMessage                         |
      | c%     | Test      | Automation Test  | AML - Financial Markets | SM          |            111111 | 01/01/2022     | Active         | To Be Investigated | CFG-20009 - Workflow action completed. |

  #Pre-requisite Add FM Read Only Group GG_NetReveal_UK_FM_Read-Only�to l2investigatorplusl2cb user
  @LBGAML-26632 @TMENDURE-40781 @Sprint-121
  Scenario Outline: FM ready only user able to link FM case to a TM case thru Link another case to this case action
    Given User logs into Netreveal Application CBL2User
    When CreateCaseFromHomePage
    And LinkRelatedCases"<CaseID>","<AlertTypeOrSubType>","<SuccessMessage>"

    Examples: 
      | message                                                     | AlertTypeOrSubType      | CaseID | SuccessMessage                         |
      | WRN5801 - You do not have permission to perform this action | AML - Financial Markets | c%     | CFG-20009 - Workflow action completed. |

  #Pre-requisite Add FM Read Only Group GG_NetReveal_UK_FM_Read-Only�to teamleaderuk user
  @LBGAML-26631 @TMENDURE-40777 @Sprint-121
  Scenario Outline: FM read-only user able to link FM alert to a TM case
    Given User logs into Netreveal Application PP SupervisorUKUser
    #When NavigateToMyWorkAndMyAlertsAndCreateAlert
    #And CreateAlertAndVerify "<AlertName>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    #And UpdateFMBookEntity
    When QuickCreateCaseFromHomePage
    And LinkCurrentAlert"<AlertID>","<AlertTypeOrSubType>","<message1>"

    Examples: 
      | message                                                     | AlertTypeOrSubType      | AlertID | message1                                                                     | SuccessMessage                         | AlertName | AlertOrgUnit   | ReportingSortCode |
      | WRN5801 - You do not have permission to perform this action | AML - Financial Markets | a%      | WRN5600 - FM Book Entity value to be updated to perform the action requested | CFG-20009 - Workflow action completed. | Test      | United Kingdom |            111111 |

  @LBGAML-26668 @TMENDURE-40877 @Sprint-121
  Scenario Outline: EIC - Consent cases previous status showing wrong in case search as well as C&C reports_ConsentAssumedCMnR
    Given User logs into Netreveal Application PP Consent L2UKUser
    #When NavigateToMyWorkAndMyCasesAndCreateCase
    #And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Update consent "Consent"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "DAML"
    When Validate defence request details ""
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    And Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    When Consent assumed
    Then Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
    When Customer Management Not Reviewed
    Then Verify case status "DAML Granted - Reported And Closed"
    And Logout
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    Then Previous Status "AML Decision Complete - DAML Granted - Reported and Closed"
    And ExportDetailedView

    Examples: 
      |CASE_NAME|Alert_Description|SARID |ORGANIZATION_UNIT|AlertTypeOrSubType     |ReportingSortCode|CustomerName|CustomerType| Channel | DataSource    | Category | Dimension   | Metric         | Series | GraphType | SuccessMessage                         |
      |Test     |Automation Test  |123123|United Kingdom   |AML - Financial Markets|111111           |Test        |Personal    | AML     | Consent Cases |          | Case Status | Count of Cases |        | Bar       | CFG-20009 - Workflow action completed. |

  @LBGAML-26668 @TMENDURE-40877 @Sprint-121
  Scenario Outline: EIC - Consent cases previous status showing wrong in case search as well as C&C reports_ConsentGrantedCMnR
    Given User logs into Netreveal Application PP Consent L2UKUser
    #When NavigateToMyWorkAndMyCasesAndCreateCase
    #And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Update consent "Consent"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "DAML"
    When Validate defence request details ""
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    And Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    When Consent granted
    Then Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
    When Customer Management Not Reviewed
    Then Verify case status "DAML Granted - Reported And Closed"
    And Logout
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    Then Previous Status "AML Decision Complete - DAML Granted - Reported and Closed"
    And ExportDetailedView

    Examples: 
      |CASE_NAME|Alert_Description|SARID |ORGANIZATION_UNIT|AlertTypeOrSubType     |ReportingSortCode|CustomerName|CustomerType| Channel | DataSource    | Category | Dimension   | Metric         | Series | GraphType | SuccessMessage                         |
      |Test     |Automation Test  |123123|United Kingdom   |AML - Financial Markets|111111           |Test        |Personal    | AML     | Consent Cases |          | Case Status | Count of Cases |        | Bar       | CFG-20009 - Workflow action completed. |
  @LBGAML-26668 @TMENDURE-40877 @Sprint-121
  Scenario Outline: EIC - Consent cases previous status showing wrong in case search as well as C&C reports_ConsentAssumedCMnR
    Given User logs into Netreveal Application PP Consent L2UKUser
    #When NavigateToMyWorkAndMyCasesAndCreateCase
    #And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Update consent "Consent"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "DAML"
    When Validate defence request details ""
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    And Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    When Consent refused
	 And Verify case status "DAML in Moratorium"
	And Consent assumed
    Then Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
    When Customer Management Not Reviewed
    Then Verify case status "DAML Granted - Reported And Closed"
    And Logout
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    Then Previous Status "AML Decision Complete - DAML Granted - Reported and Closed"
    And ExportDetailedView

    Examples: 
      |CASE_NAME|Alert_Description|SARID |ORGANIZATION_UNIT|AlertTypeOrSubType     |ReportingSortCode|CustomerName|CustomerType| Channel | DataSource    | Category | Dimension   | Metric         | Series | GraphType | SuccessMessage                         |
      |Test     |Automation Test  |123123|United Kingdom   |AML - Financial Markets|111111           |Test        |Personal    | AML     | Consent Cases |          | Case Status | Count of Cases |        | Bar       | CFG-20009 - Workflow action completed. |
  @LBGAML-26668 @TMENDURE-40877 @Sprint-121
  Scenario Outline: EIC - Consent cases previous status showing wrong in case search as well as C&C reports_ConsentGrantedCMnR
    Given User logs into Netreveal Application PP Consent L2UKUser
    #When NavigateToMyWorkAndMyCasesAndCreateCase
    #And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Update consent "Consent"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "DAML"
    When Validate defence request details ""
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    And Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    When Consent refused
	 And Verify case status "DAML in Moratorium"
	And Consent granted
    Then Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
    When Customer Management Not Reviewed
    Then Verify case status "DAML Granted - Reported And Closed"
    And Logout
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    Then Previous Status "AML Decision Complete - DAML Granted - Reported and Closed"
    And ExportDetailedView

    Examples: 
      |CASE_NAME|Alert_Description|SARID |ORGANIZATION_UNIT|AlertTypeOrSubType     |ReportingSortCode|CustomerName|CustomerType| Channel | DataSource    | Category | Dimension   | Metric         | Series | GraphType | SuccessMessage                         |
      |Test     |Automation Test  |123123|United Kingdom   |AML - Financial Markets|111111           |Test        |Personal    | AML     | Consent Cases |          | Case Status | Count of Cases |        | Bar       | CFG-20009 - Workflow action completed. |
  @LBGAML-26668 @TMENDURE-40877 @Sprint-121
  Scenario Outline: EIC - Consent cases previous status showing wrong in case search as well as C&C reports_ConsentAssumedCust
    Given User logs into Netreveal Application PP Consent L2UKUser
    #When NavigateToMyWorkAndMyCasesAndCreateCase
    #And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Update consent "Consent"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "DAML"
    When Validate defence request details ""
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    And Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    When Consent assumed
    Then Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
    When Manage customers
    Then Verify case status "Customer Management Decisioning - DAML Granted"
    And Logout
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    Then Previous Status "AML Decision Complete - DAML Granted - Reported and Closed"
    And ExportDetailedView

    Examples: 
      |CASE_NAME|Alert_Description|SARID |ORGANIZATION_UNIT|AlertTypeOrSubType     |ReportingSortCode|CustomerName|CustomerType| Channel | DataSource    | Category | Dimension   | Metric         | Series | GraphType | SuccessMessage                         |
      |Test     |Automation Test  |123123|United Kingdom   |AML - Financial Markets|111111           |Test        |Personal    | AML     | Consent Cases |          | Case Status | Count of Cases |        | Bar       | CFG-20009 - Workflow action completed. |

   @LBGAML-26668 @TMENDURE-40877 @Sprint-121
  Scenario Outline: EIC - Consent cases previous status showing wrong in case search as well as C&C reports_ConsentAssumedCust
    Given User logs into Netreveal Application PP Consent L2UKUser
    #When NavigateToMyWorkAndMyCasesAndCreateCase
    #And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Update consent "Consent"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "DAML"
    When Validate defence request details ""
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    And Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    When Consent refused
	 And Verify case status "DAML in Moratorium"
	And Consent assumed
    Then Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
    When Manage customers
    Then Verify case status "Customer Management Decisioning - DAML Granted"
    And Logout
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    Then Previous Status "AML Decision Complete - DAML Granted - Reported and Closed"
    And ExportDetailedView

    Examples: 
      |CASE_NAME|Alert_Description|SARID |ORGANIZATION_UNIT|AlertTypeOrSubType     |ReportingSortCode|CustomerName|CustomerType| Channel | DataSource    | Category | Dimension   | Metric         | Series | GraphType | SuccessMessage                         |
      |Test     |Automation Test  |123123|United Kingdom   |AML - Financial Markets|111111           |Test        |Personal    | AML     | Consent Cases |          | Case Status | Count of Cases |        | Bar       | CFG-20009 - Workflow action completed. |
  @LBGAML-26668 @TMENDURE-40877 @Sprint-121
  Scenario Outline: EIC - Consent cases previous status showing wrong in case search as well as C&C reports_ConsentGrantedManCust
    Given User logs into Netreveal Application PP Consent L2UKUser
    #When NavigateToMyWorkAndMyCasesAndCreateCase
    #And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Update consent "Consent"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "DAML"
    When Validate defence request details ""
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    And Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    #When ConsentRefused
	 #And Verify case status "DAML in Moratorium"
	And Consent granted
    Then Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
    When Manage customers
    Then Verify case status "Customer Management Decisioning - DAML Granted"
    And Logout
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    Then Previous Status "AML Decision Complete - DAML Granted - Reported and Closed"
    And ExportDetailedView

    Examples: 
      |CASE_NAME|Alert_Description|SARID |ORGANIZATION_UNIT|AlertTypeOrSubType     |ReportingSortCode|CustomerName|CustomerType| Channel | DataSource    | Category | Dimension   | Metric         | Series | GraphType | SuccessMessage                         |
      |Test     |Automation Test  |123123|United Kingdom   |AML - Financial Markets|111111           |Test        |Personal    | AML     | Consent Cases |          | Case Status | Count of Cases |        | Bar       | CFG-20009 - Workflow action completed. |
 @LBGAML-26668 @TMENDURE-40877 @Sprint-121
  Scenario Outline: EIC - Consent cases previous status showing wrong in case search as well as C&C reports_ConsentGrantedCust
    Given User logs into Netreveal Application PP Consent L2UKUser
    #When NavigateToMyWorkAndMyCasesAndCreateCase
    #And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Update consent "Consent"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "DAML"
    When Validate defence request details ""
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    And Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    When Consent granted
    Then Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
       When Manage customers
    Then Verify case status "Customer Management Decisioning - DAML Granted"
    And Logout
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    Then Previous Status "AML Decision Complete - DAML Granted - Reported and Closed"
    And ExportDetailedView

    Examples: 
      |CASE_NAME|Alert_Description|SARID |ORGANIZATION_UNIT|AlertTypeOrSubType     |ReportingSortCode|CustomerName|CustomerType| Channel | DataSource    | Category | Dimension   | Metric         | Series | GraphType | SuccessMessage                         |
      |Test     |Automation Test  |123123|United Kingdom   |AML - Financial Markets|111111           |Test        |Personal    | AML     | Consent Cases |          | Case Status | Count of Cases |        | Bar       | CFG-20009 - Workflow action completed. |

  @LBGAML-26668 @TMENDURE-40877 @Sprint-121
  Scenario Outline: EIC - Consent cases previous status showing wrong in case search as well as C&C reports_OrderRecieved
    Given User logs into Netreveal Application PP Consent L2UKUser
    #When NavigateToMyWorkAndMyCasesAndCreateCase
    #And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Update consent "Consent"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "DAML"
    When Validate defence request details ""
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    And Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    When Consent refused
	And Verify case status "DAML in Moratorium"
    When Order received
    Then Verify case status "Order Received - Reported and Closed"
    And Logout
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    Then Previous Status "DAML in Moratorium"
    And ExportDetailedView

    Examples: 
      |CASE_NAME|Alert_Description|SARID |ORGANIZATION_UNIT|AlertTypeOrSubType     |ReportingSortCode|CustomerName|CustomerType| Channel | DataSource    | Category | Dimension   | Metric         | Series | GraphType | SuccessMessage                         |
      |Test     |Automation Test  |123123|United Kingdom   |AML - Financial Markets|111111           |Test        |Personal    | AML     | Consent Cases |          | Case Status | Count of Cases |        | Bar       | CFG-20009 - Workflow action completed. |
  @LBGAML-26668 @TMENDURE-40877 @Sprint-121
  Scenario Outline: EIC - Consent cases previous status showing wrong in case search as well as C&C reports_ExitNotConfirmed
    Given User logs into Netreveal Application PP Consent L2UKUser
    #When NavigateToMyWorkAndMyCasesAndCreateCase
    #And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Update consent "Consent"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "DAML"
    When Validate defence request details ""
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    And Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    When Consent refused
	And Verify case status "DAML in Moratorium"
   And Consent assumed
   	And Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
   When Manage customers
    Then Verify case status "Customer Management Decisioning - DAML Granted"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case consent
	When CustomerDecisionComplete(Atlease 1 Exit)
	 Then Verify case status "Customer Management Decisioning - DAML Granted Pending Exit"
	 When  ExitNotConfirmed
	  Then Verify case status "Customer Management Decisioning - DAML Granted"
     And Logout
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    Then Previous Status "Customer Management Decisioning - DAML Granted Pending Exit"
    And ExportDetailedView

    Examples: 
      |CASE_NAME|Alert_Description|SARID |ORGANIZATION_UNIT|AlertTypeOrSubType     |ReportingSortCode|CustomerName|CustomerType| Channel | DataSource    | Category | Dimension   | Metric         | Series | GraphType | SuccessMessage                         |
      |Test     |Automation Test  |123123|United Kingdom   |AML - Financial Markets|111111           |Test        |Personal    | AML     | Consent Cases |          | Case Status | Count of Cases |        | Bar       | CFG-20009 - Workflow action completed. |

 
  @LBGAML-26662 @TMENDURE-40852 @Sprint-121
  Scenario Outline: EIC - Consent cases Previous previous status showing wrong and some cases showing 'No value' in C&C reports
    Given User logs into Netreveal Application PP Consent L2UKUser
    #When NavigateToMyWorkAndMyCasesAndCreateCase
    #And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Update consent "Consent"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "DAML"
    When Validate defence request details ""
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When NavigateToGroupWorkAndAllDisclosures
    And Search disclosure by disclosure ID ""
    And Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToGroupWorkAndAllCases
    And Search case by case ID and verify ""
    And Open case
    When Consent assumed
	And Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
    When Customer Management Not Reviewed
    Then Verify case status "DAML Granted - Reported and Closed"
    And Logout
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    Then PreviousPrevious Status "DAML Awaiting Decision"
    And ExportDetailedView

    Examples: 
      |CASE_NAME|Alert_Description|SARID |ORGANIZATION_UNIT|AlertTypeOrSubType     |ReportingSortCode|CustomerName|CustomerType| Channel | DataSource    | Category | Dimension   | Metric         | Series | GraphType | SuccessMessage                         |
      |Test     |Automation Test  |123123|United Kingdom   |AML - Manual  SAR|111111           |Test        |Personal    | AML     | Consent Cases |          | Case Status | Count of Cases |        | Bar       | CFG-20009 - Workflow action completed. |
  
  @LBGAML-26662-1 @TMENDURE-40852 @Sprint-121
  Scenario Outline: EIC - Consent cases Previous previous status showing wrong and some cases showing 'No value' in C&C reports
    Given User logs into Netreveal Application PP Consent L2UKUser
    #When NavigateToMyWorkAndMyCasesAndCreateCase
    #And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Update consent "Consent"
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
	And Verify case status "AML Decision Complete - Closed"
	And Customer Management Not Reviewed
	And Verify case status "Closed" 
	And Logout
    Given User logs into Netreveal Application"TeamLeaderUK"
    When NavigateToCommandAndControlAndReportBuilder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    Then PreviousPrevious Status "Under Investigation"
    And ExportDetailedView

    Examples: 
      |CASE_NAME|Alert_Description|CaseClosing_Reason    |ORGANIZATION_UNIT|AlertTypeOrSubType     |ReportingSortCode|CustomerName|CustomerType| Channel | DataSource    | Category | Dimension   | Metric         | Series | GraphType | SuccessMessage                         |
      |Test     |Automation Test  |Investigation Complete|United Kingdom   |AML - Manual  SAR|111111           |Test        |Personal    | AML     | Consent Cases |          | Case Status | Count of Cases |        | Bar       | CFG-20009 - Workflow action completed. |
  
