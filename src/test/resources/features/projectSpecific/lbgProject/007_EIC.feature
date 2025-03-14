Feature: Validate the navigations of Netreveal application

  @LBGAML-24829 @LBGAML-24124 @Sprint-108 @Regression
  Scenario Outline: 1-MVP - Linked Status Closed_1_l1investigatoruk_Close_CloseRequested to Closed_Reopen
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And UpdateFMBookEntity
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    Then Verify consent "<Consent>" and assigned to "<user>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Delete existing data after link
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    When Validate defence request details "<RequestDefence>"
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify disclosure status "Submitted"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID " "
    And verify Status"Linked"
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case consent
    And Consent assumed
    Then Verify case status "DAML Granted - Reported and Closed"

    Examples: 
      | UserName      | Alert_Description | AlertTypeOrSubType      | AlertOrgUnit   | Consent | CustomerType | DisclosureStatus           | SARID  | RequestDefence | CustomerName | CreatedBetween | AlertId | ReportingSortCode | SuccessMessage                         |
      | l2invconsents | Test              | AML - Financial Markets | United Kingdom | Consent | Personal     | Portal Submission Required | 112233 | DAML           | Test         | 31/07/2016     |         |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-24829 @LBGAML-24124 @Sprint-108 @Regression
  Scenario Outline: MVP linked Status Consents_2_Consent Granted_DAML Awaiting Decision to DAML Granted - Reported and Closed
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And UpdateFMBookEntity
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    Then Verify consent "<Consent>" and assigned to "<user>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    When Validate defence request details "<RequestDefence>"
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify disclosure status "Submitted"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertId>"
    And verify Status"Linked"
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case consent
    And Consent granted
    Then Verify case status "DAML Granted - Reported and Closed"

    Examples: 
      | Consent | UserName      | DisclosureStatus           | SARID  | CustomerType | CustomerName | AlertTypeOrSubType      | AlertTypeOrSubType1         | AlertId | ReportingSortCode | SuccessMessage                         | AlertOrgUnit   | RequestDefence |
      | Consent | l2invconsents | Portal Submission Required | 112233 | Personal     | Test         | AML - Financial Markets | AML - Correspondent Banking |         |            111111 | CFG-20009 - Workflow action completed. | United Kingdom | DAML           |

  @LBGAML-24829 @LBGAML-24124 @Sprint-108 @Regression
  Scenario Outline: MVP linked Status Consents_3_Consent Assumed_DAML in Moratorium to DAML Granted - Reported and Closed
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And UpdateFMBookEntity
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    Then Verify consent "<Consent>" and assigned to "<user>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    When Validate defence request details "<RequestDefence>"
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify disclosure status "Submitted"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Consent refused
    Then Verify case status "DAML in Moratorium"
    And Logout
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertId>"
    And verify Status"Linked"
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case consent
    And Consent assumed
    Then Verify case status "DAML Granted - Reported and Closed"

    Examples: 
      | Consent | UserName      | DisclosureStatus           | SARID  | CustomerType | CustomerName | AlertTypeOrSubType      | AlertTypeOrSubType1         | AlertId | ReportingSortCode | SuccessMessage                         | RequestDefence | AlertOrgUnit  |
      | Consent | l2invconsents | Portal Submission Required | 112233 | Personal     | Test         | AML - Financial Markets | AML - Correspondent Banking |         |            111111 | CFG-20009 - Workflow action completed. | DAML           | United Kingom |

  @LBGAML-24829 @LBGAML-24124 @Sprint-108 @Regression
  Scenario Outline: MVP linked Status Consents_4_Consent Granted_DAML in Moratorium to DAML Granted - Reported and Closed
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And UpdateFMBookEntity
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    Then Verify consent "<Consent>" and assigned to "<user>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Delete existing data after link
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    When Validate defence request details "<RequestDefence>"
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify disclosure status "Submitted"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Consent refused
    Then Verify case status "DAML in Moratorium"
    And Logout
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertId>"
    And verify Status"Linked"
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case consent
    And Consent granted
    Then Verify case status "DAML Granted - Reported and Closed"

    Examples: 
      | Consent | UserName      | SARID  | CustomerType | CustomerName | AlertTypeOrSubType      | RequestDefence | AlertId | ReportingSortCode | SuccessMessage                         | AlertOrgUnit   |
      | Consent | l2invconsents | 112233 | Personal     | Test         | AML - Financial Markets | DAML           |         |            111111 | CFG-20009 - Workflow action completed. | United Kingdom |

  @LBGAML-24829 @LBGAML-24124 @Sprint-108 @Regression
  Scenario Outline: MVP linked Status Consents_4_Consent Granted_DAML in Moratorium to DAML Granted - Reported and Closed
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And UpdateFMBookEntity
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    Then Verify consent "<Consent>" and assigned to "<user>"
    And Link associated party to case "<Name>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    When Validate defence request details "<RequestDefence>"
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify disclosure status "Submitted"
    And Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    And Verify case status "DAML Awaiting Decision"
    And Consent refused
    Then Verify case status "DAML in Moratorium"
    And Logout
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertId>"
    And verify Status"Linked"
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case consent
    And Order received
    Then Verify case status "Order Received - Reported and Closed"

    Examples: 
      | Consent | RequestDefence | UserName      | SARID  | CustomerType | Name | CreatedBetween | AlertTypeOrSubType      | AlertTypeOrSubType1         | AlertId | ReportingSortCode | SuccessMessage                         | AlertOrgUnit   |
      | Consent | DAML           | l2invconsents | 112233 | Personal     | Test | 31/07/2016     | AML - Financial Markets | AML - Correspondent Banking |         |            111111 | CFG-20009 - Workflow action completed. | United Kingdom |

  @LBGAML-24830 @LBGAML-24123 @Sprint-108 @Regression
  Scenario Outline: MVP - Linked Status Closed_1_l1investigatoruk_Close_CloseRequested to Closed_Reopen
    Given User logs into Netreveal Application"l1investigatoruk"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And UpdateFMBookEntity
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    And Request Close case "<Name>","<Groups>"
    And Verify assigned to "<Name1>"
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertId>"
    And verify Status"Linked"
    And Logout
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertId>"
    And verify Status"Linked"
    And Verify Case Audit Log "Close","","","<Name1>","Close Requested","AML Decision Complete - Closed","Investigation Complete"

    Examples: 
      | Name | Groups                      | Name1          | CustomerType | CustomerName    | CustomerID1    | CreatedBetween | AlertTypeOrSubType      | AlertOrgUnit   | AlertId | ReportingSortCode | SuccessMessage                         |
      |      | GG_NetReveal_UK_Team_Leader | Team Leader UK | Personal     | AutomationTest2 | UT_CUS_018_REF | 31/07/2016     | AML - Financial Markets | United Kingdom |         |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-24830 @LBGAML-24123 @Sprint-108 @Regression
  Scenario Outline: MVP - Linked Status Closed_2_l2investigatoruk_Close_UnderInvestigation to Closed_Reopen
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And UpdateFMBookEntity
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    And Close Alert
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertId>"
    And verify Status"Linked"
    And Logout
    Given User logs into Netreveal Application"TeamManagerUK"
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case
    #And ReopenCase "Test","<SuccessMessage>"
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertId>"
    And verify Status"Linked"
    And Verify Case Audit Log "Close","","","","Closed","Under Investigation",""

    Examples: 
      | Alert_Description | Name | Groups                      | Name1          | CustomerType | CustomerName    | CustomerID1    | CreatedBetween | AlertTypeOrSubType      | AlertOrgUnit   | AlertId | ReportingSortCode | SuccessMessage                         |
      | Test              |      | GG_NetReveal_UK_Team_Leader | Team Leader UK | Personal     | AutomationTest2 | UT_CUS_018_REF | 31/07/2016     | AML - Financial Markets | United Kingdom |         |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-24831 @LBGAML-23985 @Sprint-108 @Regression
  Scenario: MVP - Inactive Status Granted_1_Home Page > My Open Alerts
    Given User logs into Netreveal Application PP L2UKUser
    When My open Alert status "Linked DAML Reported - No Exits"
    And My open Alert status "Linked DAML Reported - Exits"
    And My open Alert status "Linked Closed - Exits"
    And My open Alert status "Linked Closed - No Exits"
    And My open Alert status "Linked Reported - No Exits"
    And My open Alert status "Linked Reported - Exits"

  @LBGAML-24831 @LBGAML-23985 @Sprint-108 @Regression
  Scenario: MVP - Inactive Status Granted_2_Home Page > My Open Cases
    Given User logs into Netreveal Application PP L2UKUser
    When My Open Cases status "DAML Granted - Reported and Closed - No Exits"
    And My Open Cases status "DAML Granted - Reported and Closed - Exits"
    And My Open Cases status "Customer Management Decisioning � DAML Granted"
    And My Open Cases status "Closed - No Exits"
    And My Open Cases status "Closed - Exits"
    And My Open Cases status "Reported and Closed - No Exits"
    And My Open Cases status "Reported and Closed - Exits"
    And My Open Cases status "Customer Management Decisioning - Not Reported"
    And My Open Cases status "Customer Management Decisioning - Reported"

  @LBGAML-24831 @LBGAML-23985 @Sprint-108 @Regression
  Scenario Outline: MVP - Inactive Status Granted_1_Home Page > My Open Alerts
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer "<CustomerID>","<CustomerType>"
    Then My open Alert status "Linked DAML Reported - No Exits"
    And My open Alert status "Linked DAML Reported - Exits"
    And My open Alert status "Linked Closed - Exits"
    And My open Alert status "Linked Closed - No Exits"
    And My open Alert status "Linked Reported - No Exits"
    And My open Alert status "Linked Reported - Exits"

    Examples: 
      | CustomerID     | CustomerType |
      | UT_CUS_018_REF | Personal     |

  @LBGAML-24831 @LBGAML-23985 @Sprint-108 @Regression
  Scenario Outline: MVP - Inactive Status Granted_2_Home Page > My Open Cases
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer "<CustomerID>","<CustomerType>"
    Then My Open Cases status "DAML Granted - Reported and Closed - No Exits"
    And My Open Cases status "DAML Granted - Reported and Closed - Exits"
    And My Open Cases status "Customer Management Decisioning � DAML Granted"
    And My Open Cases status "Closed - No Exits"
    And My Open Cases status "Closed - Exits"
    And My Open Cases status "Reported and Closed - No Exits"
    And My Open Cases status "Reported and Closed - Exits"
    And My Open Cases status "Customer Management Decisioning - Not Reported"
    And My Open Cases status "Customer Management Decisioning - Reported"

    Examples: 
      | CustomerID     | CustomerType |
      | UT_CUS_018_REF | Personal     |

  @LBGAML-24831 @LBGAML-23985 @Sprint-108 @Regression
  Scenario: MVP - Inactive Status Granted_1_Home Page > My Open Alerts
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> my active Alerts
    And My open Alert status "Linked DAML Reported - No Exits"
    And My open Alert status "Linked DAML Reported - Exits"
    And My open Alert status "Linked Closed - Exits"
    And My open Alert status "Linked Closed - No Exits"
    And My open Alert status "Linked Reported - No Exits"
    And My open Alert status "Linked Reported - Exits"

  @LBGAML-24831 @LBGAML-23985 @Sprint-108 @Regression
  Scenario: MVP - Inactive Status Granted_2_Home Page > My Open Cases
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> my active cases
    When My Open Cases status "DAML Granted - Reported and Closed - No Exits"
    And My Open Cases status "DAML Granted - Reported and Closed - Exits"
    And My Open Cases status "Customer Management Decisioning � DAML Granted"
    And My Open Cases status "Closed - No Exits"
    And My Open Cases status "Closed - Exits"
    And My Open Cases status "Reported and Closed - No Exits"
    And My Open Cases status "Reported and Closed - Exits"
    And My Open Cases status "Customer Management Decisioning - Not Reported"
    And My Open Cases status "Customer Management Decisioning - Reported"

  @LBGAML-24831 @LBGAML-23985 @Sprint-108 @Regression
  Scenario: MVP - Inactive Status Granted_1_Home Page > My Open Alerts
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And My open Alert status "Linked DAML Reported - No Exits"
    And My open Alert status "Linked DAML Reported - Exits"
    And My open Alert status "Linked Closed - Exits"
    And My open Alert status "Linked Closed - No Exits"
    And My open Alert status "Linked Reported - No Exits"
    And My open Alert status "Linked Reported - Exits"
    Then Verify my open Alert status dropdown values

  @LBGAML-24831 @LBGAML-23985 @Sprint-108 @Regression
  Scenario: MVP - Inactive Status Granted_2_Home Page > My Open Cases
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    When My Open Cases status "DAML Granted - Reported and Closed - No Exits"
    And My Open Cases status "DAML Granted - Reported and Closed - Exits"
    And My Open Cases status "Customer Management Decisioning - DAML Granted"
    And My Open Cases status "Closed - No Exits"
    And My Open Cases status "Closed - Exits"
    And My Open Cases status "Reported and Closed - No Exits"
    And My Open Cases status "Reported and Closed - Exits"
    And My Open Cases status "Customer Management Decisioning - Not Reported"
    And My Open Cases status "Customer Management Decisioning - Reported"
    Then Verify My Open Cases status dropdown values

  #@LBGAML-24125 @LBGAML-24828 @Sprint-108 @Regression
  Scenario Outline: MVP - Manage Customer Action_03_Closed_Customer Management Decisioning - Not Reported to Closed - No Exits
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<AlertDescription>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Manage customers
    Then Verify case status "Customer Management Decisioning - Not Reported"
    And Customer Decision Complete (All Maintained)
    And Verify Case Audit Log "Customer Decision Complete (All Maintained)","","Customer Decision Complete. User Comment: Testing Practice","L2 Investigator UK","Customer Management Decisioning - Not Reported","Closed - No Exits","Customer review complete"
    And Verify Alert audit details "Customer Decision Complete (All Maintained)","Customer Decision of Case Complete. User Comment: Testing Practice","L2 Investigator UK","Linked","Linked Closed - No Exits","Customer review complete"

    Examples: 
      | AlertTypeOrSubType      | AlertDescription | AlertOrgUnit   | CaseClosing_Reason     | ReportingSortCode | SuccessMessage                         |
      | AML - Financial Markets | Test             | United Kingdom | Investigation Complete |            111111 | CFG-20009 - Workflow action completed. |

  #@LBGAML-24125 @LBGAML-24828 @Sprint-108 @Regression
  Scenario Outline: MVP - Manage Customer Action_01_Closed_Customer Management Decisioning - Not Reported to Closed - No Exits
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<AlertDescription>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    When Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Manage customers
    Then Verify case status "Customer Management Decisioning - Not Reported"
    And verify Status"Linked"
    And Customer Decision Complete (At Least 1 Exit)
    Then Verify case status "Customer Management Decisioning - Not Reported Pending Exit"
    And Verify Case Audit Log "Customer Decision Complete (At Least 1 Exit)","","Customer Decision Complete. User Comment: Testing Practice","L2 Investigator UK","Customer Management Decisioning - Not Reported","Closed - Exits","Customer review complete"
    And Verify Alert audit details "Link to New Case","Customer Decision of Case Complete. User Comment: Testing Practice","L2 Investigator UK","To Be Investigated","Linked","To Be Investigated"

    Examples: 
      | AlertDescription | CaseClosing_Reason     | AlertTypeOrSubType      | AlertId | ReportingSortCode | SuccessMessage                         |
      | Test             | Investigation Complete | AML - Financial Markets |         |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-24125 @LBGAML-24828 @Sprint-108 @Regression
  Scenario Outline: MVP - Manage Customer Action_01_Closed_Customer Management Decisioning - Not Reported to Closed - No Exits
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<AlertDescription>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate reporting details "Daml"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID "<AlertId>"
    When Update "<SARID>"
    Then Verify case status "DAML Awaiting Decision"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search by case ID and verify "<AlertId>"
    And Consent assumed
    Then Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
    And Manage customers
    Then Verify case status "Customer Management Decisioning - DAML Granted"
    And verify Status"Linked"

    #And CustomerDecisionComplete(No exits)
    #Then Verify case status "DAML Granted - Reported and Closed - No Exits"
    #And verify Status"Linked DAML Reported - No Exits"
    #Then Verify the Case Audit"Customer Decision Complete (All Maintained)","Customer Decision Complete. User Comment:","Testing Practice","LBG Developer","Customer Management Decisioning - DAML Granted","DAML Granted - Reported and Closed - No Exits","Customer review complete"
    #And Verify Alert audit details "Customer Decision Complete (No Exit)","Customer Decision of Case Complete. User Comment: Testing Practice","LBG Developer","Linked","Linked DAML Reported - No Exits","Customer review complete"
    Examples: 
      | Consent | AlertOrgUnit   | AlertDescription | SARID  | CustomerType | CustomerName    | AlertTypeOrSubType      | AlertId | ReportingSortCode | SuccessMessage                         |
      | Consent | United Kingdom | Testing Practice | 123213 | Personal     | AutomationTest2 | AML - Financial Markets |         |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-24125 @LBGAML-24828 @Sprint-108 @Regression
  Scenario Outline: MVP - Manage Customer Action_01_Closed_Customer Management Decisioning - Not Reported to Closed - No Exits
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<AlertDescription>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate reporting details "DAML"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    Then Verify case status "DAML Awaiting"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search by case ID and verify ""
    And Consent assumed
    Then Verify case status "DAML Granted - Reported and Closed"
    And Manage customers
    Then Verify case status "Customer Management Decisioning - DAML Granted"
    And verify Status"Linked"
    And Customer Decision Complete (At Least 1 Exit)
    Then Verify case status "Customer Management Decisioning - DAML Granted Pending Exit"
    And verify Status"Linked"
    Then Verify Case Audit Log "Customer Decision Complete (At Least 1 Exit)","Customer Decision Complete. User Comment:","Testing Practice","LBG Developer","Customer Management Decisioning - DAML Granted","Customer Management Decisioning - DAML Granted Pending Exit","Customer review complete � Exit"
    And Verify Alert audit details "Link to New Case","Change alert status to Linked","l2invconsents l2invconsents","To Be Investigated","Linked","To Be Investigated"

    Examples: 
      | Consent | CustomerType | AlertDescription | AlertOrgUnit   | CustomerName    | AlertTypeOrSubType      | SARID  | AlertId | ReportingSortCode | SuccessMessage                         |
      | Consent | Personal     | Testing Practice | United Kingdom | AutomationTest2 | AML - Financial Markets | 123123 |         |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-24833 @LBGAML-23311 @LBGAML-23686 @Sprint-108 @Sprint-111 @Regression
  Scenario Outline: As a MoSAIC user I want a new active status so that I can proceed from an AML decision to a Customer Relationship Decision - Disclosed_1_Reported and Closed
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    Then Verify consent "" and assigned to "<user1>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details ""
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify disclosure status "Submitted"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    Then Verify disclosure status "Reported and Closed"
    And Logout
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search by case ID and verify ""
    And Open case
    And Manage customers
    And Verify"<SuccessMessage>"is displayed
    And Verify Case Audit Log  Details"Manage Customer(s)","SAR ID updated. User Comment","","L2 Investigator UK","Reported and Closed","Customer Management Decisioning","Other"
    And Verify Alert audit details "Link to New Case","","L2 Investigator UK","To Be Investigated","Linked","To Be Investigated"

    Examples: 
      | SARID  | CustomerType | CustomerName    | AlertTypeOrSubType      | AlertId | ReportingSortCode | SuccessMessage                         | AlertOrgUnit   |
      | 112233 | Personal     | AutomationTest2 | AML - Financial Markets |         |            111111 | CFG-20009 - Workflow action completed. | United Kingdom |

  #Below tc modified so no need below scenario
  @LBGAML-24833 @LBGAML-23686 @Sprint-108 @Sprint-111
  Scenario Outline: As a MoSAIC user I want a new active status so that I can proceed from an AML decision to a Customer Relationship Decision - Disclosed_5_LegacyCase_DAML Granted - Reported and
    Given User logs into Netreveal Application"<username>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by status "<CreatedBetween>","<Active>","Linked DAML Reported"
    #And SearchAlertByAlertID "A2303001380"
    And Open case consent
    And Manage customers
    Then Verify"<Message>"is displayed

    Examples: 
      | Message                                                                        | username         | DisclosureStatus      | Active   |
      | This is a legacy Case and is not eligible for the Customer Management workflow | l2invconsents    | 01/03/2023-18/05/2023 | Inactive |
      | This is a legacy Case and is not eligible for the Customer Management workflow | l2investigatoruk | 01/03/2023-18/05/2023 | Inactive |

  @LBGAML-24836 @LBGAML-23683 @Sprint-108 @Regression
  Scenario Outline: Workflow - MVP HRCM Creation_1_Alert_To Be Investigated_Manage Customers
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And UpdateFMBookEntity
    And ToBeInvestigated
    And Link associated party to Alert "<CustomerName>","","<SuccessMessage>"
    Then CreateCase-ManageCustomers
    And Verify"<message>"is displayed
    When Update consent "Not a Consent"
    And CreateCase-ManageCustomers
    And Verify Case Audit Log "Create Case - Manage Customer","Case progressed to Customer Management.","","l2invconsents l2invconsents","<FromStatus>","<ToStatus>","<Reason>"
    And Verify Alert audit details "Create Case - Manage Customer","Change alert status to Linked","l2invconsents l2invconsents","To Be Investigated","Linked","Alert to progress directly to Customer Management"

    Examples: 
      | Consent | Reason                                            | ToStatus                                       | FromStatus                                     | message                                                                                          | CustomerName | AlertTypeOrSubType      | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         |
      | Consent | Alert to progress directly to Customer Management | Customer Management Decisioning - Not Reported | Customer Management Decisioning - Not Reported | The Alert is marked as Consent or Consent - Pre-Event and cannot progress to Customer Management | Test         | AML - Financial Markets | Testing Practice  | United Kingdom |            111111 | CFG-20009 - Workflow action completed. |

  #--------------------->Author Prasanth BAE
  @LBGAML-24834 @LBGAML-23685 @TMENDURE-33823 @Regression @Sprint-109
  Scenario Outline: Workflow - Manage Customer Actions for " S_EIC_CA_001 "status code
    Given User logs into Netreveal Application lbgdev User
    When Navigate to workflow configurator -> workflows
    And Filter Elements by "<ElementCode>"
    And Navigate to Edit Status Code
    Then Verify "<Appliction>","<Application1>","<Code>","<Name>","<ResourceKey>" values

    Examples: 
      | ElementCode  | Appliction                                       | Application1                                     | Code         | Name                                           | ResourceKey                                                   |
      | S_EIC_CA_001 | EIM Enhanced Investigation Capability 01 MVP LBG | EIM Enhanced Investigation Capability 01 MVP LBG | S_EIC_CA_001 | Customer Management Decisioning - Not Reported | status.CustomerManagementDecisioning_NotReported.resource-key |

  #--------------------->Author Prasanth BAE
  @LBGAML-24834 @LBGAML-23685 @TMENDURE-33823 @Sprint-109 @Regression
  Scenario Outline: Workflow - Manage Customer Actions for " S_EIC_CA_002 "status code
    Given User logs into Netreveal Application lbgdev User
    When Navigate to workflow configurator -> workflows
    And Filter Elements by "<ElementCode>"
    And Navigate to Edit Status Code
    Then Verify "<Appliction>","<Application1>","<Code>","<Name>","<ResourceKey>" values

    Examples: 
      | ElementCode  | Appliction                                       | Application1                                     | Code         | Name                                       | ResourceKey                                                |
      | S_EIC_CA_002 | EIM Enhanced Investigation Capability 01 MVP LBG | EIM Enhanced Investigation Capability 01 MVP LBG | S_EIC_CA_002 | Customer Management Decisioning - Reported | status.CustomerManagementDecisioning_Reported.resource-key |

  #--------------------->Author Prasanth BAE
  @LBGAML-24837 @LBGAML-23682 @Sprint-109 @Regression
  Scenario: Workflow - MVP Inactive Statuses_1
    Given User logs into Netreveal Application lbgdev User
    When Navigate to workflow configurator -> workflows
    Then Verify "S_EIC_AL_003","Linked Closed - No Exits" available
    And Verify "S_EIC_AL_004","Linked Closed - Exits" available
    And Verify "S_EIC_AL_005","Linked Reported - No Exits" available
    And Verify "S_EIC_AL_006","Linked Reported - Exits" available
    And Verify "S_EIC_CA_003","Closed - No Exits" available
    And Verify "S_EIC_CA_004","Closed - Exits" available
    And Verify "S_EIC_CA_005","Reported and Closed - No Exits" available
    And Verify "S_EIC_CA_006","Reported and Closed - Exits" available

  #--------------------->Author Prasanth BAE
  #pre-requisite
  #Create two Alerts in status 'To Be Investigated' and link them to a new Case.
  #Execute key action 'Close' to move case status to 'Closed'.
  @LBGAML-24832 @LBGAML-23687 @TMENDURE-33821 @Sprint-109
  Scenario Outline: As a MoSAIC user I want a new active status so that I can proceed from an AML decision to a Customer Relationship Decision
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search by case ID and verify "<CaseId>"
    And Open case read only
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Manage customers
    And Verify Case Audit Log "Manage Customer(s)","Case progressed to Customer Management."," User Comment: Automation Test","L2 Investigator UK","Closed","Customer Management Decisioning - Not Reported","Case to progress to Customer Management"
    And Navigate to Current Alerts tab
    Then Verify Alert status "<Status>"

    Examples: 
      | CaseId     | CaseClosing_Reason | SuccessMessage                         | Status |
      | C230305764 |                    | CFG-20009 - Workflow action completed. | Linked |

  #--------------------->Author Prasanth BAE
  #Below scenario not applicable for as per new workflow
  @LBGAML-24827 @LBGAML-24135 @TMENDURE-34789 @Sprint-109 @recheck
  Scenario Outline: DAML status No Exits-1
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    And Validate reporting source "111111"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate reporting details ""
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    When Logout
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case
    When Update "<SARID>"
    And Consent assumed
    And Manage customers
    And Customer Decision Complete (All Maintained)
    And QA review
    Then Verify case status "Case QA"
    And Verify Case Audit Log "QA Review","Select for QA Review","","QA UK","DAML Granted - Reported and Closed - No Exits","Case QA","Selected for QA Review"
    When Reopen case "<CaseReopenReason>","<SuccessMessage>"
    Then Verify case status "DAML Granted - Reported and Closed - No Exits"
    And Verify Case Audit Log "QA Completed","Close Case "," Comments Entered: Automation Test","QA UK","Case QA","DAML Granted - Reported and Closed - No Exits","QA agree with decision"
    Then Verify error msg for QA Review

    Examples: 
      | SARID  | CustomerType | CustomerName | Consent | CaseType         | ReportingSortCode | SuccessMessage                         | RequestDefence |
      | 112233 | Personal     | Test         | Consent | AML - Manual SAR |            111111 | CFG-20009 - Workflow action completed. | DAML           |

  #--------------------->Author Prasanth BAE
  #Below scenario not applicable for as per new workflow
  @LBGAML-24135 @TMENDURE-34789 @Sprint-109
  Scenario Outline: DAML status No Exits-2
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    And Validate defence request details "DAML"
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify disclosure status "Submitted"
    When Update "<SARID>"
    Then Verify case status "DAML Requested"
    When Consent assumed
    Then Verify case status "DAML Granted - Reported And Closed"
    When Manage customers
    Then Verify case status "Customer Management Decisioning - DAML Granted"
    When Customer Decision Complete (All Maintained)
    Then Verify case status "DAML Granted - Reported and Closed - No Exits"
    When Logout
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case read only
    And QA review
    Then Verify case status "Case QA"
    When Reopen case "","<SuccessMessage>"
    Then Verify Case Audit Log "Re-Open","Additional Information Received From Business","","QA UK","Case QA","Under Investigation","Additional Information Received"

    Examples: 
      | SARID  | CustomerType | CustomerName | Consent | CaseType   | ReportingSortCode | SuccessMessage                         | RequestDefence |
      | 112233 | Personal     | Test         | Consent | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | DAML           |

  #--------------------->Author Prasanth BAE
  #Below scenario not applicable for as per new workflow
  @LBGAML-24135-1 @TMENDURE-34789 @Sprint-109 @Regression
  Scenario Outline: DAML status Exits-1
    User logs into Netreveal Application PP Consent L2UKUser

    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    And Validate defence request details "DAML"
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify disclosure status "Submitted"
    When Update "<SARID>"
    Then Verify case status "DAML Requested"
    When Consent assumed
    Then Verify case status "DAML Requested"
    #When Manage customers
    #Then Verify case status "Customer Management Decisioning - DAML Granted"
    #When Customer Decision Complete (At Least 1 Exit)
    #Then Verify case status "DAML Granted - Reported and Closed - Exits"
    When Logout
    Given User logs into Netreveal Application"qauk"
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case read only
    And QA review

    #Then Verify case status "Case QA"
    #And Verify Case Audit Log "QA Review","Select for QA Review","","QA UK","DAML Granted - Reported and Closed - Exits","Case QA","Selected for QA Review"
    #When QACompleted
    #Then Verify case status "DAML Granted - Reported and Closed - Exits"
    #And Verify Case Audit Log "QA Completed","Close Case "," Comments Entered: Automation Test","QA UK","Case QA","DAML Granted - Reported and Closed - Exits","QA agree with decision"
    #Then Verify error msg for QA Review
    Examples: 
      | SARID  | CustomerType | CustomerName | Consent | CaseType   | ReportingSortCode | SuccessMessage                         | RequestDefence |
      | 112233 | Personal     | Test         | Consent | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | DAML           |

  #--------------------->Author Prasanth BAE
  #Below scenario not applicable for as per new workflow
  @LBGAML-24135 @TMENDURE-34789 @Sprint-109
  Scenario Outline: DAML status Exits-2
    User logs into Netreveal Application PP Consent L2UKUser

    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    And Validate defence request details "<RequestDefence>"
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify disclosure status "Submitted"
    When Update "<SARID>"
    Then Verify case status "DAML Awaiting Decision"
    When Consent assumed
    Then Verify case status "DAML Granted - Reported And Closed"
    When Manage customers
    Then Verify case status "Customer Management Decisioning - DAML Granted"
    When Customer Decision Complete (At Least 1 Exit)
    Then Verify case status "DAML Granted - Reported and Closed - Exits"
    When Logout
    Given User logs into Netreveal Application"qauk"
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case read only
    And QA review
    Then Verify case status "Case QA"
    When Reopen case "","<SuccessMessage>"
    Then Verify Case Audit Log "Re-Open","Additional Information Received From Business","","QA UK","Case QA","Under Investigation","Additional Information Received"

    Examples: 
      | SARID  | CustomerType | CustomerName | Consent | CaseType   | ReportingSortCode | SuccessMessage                         | RequestDefence |
      | 112233 | Personal     | Test         | Consent | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | DAML           |

  #---------------Author Muthu BAE
  @LBGAML-24798 @LBGAML-16209 @Sprint-109 @Regression
  Scenario Outline: Column to indicate whether the alert is an Consents or Non Consents (Customer details screen)
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","111111","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent1>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID ""
    And Assign to me "<SuccessMessage>"
    Then Verify consent "<Consent1>" and assigned to "<user>"
    When Update consent "<Consent>"
    Then Verify consent "<Consent>" and assigned to "<user1>"
    And Logout

    Examples: 
      | AlertTypeOrSubType | AlertOrgUnit    | Alert_Description | Consent1            | user                        | Consent             | CustomerType | user1                       |
      | AML - Manual SAR   | Uniteed Kingdom | Test              | Consent             | l2invconsents l2invconsents | Consent - Pre Event | Non-Personal | l2invconsents l2invconsents |
      | AML - Manual SAR   | Uniteed Kingdom | Test              | Consent             | l2invconsents l2invconsents | Not a Consent       | Non-Personal | l2invconsents l2invconsents |
      | AML - Manual SAR   | Uniteed Kingdom | Test              | Consent - Pre Event | l2invconsents l2invconsents | Not a Consent       | Non-Personal | l2invconsents l2invconsents |
      | AML - Manual SAR   | Uniteed Kingdom | Test              | Consent - Pre Event | l2invconsents l2invconsents | Consent             | Non-Personal | l2invconsents l2invconsents |
      | AML - Manual SAR   | Uniteed Kingdom | Test              |                     | l2invconsents l2invconsents | Consent             | Non-Personal |                             |
      | AML - Manual SAR   | Uniteed Kingdom | Test              |                     | l2invconsents l2invconsents | Consent - Pre Event | Non-Personal |                             |

  #----------------------->Author Muthu BAE
  @LBGAML-24412 @LBGAML-21003 @Sprint-109
  Scenario Outline: Counterparty name is not displayed in alert description when Counterparty is updated as Main subject_1_Customer
    Given User logs into Netreveal Application CBL2User
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And Link counterparty to case "<CounterPartyName>"
    And Main action button "Link to Current Alert"
    And Make counterparty as main
    And Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID "<AlertId>"
    When Click assign to me and verify "<SuccessMessage>"
    And Navigate to group work -> all Alerts -> search all Alerts
    And Verify main counterparty is displayed "<CounterPartyName>"

    Examples: 
      | AssociatedPartyFirstName | AssociatedPartyLastName | CounterPartyName | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | SuccessMessage                         |
      |                          |                         | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |

  #-----------------------> Sprint-110 <--------------------------
  #@LBGAML-23320 @TMENDURE-21670 @Sprint-110 @Regression @Analys
  Scenario Outline: Workflow - Permissions Queue Subscribers - Team Leader UK -user
    Given User logs into Netreveal Application PP AdminUserName
    When Navigate to administration -> queuing and routing -> manage subscribers
    And Search for users "<UserName>","<InGroup>" in Manage Subscribers
    Then Verify matching user "<UserName>" is displayed
    And Subscribe "<QueueName>"
    And Unsubscribe "<QueueName>"

    Examples: 
      | UserName        | InGroup | QueueName        |
      | Team Leader UK  |         | LBG Shared Queue |
      | Team Leader IS  |         | LBG Shared Queue |
      | Team Leader FIU |         | LBG Shared Queue |

  #---------------------------------- Sprint-111 ------------------------------------------------#
  #----------------------->Author Muthu BAE
  @LBGAML-25615 @LBGAML-24277 @TMENDURE-34886 @Sprint-110 @Regression
  Scenario Outline: Alert, case & disclosure details within one report_01_C&C_Category>AML Alerts�
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to command and control -> report builder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    #Then On summary tab verify "AML - Correspondent Banking","AML - Suspicious Activity",""link is fully displayed
    And On Detailed View tab verify All Sections are displayed
    And Logout

    Examples: 
      | Channel | DataSource | Category                                                    | Dimension    | Metric          | Series | GraphType  | Consent | CustomerType | CreatedBetween | CustomerID     | SuccessMessage                         | Bank_Sort_Code | CounterPartyName | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | SuccessMessage                         |
      | AML     | Alerts     | AML Alerts                                                  | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | AML Alerts - Auto Source                                    | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             | SM         |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | AML Alerts - Manual Source                                  | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | AML Closed Alerts                                           | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | AML Closed Alerts - Auto Source                             | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | AML Closed Alerts - Manual Source                           | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | AML Closed Alerts - last 6 months - Auto Source             | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | AML Closed Alerts - last 6 months - Manual Source           | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | AML Closed Alerts - last 6 months                           | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | Active AML Alerts                                           | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | Active AML Alerts - Auto Source                             | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | Active AML Alerts - Manual Source                           | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | Active Manual SAR Alerts                                    | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | Auto Proving Alerts                                         | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | Manual AML Alerts - Closed Within 28 Days                   | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | Manual AML Alerts - Investigation Not Started Within 2 Days | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | Manual AML Alerts - Investigation Started Within 2 Days     | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | Manual AML Alerts - Not Closed Within 28 Day                | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |
      | AML     | Alerts     | Manual AML alert                                            | Alert Status | Count of Alerts | Bar    | Chart: Bar |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |

  @LBGAML-24284 @TMENDURE-34885 @Sprint-108 @Regression
  Scenario Outline: Differentiation of cases within workflow and Update to No Exits Action naming Convention-Case created from an Alert into the AML Decision workflow -1
    Given User logs into Netreveal Application lbgbasichybrid User
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<status>","<Active>"
    And Open case
    Then Verify cancel in Customer Decision Complete (All Maintained)
    And Verify reason "<reason>"
    When Customer Decision Complete (All Maintained)

    Examples: 
      | reason                   | status                                         | SARID  | CustomerType | CustomerName    | CustomerID1    | CreatedBetween | AlertTypeOrSubType      | AlertTypeOrSubType1         | AlertId | ReportingSortCode | SuccessMessage                         |
      | Customer review complete | Customer Management Decisioning - Not Reported | 112233 | Personal     | AutomationTest2 | UT_CUS_018_REF | 31/07/2016     | AML - Financial Markets | AML - Correspondent Banking |         |            111111 | CFG-20009 - Workflow action completed. |
      | Customer review complete | Customer Management Decisioning - Reported     | 112233 | Personal     | AutomationTest2 | UT_CUS_018_REF | 31/07/2016     | AML - Financial Markets | AML - Correspondent Banking |         |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-24284 @TMENDURE-34885 @Sprint-108 @Regression
  Scenario Outline: Differentiation of cases within workflow and Update to No Exits Action naming Convention-Case created from an Alert into the AML Decision workflow -1
    Given User logs into Netreveal Application lbgbasichybrid User
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<status>","<Active>"
    And Open case consent
    Then Verify cancel in Customer Decision Complete (All Maintained)
    And Verify reason "<reason>"
    When Customer Decision Complete (All Maintained)
    And Logout

    Examples: 
      | Customer review complete | Customer Management Decisioning - DAML Granted | 112233 | Personal | AutomationTest2 | UT_CUS_018_REF | 31/07/2016 | AML - Financial Markets | AML - Correspondent Banking |  | 111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-24284 @TMENDURE-34885 @Sprint-108 @Regression
  Scenario Outline: Differentiation of cases within workflow and Update to No Exits Action naming Convention - Command and Control Reports-5
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to command and control -> report builder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","Cases","<Category>","Case Status","Count of Cases","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    When Navigate to command and control -> report builder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","Cases HRCM","<Category>","Case Status","Count of Cases","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    When Navigate to command and control -> report builder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","Cases MI Reports","<Category>","Case Status","Count of Cases","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    When Navigate to command and control -> report builder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","Disclosure Cases","<Category>","Case Status","Count of Cases","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed

    Examples: 
      | Channel | DataSource | Category   | Dimension    | Metric          | Series | GraphType | Consent | CustomerType | CreatedBetween | CustomerID     | SuccessMessage                         | Bank_Sort_Code | CounterPartyName | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | SuccessMessage                         |
      | AML     | Alerts     | AML Alerts | Alert Status | Count of Alerts | Bar    |           |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |

  ##--------------------------- Sprint-111 ---------------------------
  #####Author Prasanth
  @LBGAML-24364-1 @TMENDURE-35273 @Sprint-111 @Regression
  Scenario Outline: MVP - Linked Status Reported and closed - JED -2-Auto Update URN action
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    Then Verify consent "<Consent>" and assigned to "<user>"
    And Link associated party to case "Test",""
    And Delete existing data after link
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    When Validate defence request details ""
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify disclosure status "Submitted"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    Then Verify case status "AML Decision Complete - Reported and Closed"
    And Customer Management Not Reviewed
    And verify Status"Linked-Reported"
    And Verify Alert audit details "<Action>","Customer Management not reviewed. User Comment: Automation Test","LBG Developer","Linked","Linked-Reported","Customer review not completed"
    And Logout

    #Given User logs into Netreveal Application"QAUK"
    #When Navigate to group work -> all cases
    #And SeachCaseByStatusAndVerify "","Linked"
    #And ReOpen Alert
    #And Verify Alert audit details "<Action>","Customer Management not reviewed. User Comment: Automation Test","","Linked","Linked Reported","Customer review not completed � referred to other Business Unit"
    Examples: 
      | AlertOrgUnit   | Alert_Description | Action                           | Consent | DisclosureStatus           | SARID  | CustomerType | CustomerName    | CustomerID1    | CreatedBetween | AlertTypeOrSubType      | AlertTypeOrSubType1         | AlertId | ReportingSortCode | SuccessMessage                         |
      | United Kingdom | Test              | Customer Management not Reviewed |         | Portal Submission Required | 112233 | Personal     | AutomationTest2 | UT_CUS_018_REF | 31/07/2016     | AML - Financial Markets | AML - Correspondent Banking |         |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-24688 @LBGAML-35456 @Sprint-111 @Regression @retest
  Scenario Outline: Unassign Cases after AML Decisioning_2_Closed
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<AlertName>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Manage customers
    And Logout
    Given User logs into Netreveal Application lbgbasichybrid User
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID "<AlertId>"
    And Open case
    And Customer Decision Complete (All Maintained)

    Examples: 
      | AlertName | AlertOrgUnit   | AlertTypeOrSubType      | CaseClosing_Reason     | AlertId | ReportingSortCode | SuccessMessage                         |
      | Test      | United Kingdom | AML - Financial Markets | Investigation Complete |         |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-24688 @LBGAML-35456 @Sprint-111 @Regression
  Scenario Outline: Unassign Cases after AML Decisioning_1_Reported and Closed
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Name>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate reporting details "<DAML>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "123123"
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Consent assumed
    #And Manage customers
    And Logout

    Examples: 
      | Name | DAML | UserName         | Consent | AlertOrgUnit   | CustomerType | CustomerName    | AlertTypeOrSubType      | AlertTypeOrSubType1         | AlertId | ReportingSortCode | SuccessMessage                         |
      | Test | DAML | l2invconsents    | Consent | United Kingdom | Personal     | AutomationTest2 | AML - Financial Markets | AML - Correspondent Banking |         |            111111 | CFG-20009 - Workflow action completed. |
      | Test |      | l2investigatoruk |         | United Kingdom | Personal     | AutomationTest2 | AML - Financial Markets | AML - Correspondent Banking |         |            111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Muthu BAE
  @LBGAML-24685 @TMENDURE-35453 @Sprint-111 @Regression
  Scenario Outline: Pending Sign off State - Customer Management Decisioning -Not Reported-2"Pending Sign Off"
    Given User logs into Netreveal Application lbgbasichybrid User
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<status>"
    And Open case
    Then Verify "<Reason>" reason is present
    And Verify Pending Sign Off cancel button
    When Pending Sign Off
    Then Verify case status "Pending Sign Off"
    And Verify Case Audit Log  Details"Pending Sign Off","","","LBG Developer","<status>","Pending Sign Off","<Reason>"
    Then Verify "Sign Off Completed" reason is present
    And Verify Sign Off Completed cancel button
    When Sign Off Completed
    Then Verify case status "<status>"
    And Verify Case Audit Log  Details"Sign Off Completed","","","LBG Developer","Pending Sign Off","<status>","Sign Off Completed"
    And Logout

    Examples: 
      | status                                         | Reason                                           | AlertId | CreatedBetween | SuccessMessage                         |
      | Customer Management Decisioning - Reported     | Pending Sign Off - moving Case to Pending Status |         | 01/03/2023     | CFG-20009 - Workflow action completed. |
      | Customer Management Decisioning - Not Reported | Pending Sign Off - moving Case to Pending Status |         | 01/03/2023     | CFG-20009 - Workflow action completed. |

  #----------------------->Author Muthu BAE
  @LBGAML-24685-1 @TMENDURE-35453 @Sprint-111 @Regression
  Scenario Outline: Pending Sign off State - Customer Management Decisioning -Not Reported-2 "Pending Sign Off"
    Given User logs into Netreveal Application lbgbasichybrid User
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<status>"
    And Open case consent
    Then Verify "<Reason>" reason is present
    And Verify Pending Sign Off cancel button
    When Pending Sign Off
    Then Verify case status "<keyAction>"
    And Verify Case Audit Log  Details"<keyAction>","","","LBG Developer","<status>","<keyAction>","<Reason>"
    Then Verify "Sign Off Completed" reason is present
    And Verify Sign Off Completed cancel button
    When Sign Off Completed
    Then Verify case status "<status>"
    And Verify Case Audit Log "<keyAction1>","","","LBG Developer","<keyAction>","<status>","<keyAction1>"

    Examples: 
      | keyAction        | keyAction1         | status                                         | CreatedBetween | Reason                                           |
      | Pending Sign Off | Sign Off Completed | Customer Management Decisioning - DAML Granted | 01/01/2023     | Pending Sign Off - moving Case to Pending Status |

  @LBGAML-24687 @TMENDURE-35455 @Sprint-111 @Regression
  Scenario Outline: No Customer Management at Time actions- -AML decisioning Complete-closed-DAML Granted Reported and closed-4
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "DAML"
    When Validate defence request details "DAML"
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    And Consent assumed
    Then Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
    And Verify Customer Management Not Reviewed button
    And Verify Customer Management Not Reviewed dropdown values and cancel
    When Customer Management Not Reviewed
    Then Verify case status "DAML Granted - Reported And Closed"
    And Verify Case Audit Log  Details"<Action>","<Action>.User Comment:","Testing Practice","LBG Developer","AML Decision Complete - DAML Granted - Reported and Closed","DAML Granted - Reported and Closed","Customer review not completed"
    And Verify Alert audit details "<Action>","<Action>.User Comment:","LBG Developer","Linked","Linked DAML Reported","Customer review not completed"
    And Logout

    Examples: 
      | Action                           | Consent | Alert_Description | AlertOrgUnit   | DisclosureStatus           | SARID  | CustomerType | CustomerName    | AlertTypeOrSubType      | AlertTypeOrSubType1         | AlertId | ReportingSortCode | SuccessMessage                         |
      | Customer Management not Reviewed | Consent | Testing Practice  | United Kingdom | Portal Submission Required | 112233 | Personal     | AutomationTest2 | AML - Financial Markets | AML - Correspondent Banking |         |            111111 | CFG-20009 - Workflow action completed. |

  ###-----------------------------------------------------------------------##
  ###------------------------ Sprint - 112 ---------------------------------##
  ###-----------------------------------------------------------------------##
  @LBGAML-24684 @TMENDURE-35452 @Sprint-112 @Regression
  Scenario Outline: MVP - Linked Status Closed_1_l1investigatoruk_Close_CloseRequested to Closed_Reopen
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Manage customers
    Then Verify case status "Customer Management Decisioning - Not Reported"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case
    And Customer Decision Complete (At Least 1 Exit)
    Then Verify case status "Customer Management Decisioning - Not Reported Pending Exit"
    And Verify Case Audit Log "Customer Decision Complete (At Least 1 Exit)",""," ","LBG Developer","Customer Management Decisioning - Not Reported","Customer Management Decisioning - Not Reported Pending Exit","Customer review complete � Exit"
    And Verify Exit Confirmed dropdown values and cancel
    And Exit Confirmed
    Then Verify case status "Closed - Exits"
    And Verify Case Audit Log "Exit Confirmed","","","","Customer Management Decisioning - Not Reported Pending Exit","Closed - Exits","Other"

    Examples: 
      | CaseClosing_Reason     | Alert_Description | AlertOrgUnit   | AlertTypeOrSubType      | AlertId | ReportingSortCode | SuccessMessage                         |
      | Investigation Complete | Testing Practice  | United Kingdom | AML - Financial Markets |         |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-24684 @TMENDURE-35452 @Sprint-112 @Regression
  Scenario Outline: Pending Exit State_02_Closed_Customer Management Decisioning - Reported_Customer Decision Complete (Atleast 1 Exit)_Customer Management Decisioning � Reported Pending Exit
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    Then Verify consent "" and assigned to "<user>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate reporting details ""
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    Then Verify case status "AML Decision Complete - Reported and Closed"
    #And Logout
    #Given User logs into Netreveal Application PP L2UKUser
    #When Navigate to group work -> all cases
    #And Search case by case ID and verify ""
    #And Open case
    And Manage customers
    Then Verify case status "Customer Management Decisioning - Reported"
    And Customer Decision Complete (At Least 1 Exit)
    Then Verify case status "Customer Management Decisioning - Reported Pending Exit"
    And Verify Case Audit Log "Customer Decision Complete (At Least 1 Exit)",""," ","","Customer Management Decisioning - Reported","Customer Management Decisioning - Reported Pending Exit",""
    Then Verify Exit Confirmed dropdown values and cancel
    When Exit Confirmed
    And Verify Case Audit Log "Exit Confirmed",""," ","","Customer Management Decisioning - Reported Pending Exit","Reported and Closed - Exits",""
    And Verify Alert audit details "Exit Confirmed","","","Linked","Linked Reported - Exits",""

    Examples: 
      | Alert_Description | SARID  | CustomerType | CustomerName    | Consent | AlertTypeOrSubType | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | RequestDefence |
      | Testing Practice  | 112233 | Personal     | AutomationTest2 | Consent | AML - Manual SAR   | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | DAML           |

  @LBGAML-24684 @TMENDURE-35452 @Sprint-112 @Regression @test
  Scenario Outline: Pending Exit State_03_Closed_Customer Management Decisioning � DAML Granted_Customer Decision Complete (Atleast 1 Exit)_Customer Management Decisioning � DAML Granted Pending Exit
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","Consent"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    Then Verify consent "<Consent>" and assigned to "<user>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    And Consent assumed
    Then Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
    #And Logout
    #Given User logs into Netreveal Application PP Consent L2UKUser
    #When Navigate to group work -> all cases
    #And Search case by case ID and verify ""
    #And Open case consent
    And Manage customers
    Then Verify case status "Customer Management Decisioning - DAML Granted"
    And Customer Decision Complete (At Least 1 Exit)
    Then Verify case status "Customer Management Decisioning - DAML Granted Pending Exit"
    And Verify Case Audit Log "Customer Decision Complete (At Least 1 Exit)",""," ","","Customer Management Decisioning - DAML Granted","Customer Management Decisioning - DAML Granted Pending Exit","Customer review complete � Exit"
    Then Verify Exit Confirmed dropdown values and cancel
    When Exit Confirmed
    And Verify Case Audit Log "Exit Confirmed",""," ","","Customer Management Decisioning - DAML Granted Pending Exit","DAML Granted - Reported and Closed - Exits",""
    And Verify Alert audit details "Exit Confirmed","","","Linked","Linked DAML Reported - Exits",""

    Examples: 
      | CustomerName | SARID  | CustomerType | Alert_Description | AlertOrgUnit   | Consent | AlertTypeOrSubType | ReportingSortCode | SuccessMessage                         | RequestDefence |
      | Test         | 112233 | Personal     | Testing Practice  | United Kingdom | Consent | AML - Manual SAR   |            111111 | CFG-20009 - Workflow action completed. | DAML           |

  @LBGAML-24684 @TMENDURE-35452 @Sprint-112 @Regression
  Scenario Outline: MVP - Linked Status Closed_1_l1investigatoruk_Close_CloseRequested to Closed_Reopen
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Manage customers
    Then Verify case status "Customer Management Decisioning - Not Reported"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case
    And Customer Decision Complete (At Least 1 Exit)
    Then Verify case status "Customer Management Decisioning - Not Reported Pending Exit"
    And Verify Exit Not Confirmed dropdown values and cancel
    And Exit Not Confirmed
    And Verify Case Audit Log "Exit Not Confirmed",""," ","","Customer Management Decisioning - Not Reported Pending Exit","Customer Management Decisioning - Not Reported","Exit Not Confirmed - Returning to the Customer Management Decisioning status"

    Examples: 
      | Alert_Description | AlertTypeOrSubType      | AlertOrgUnit   | CaseClosing_Reason     | ReportingSortCode | SuccessMessage                         |
      | Testing Practice  | AML - Financial Markets | United Kingdom | Investigation Complete |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-24684 @TMENDURE-35452 @Sprint-112 @Regression
  Scenario Outline: Pending Exit State_05_Closed_Customer Management Decisioning - Reported_Customer Decision Complete (Atleast 1 Exit)_Customer Management Decisioning � Reported Pending Exit_Exit Not Confirmed
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    Then Verify consent "" and assigned to "<user>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate reporting details ""
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    Then Verify case status "AML Decision Complete - Reported and Closed"
    And Logout
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case
    And Manage customers
    Then Verify case status "Customer Management Decisioning - Reported"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    And Open case
    And Customer Decision Complete (At Least 1 Exit)
    Then Verify case status "Customer Management Decisioning - Reported Pending Exit"
    Then Verify Exit Not Confirmed dropdown values and cancel
    When Exit Not Confirmed
    And Verify Case Audit Log "Exit Not Confirmed",""," ","","Customer Management Decisioning - Reported Pending Exit","Customer Management Decisioning - Reported","Exit Not Confirmed - Returning to the Customer Management Decisioning status"

    Examples: 
      | Alert_Description | AlertTypeOrSubType      | AlertOrgUnit   | SARID  | CustomerType | CustomerName | Consent | ReportingSortCode | SuccessMessage                         | RequestDefence |
      | Testing Practice  | AML - Financial Markets | United Kingdom | 112233 | Personal     | Test         |         |            111111 | CFG-20009 - Workflow action completed. | DAML           |

  @LBGAML-24684 @TMENDURE-35452 @Sprint-112 @Regression
  Scenario Outline: Pending Exit State_06_Closed_Customer Management Decisioning � DAML Granted_Customer Decision Complete (Atleast 1 Exit)_Customer Management Decisioning � DAML Granted Pending Exit_Exit Not Confirmed
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","Consent"
    And ToBeInvestigated
    And UpdateFMBookEntity
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify case status "DAML Requested"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    Then Verify case status "DAML Awaiting Decision"
    And Consent assumed
    Then Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case consent
    And Manage customers
    Then Verify case status "Customer Management Decisioning - DAML Granted"
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Open case
    And Customer Decision Complete (At Least 1 Exit)
    Then Verify case status "Customer Management Decisioning - DAML Granted Pending Exit"
    Then Verify Exit Not Confirmed dropdown values and cancel
    When Exit Not Confirmed
    And Verify Case Audit Log "Exit Not Confirmed",""," ","LBG Developer","Customer Management Decisioning - DAML Granted Pending Exit","Customer Management Decisioning - DAML Granted","Exit Not Confirmed - Returning to the Customer Management Decisioning status"

    Examples: 
      | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | SARID  | CustomerType | CustomerName | Consent | CaseType   | ReportingSortCode | SuccessMessage                         | RequestDefence |
      | Testing Practice  | AML - Manual SAR   | United Kingdom | 112233 | Personal     | Test         | Consent | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | DAML           |

  @LBGAML-24692 @TMENDURE-35462 @Sprint-112
  Scenario Outline: DEL-10 Permission Review_02_LBG Hybrid Initiation Role_ EIC Initiation actions
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And CreateCase-Manage customers
    Then Verify case status "Customer Management Decisioning - Not Reported"
    And Logout
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And CreateCase-ManageCustomers
    Then Verify case status "Customer Management Decisioning - Not Reported"
    And Logout
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID ""
    And Assign to me "<SuccessMessage>"
    And CreateCase-ManageCustomers
    Then Verify case status "Customer Management Decisioning - Not Reported"
    And Logout
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    And Request Close case "","GG_NetReveal_UK_Team_Leader"
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Customer Management Not Reviewed
    And Verify case status "Closed"
    And Logout
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details ""
    When Validate defence request details ""
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    Then Verify case status "AML Decision Complete - Reported and Closed"
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case
    And Customer Management Not Reviewed
    Then Verify case status "Reported and Closed"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","Consent"
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "DAML"
    When Validate defence request details "DAML"
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    Then Verify case status "DAML Awaiting Decision"
    And Consent granted
    Then Verify case status "AML Decision complete - DAML Granted - Reported and Closed"
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case consent
    And Customer Management Not Reviewed
    Then Verify case status "DAML Granted - Reported and Closed"
    And Logout
    Given User logs into Netreveal Application CBL1CNL1User
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertType1>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    And Request Close case "","GG_NetReveal_UK_Team_Leader"
    And Logout
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    Then Verify case status "AML Decision Complete - Closed"
    And Manage customers
    Then Verify case status "Customer Management Decisioning - Not Reported"
    And Logout
    Given User logs into Netreveal Application CBL2CNL1User
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertType1>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details ""
    When Validate defence request details ""
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    Then Verify case status "AML Decision Complete - Reported and Closed"
    Given User logs into Netreveal Application CBL2CNL1User
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case
    And Manage customers
    Then Verify case status "Customer Management Decisioning - Reported"
    And Logout
    Given User logs into Netreveal Application CBL2CNL2User
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertType1>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    When Validate defence request details "<RequestDefence>"
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    Then Verify case status "DAML Awaiting Decision"
    And Consent granted
    Then Verify case status "AML Decision Complete - DAML Granted - Reported and Closed"
    Given User logs into Netreveal Application CBL2CNL2User
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case consent
    And Manage customers
    Then Verify case status "Customer Management Decisioning - DAML Granted"

    Examples: 
      | SARID  | Alert_Description | AlertTypeOrSubType | AlertType1                  | CustomerType | CustomerName | Consent | CaseType   | ReportingSortCode | SuccessMessage                         | RequestDefence |
      | 112233 | AutomationTesting | AML - Manual SAR   | AML - Corresponding Banking | Personal     | Test         | Consent | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | DAML           |

  @LBGAML-24692 @TMENDURE-35462 @Sprint-112 @Regression
  Scenario Outline: DEL-10 Permission Review_03_Remove Create HRCM Case Action
    Given User logs into Netreveal Application"<username>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    Then Verify Create HRCM Case button is not present

    Examples: 
      | username               | CASE_NAME | CaseType   | ReportingSortCode | SuccessMessage                         | CASE_DESCRIPTION |
      | l2invconsents          | Test      | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | Testing Practice |
      | l1investigatoruk       | Test      | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | Testing Practice |
      | l2investigatoruk       | Test      | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | Testing Practice |
      | l2investigatorplusl1cb | Test      | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | Testing Practice |
      | l2investigatorplusl2cb | Test      | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | Testing Practice |
      | l2plusl1consents       | Test      | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | Testing Practice |
      | l1cbplusl1consents     | Test      | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | Testing Practice |
      | l1cbplusl2consents     | Test      | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | Testing Practice |
      | l2cbplusl1consents     | Test      | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | Testing Practice |
      | l2cbplusl2consents     | Test      | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | Testing Practice |
      | teamleaderuk           | Test      | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | Testing Practice |
      | teamleaderconsents     | Test      | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | Testing Practice |
      | techopsuk              | Test      | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | Testing Practice |

  @LBGAML-24282 @TMENDURE-34883 @Sprint-112 @Regression
  Scenario Outline: Source of referral_01_Not Reported Triage Status
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID ""
    And Assign to me "<SuccessMessage>"
    Then Verify create case manage customer dropdown values in customer management category
    And CustomerCase-Management-ManageCustomer"<Category>",""
    Then Verify "<Errormessage>" is present
    And CustomerCase-Management-ManageCustomer"","<Comment>"
    Then Verify "<Errormessage1>" is present
    And CustomerCase-Management-ManageCustomer"<Category>","<Comment>"

    Examples: 
      | Category  | Comment | Errormessage1                                          | Errormessage                      | CustomerType | CustomerName    | Consent | CaseType   | ReportingSortCode | SuccessMessage                         |  |
      | Sanctions | Test    | CFG-10021 - Customer Management Category is mandatory. | CFG-10021 - Comment is mandatory. | Personal     | AutomationTest2 | Consent | Manual SAR |            111111 | CFG-20009 - Workflow action completed. |  |

  @LBGAML-24282 @TMENDURE-34883 @Sprint-112 @Regression
  Scenario Outline: Source of referral_02_Not Reported To be investigated Status
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    Then Verify create case manage customer dropdown values in customer management category
    And CustomerCase-Management-ManageCustomer"<Category>",""
    Then Verify "<Errormessage>" is present
    And CustomerCase-Management-ManageCustomer"","<Comment>"
    Then Verify "<Errormessage1>" is present
    And CustomerCase-Management-ManageCustomer"<Category>","<Comment>"

    Examples: 
      | Category  | Comment | Errormessage1                                          | Errormessage                      | username         | Consent | CaseType   | ReportingSortCode | SuccessMessage                         |
      | Sanctions | Test    | CFG-10021 - Customer Management Category is mandatory. | CFG-10021 - Comment is mandatory. | l2investigatoruk |         | Manual SAR |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-24282 @TMENDURE-34883 @Sprint-112 @Regression
  Scenario Outline: Source of referral_03_Manage Customer(s)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    When Validate defence request details "<RequestDefence>"
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SARID>"
    And Logout
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case
    Then Verify Manage Customer(s) dropdown values in customer management category
    And ManageCustomer(s)"<Category>",""
    Then Verify "<Errormessage>" is present
    And ManageCustomer(s)"","<Comment>"
    Then Verify "<Errormessage1>" is present
    And ManageCustomer(s)"<Category>","<Comment>"

    Examples: 
      | CustomerType | Category  | Comment | SARID | Errormessage1                                          | Errormessage                      | username         | CustomerType | CustomerName | Consent | CaseType   | ReportingSortCode | SuccessMessage                         | RequestDefence |
      | Personal     | Sanctions | Test    | 12345 | CFG-10021 - Customer Management Category is mandatory. | CFG-10021 - Comment is mandatory. | l2investigatoruk | Personal     | Test         | Consent | Manual SAR |            111111 | CFG-20009 - Workflow action completed. |                |

  @LBGAML-24282-123 @TMENDURE-34883 @Sprint-112 @Regression
  Scenario Outline: Source of referral_04_Manage Customer(s)
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    Then Verify Manage Customer(s) dropdown values in customer management category
    And ManageCustomer(s)"<category>",""
    Then Verify "<Errormessage>" is present
    And ManageCustomer(s)"","<comment>"
    Then Verify "<Errormessage1>" is present
    And ManageCustomer(s)"<category>","<comment>"

    Examples: 
      | UserName         | comment | category  | Errormessage1                                          | Errormessage                      | username         | CustomerType | CustomerName    | Consent | CaseType   | ReportingSortCode | SuccessMessage                         | RequestDefence |
      | l2investigatoruk | Test    | Sanctions | CFG-10021 - Customer Management Category is mandatory. | CFG-10021 - Comment is mandatory. | l2investigatoruk | Personal     | AutomationTest2 | Consent | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | DAML           |

  @LBGAML-24282 @TMENDURE-34883 @Sprint-112 @Regression
  Scenario Outline: Source of referral_05_DAML Granted
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>",""
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    When Validate defence request details "<RequestDefence>"
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    When Update "<SAR>"
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case consent
    And Consent granted
    Then Verify Manage Customer(s) dropdown values in customer management category
    And ManageCustomer(s)"<category>",""
    Then Verify "<Errormessage>" is present
    And ManageCustomer(s)"","<comment>"
    Then Verify "<Errormessage1>" is present
    And ManageCustomer(s)"<category>","<comment>"

    Examples: 
      | Errormessage1                                          | Errormessage                      | CustomerType | category  | username      | comment | CustomerName | Consent | SAR | CaseType   | ReportingSortCode | SuccessMessage                         | RequestDefence |
      | CFG-10021 - Customer Management Category is mandatory. | CFG-10021 - Comment is mandatory. | Personal     | Sanctions | l2invconsents | Test    | Test         | Consent | 123 | Manual SAR |            111111 | CFG-20009 - Workflow action completed. | DAML           |

  ###--------------------------------------------------------------------------###
  ###--------------------------Sprint-113---------------------------------------###
  @LBGAML-25162 @LBGAML-24692 @TMENDURE-35462 @Sprint-113 @Regression
  Scenario Outline: DEL-10 Permission Review_13_AML Manual Alert Creation Role_HRCM User_[INTERNAL] Alerts created as HRCMUK are created in orgunit GRO and are not displaying Alert Type correctly
    Given User logs into Netreveal Application PP HRCM
    When Quick create Alert from home page
    And ToBeInvestigated
    And Link customer to Alert "<CustomerName>","<SuccessMessage>"
    And Link associated party to Alert "","Test%","<SuccessMessage>"
    And Link account to Alert "<AccountID>","<SuccessMessage>"
    And CreateCase-ManageCustomers
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionID "<TransactionID1>"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionID "<TransactionID>"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"

    Examples: 
      | CustomerName | TransactionID1  | TransactionID   | AccountID       | CaseorAlert | SuccessMessage                         | AssociatedPartyName |
      | ut_cus_014%  | TXN-BULK-1055KC | TXN-TN-20211010 | ACC-AT-10101005 | Alert       | CFG-20009 - Workflow action completed. | Test%               |

  @LBGAML-25162 @LBGAML-24692 @TMENDURE-35462 @Sprint-113 @Regression
  Scenario Outline: [INTERNAL] Alerts created as HRCMUK are created in orgunit GRO and are not displaying Alert Type correctly
    Given User logs into Netreveal Application PP HRCM
    Then Verify create new Alert icon values
    And Quick create Alert from home page
    And ToBeInvestigated
    And CreateCase-ManageCustomers
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertId>"
    When Navigate to back office -> subjects -> customers
    And Search customer "<CustomerID>","<CustomerType>"
    And Verify create Alert on selected customers icon values
    Then Verify create new Alert icon values
    And Navigate to back office -> subjects -> counterparties
    And Search by counterparty ID "<CounterpartyID>"
    And Select one counterparty from search result
    And Verify create Alert on selected counterparty icon values
    Then Verify create new Alert icon values
    And Navigate to back office -> accounts
    And Search Account by Customer Name "<CUSTOMER NAME>"
    And Open Account
    And Verify create Alert on selected account icon values
    Then Verify create new Alert icon values

    Examples: 
      | TransactionID      | CounterpartyID | CUSTOMER NAME | CustomerID  |
      | TRN-GB-10031100080 | UT_CP_35_REF   | Test 1       | UT_CUS_016% |

  #----------------------->Author Muthu  BAE
  @LBGAML-25589 @TMENDURE-37580 @Regression @Sprint-116
  Scenario Outline: HRCM Case moving to AML Decision Complete instead of Closed Status
    Given User logs into Netreveal Application PP HRCM
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Link customers to new case for consents "<Type>",""
    Then Close case "<CaseClosing_Reason>","<SuccessMessage>"
    And Verify case status "Closed"

    Examples: 
      | CustomerName | CustomerID  | CustomerType | Type       | SuccessMessage                         | CaseClosing_Reason     |
      | Test 1       | UT_CUS_016% | Non-Personal | AML - HRCM | CFG-20009 - Workflow action completed. | Investigation Complete |

  #----------------------->Author Muthu  BAE
  @LBGAML-25671 @TMENDURE-38357 @Regression @Sprint-116
  Scenario Outline: FM Case can be linked to FM Alert via Current Alert Link an Alert to Case even with out FM Book Entity
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And UpdateFMBookEntity
    And ToBeInvestigated
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "26/03/2023","<AlertTypeOrSubType>","<CaseStatus>","Active"
    And Open case
    Then Verify message is displayed when linking FM Alert "<SuccessMessage>"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And ToBeInvestigated
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "26/03/2023","<AlertTypeOrSubType>","<CaseStatus>","Active"
    And Open case
    And Verify message is displayed when linking FM Alert "<FMError>"
    And Logout

    Examples: 
      | Alert_Description | ReportingSortCode | AlertTypeOrSubType      | SuccessMessage                         | FMError                                                                      |
      | Test              |            111111 | AML - Financial Markets | CFG-20009 - Workflow action completed. | WRN5600 - FM Book Entity value to be updated to perform the action requested |

  #--------------------------- Sprint-119 -------------------------------#
  @LBGAML-25975 @LBGAML-25274 @TMENDURE-37182 @TMENDURE-38753 @Regression @Sprint-114 @Sprint-119
  Scenario Outline: Additional columns on search alert screens_1_Search All Alerts
    Given User logs into Netreveal Application PP L2UKUser
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Verify search for Alerts matching Alerts fields
    And Verify export to csv
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by account or by scenario ""
    And Verify search for Alerts by accounts or scenario matching Alerts fields
    And Verify export to csv
    And Click assign to me and verify "<SuccessMessage>"
    And Logout

    Examples: 
      | AlertID | SuccessMessage                         |
      | A%      | CFG-20009 - Workflow action completed. |

  #Development not yet completed
  @LBGAML-25740 @TMENDURE-38575
  Scenario Outline: Cases created on Associated Parties aren't available in Related Cases list
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Link associated party to new case "<CaseType>","<Consent>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Link case from related cases tab

    #And Logout
    Examples: 
      | CustomerType | CustomerName | CASE_NAME | CASE_DESCRIPTION | ORGANIZATION_UNIT | CaseType                    | ReportingSortCode | SuccessMessage                         | Consent |
      | Personal     | Bobby Green  | Test      | AutomationTest   | United Kingdom    | AML - Correspondent Banking |            111111 | CFG-20009 - Workflow action completed. |         |

  @LBGAML-25690 @TMENDURE-38461 @Regression @Sprint-119
  Scenario Outline: Close as non suspicious key option is not displaying for FM SM alert
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","<AlertTypeOrSubType>",""
    And Open Alert
    And UpdateFMBookEntity
    And Close Alert as non suspicious1
    And Logout

    Examples: 
      | UserName         | CreatedBetween | AlertSource | AlertTypeOrSubType      | ActiveInactive | AlertStatus        | SuccessMessage                         | Password  |
      | l2investigatoruk | 01/01/2023     | SM          | AML - Financial Markets | Active         | To Be Investigated | CFG-20009 - Workflow action completed. | Password1 |
      | Teamleaderuk     | 01/01/2023     | SM          | AML - Financial Markets | Active         | To Be Investigated | CFG-20009 - Workflow action completed. | Password1 |

  @LBGAML-25690 @TMENDURE-38461 @Regression @Sprint-119
  Scenario Outline: 02_Close as non suspicious key option is not displaying for FM SM alert_L1investigatoruk_Request Close
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","<AlertTypeOrSubType>",""
    And Open Alert
    And UpdateFMBookEntity
    And Request close Alert "<AssignedTo>","<Groups>"
    And Logout

    Examples: 
      | AssignedTo     | Groups                      | username           | CreatedBetween | AlertSource | AlertTypeOrSubType      | ActiveInactive | AlertStatus        | SuccessMessage                         |
      | Team Leader UK | GG_NetReveal_UK_Team_Leader | investigator l1 uk | 01/01/2020     | SM          | AML - Financial Markets | Active         | To Be Investigated | CFG-20009 - Workflow action completed. |

  #----------------------->Author Muthu  BAE
  @LBGAML-25606 @LBGAML-26044 @TMENDURE-37580 @Sprint-119
  Scenario Outline: AML Financial Markets related C&C Reports showing branch name and account number information in multiple times
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to command and control -> report builder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    #Then On summary tab verify "<SummaryTab>","<SummaryTab1>","<SummaryTab2>"link is fully displayed
    And On Detailed View tab verify All Sections are displayed
    And Export detailed view
    And Logout

    Examples: 
      | SummaryTab2 | SummaryTab1               | SummaryTab                  | Channel | DataSource | Category   | Dimension | Metric          | Series | GraphType |
      |             | AML - Suspicious Activity | AML - Correspondent Banking | AML     | Alerts     | AML Alerts | Alert Age | Count of Alerts | Bar    |           |

  #| Technical Submission Failure | Portal Submission Failure | Manual Sibmission Intervention | AML Disclosures | All Disclosures |            | Disclosure Status | Count of Disclosures | Bar    |           |
  @LBGAML-26049 @TMENDURE-39351 @Regression @Sprint-119
  Scenario Outline: The CB L1 (NFT1367 - Linked with Multiple groups) user able to perform both Request close and close key actions on the CB case
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Close key action is not displayed
    And Request Close case "<Name>","<Groups>"
    And Logout
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case
    And Close case "<CaseClosing_Reason>","<SuccessMessage>"
    Then Verify case status "<Status>"
    And Verify Case Audit Log "Close","","Testing Practice","<Name>","Close Requested","AML Decision Complete - Closed","Investigation Complete"
    And Logout

    Examples: 
      | CASE_NAME | ORGANIZATION_UNIT | Status | Name           | Groups                      | UserName               | CASE_DESCRIPTION | CaseType                    | ActiveInactive | AlertStatus        | SuccessMessage                         | CaseClosing_Reason     |
      | Test      | United Kingdom    | Closed | Team Leader UK | GG_NetReveal_UK_Team_Leader | l2investigatorplusl1cb | Automation       | AML - Correspondent Banking | Active         | To Be Investigated | CFG-20009 - Workflow action completed. | Investigation Complete |
      | Test      | United Kingdom    | Closed | Team Leader UK | GG_NetReveal_UK_Team_Leader | l1cbplusl2consents     | Automation       | AML - Correspondent Banking | Active         | To Be Investigated | CFG-20009 - Workflow action completed. | Investigation Complete |
      | Test      | United Kingdom    | Closed | Team Leader UK | GG_NetReveal_UK_Team_Leader | l1cbplusl1consents     | Automation       | AML - Correspondent Banking | Active         | To Be Investigated | CFG-20009 - Workflow action completed. | Investigation Complete |

  @LBGAML-25691 @TMENDURE-38462 @Sprint-119 @Regression
  Scenario Outline: FM alert dashboard displaying inactive alerts as well along with active alerts
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all Alerts -> FM Alerts dashboard
    Then verify FMAlertDashboard QueueName Section Queues
    And Select "<QueueName>" QueueName in FMAlertDashboard
    And UnSelect "<QueueName>" QueueName in FMAlertDashboard
    And Logout

    Examples: 
      | QueueName |
      |         0 |

  @LBGAML-26106 @TMENDURE-39551 @Sprint-119 @Regression
  Scenario Outline: EIC -consent cases previous status showing wrong in case search as well as C&C reports
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to command and control -> report builder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    #And VerifyPreviousStatusInDetailedView
    And Logout

    Examples: 
      | Channel | DataSource    | Category | Dimension   | Metric         | Series | GraphType | Consent | CustomerType | CreatedBetween | CustomerID     | SuccessMessage                         | Bank_Sort_Code | CounterPartyName | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | SuccessMessage                         |
      | AML     | Consent Cases |          | Case Status | Count of Cases |        |           |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |

  #Before executing this scenario Add FM Read Only Group GG_NetReveal_UK_FM_Read-Only�to users l2investigatorplusl2cb
  @LBGAML-25973 @TMENDURE-38653 @Sprint-119
  Scenario Outline: FM readonly user able to link TM alert to FM case
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","Consent"
    And Logout
    #User logs into Netreveal Application PP Consent L2UKUser
    #When Navigate to group work -> all Alerts -> search all Alerts
    #Then SearchAlertByAlertID ""
    #And Assign to me "<SuccessMessage>"
    #And Link to existing case "c%","AML - Financial Markets"
    #And verify "<Errormessage>" is present
    #And Logout
    #User logs into Netreveal Application PP Consent L2UKUser
    #When Navigate to my work -> my Alerts -> create Alert
    #And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","Consent"
    #And ToBeInvestigated
    #And Link to existing case "c%","AML - Financial Markets"
    #And verify "<Errormessage>" is present
    #And Logout
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to my work -> my Alerts -> my active Alerts
    And Search status in active Alerts "To Be Investigated"
    And Open Alert
    And Link to new case "<Errormessage>"
    And Verify "<Errormessage>" is present
    When Navigate to my work -> my Alerts -> my active Alerts
    And Search status in active Alerts "ToBeInvestigated"
    And Open Alert
    And Link to current case "<Errormessage>"
    And Verify "<Errormessage>" is present
    #When Navigate to my work -> my Alerts -> my active Alerts
    #And SearchStatusInActiveAlerts "ToBeInvestigated"
    #And Open Alert
    #And Link to existing case "FM"
    #And Verify "<Errormessage>" is present
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source, status and description "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","<Alert_Descriptio>","<TypeOrSubType>"
    And Open Alert
    And Link to new case "<Errormessage>"
    And Verify "<Errormessage>" is present
    #When Navigate to group work -> all Alerts -> search all Alerts
    #And SearchAlertBySourceAndStatusAndDescription "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","<Alert_Descriptio>","<TypeOrSubType>"
    #And Open Alert
    #Then Link to existing case "C%"
    #And Verify "<Errormessage>" is present
    When Navigate to group work -> all cases
    And Search case by case ID and verify ""
    And Open case
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source, status and description "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<AlertStatus>","<Alert_Descriptio>","<TypeOrSubType>"
    And Open Alert
    And UpdateFMBookEntity
    And Link to current case "<Errormessage>"
    When Navigate to my work -> my Alerts -> my active Alerts
    And Search "ToBeInvestigated"
    And Link to current case "<Errormessage>"

    Examples: 
      | CreatedBetween | AlertSource | ActiveInactive | AlertStatus        | Alert_Descriptio | TypeOrSubType           | Errormessage                                                                                                            | Channel | DataSource  | Category   | Dimension   | Metric         | Series | GraphType | Consent | CustomerType | CreatedBetween | CustomerID     | SuccessMessage                         | Bank_Sort_Code | CounterPartyName | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | SuccessMessage                         |
      |                | SM          | Active         | To Be Investigated |                  | AML - Financial Markets | WRN5720 - You do not have sufficient permissions to link this entity to an alert/case in this domain/organization unit. | AML     | Consnt Case | AML Alerts | Case Status | Count of Cases | Bar    |           |         | Personal     | 01/03/2021     | UT_CUS_017_REF | CFG-20009 - Workflow action completed. |         111111 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |

  @LBGAML-26411 @TMENDURE-38462 @Sprint-120 @Regression
  Scenario Outline: 01_Island TL and Island Techops users doesn't have close-non suspicious Key Actions. AML-Manual Alert with New status
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    Then Close Alert as non suspicious1
    And Verify Alert audit details "Close As Non Suspicious","User Comment: Testing Practice","<Username>","To Be Investigated","Closed Non Suspicious","Already Investigated"
    And Logout

    Examples: `
      | UserName     | CustomerID     | Username       | Alert_Description | AlertTypeOrSubType | AlertOrgUnit      | ReportingSortCode | SuccessMessage                         |
      | techopsis    | UT_CUS_010_REF | Tech Ops IS    | Test              | AML - Manual SAR   | Islands/Gibraltar |            111111 | CFG-20009 - Workflow action completed. |
      | teamleaderis | UT_CUS_010_REF | Team Leader IS | Test              | AML - Manual SAR   | Islands/Gibraltar |            111111 | CFG-20009 - Workflow action completed. |

  #@LBGAML-26411 @TMENDURE-38462 @Sprint-120 @Regression
  Scenario Outline: 02_Island TL and Island Techops users doesn't have close-non suspicious Key Actions. AML-Manual Alert with To Be Investigated status
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Create new Alert on customer via customer details
    And ToBeInvestigated
    Then Close Alert as non suspicious1
    And Verify Alert audit details "Close As Non Suspicious","User Comment: Testing Practice","<Username>","To Be Investigated","Closed Non Suspicious","Already Investigated"
    And Logout

    Examples: `
      | UserName     | CustomerName    | Username       | Alert_Description | AlertTypeOrSubType     | AlertOrgUnit      | ReportingSortCode | SuccessMessage                         |
      | techopsis    | UT_CUS_014_NAME | Tech Ops IS    | Test              | AML - Suspicious Alert | Islands/Gibraltar |            111111 | CFG-20009 - Workflow action completed. |
      | teamleaderis | UT_CUS_015_NAME | Team Leader IS | Test              | AML - Suspicious Alert | Islands/Gibraltar |            111111 | CFG-20009 - Workflow action completed. |

  #@LBGAML-26411 @TMENDURE-38462 @Sprint-120 @Regression
  Scenario Outline: 03_Island TL and Island Techops users doesn't have close-non suspicious Key Actions. AML-Manual Alert with Triage status
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Assign my Alerts "<username>"," "
    Then Close Alert as non suspicious1
    And Verify Alert audit details "Close As Non Suspicious","User Comment: Testing Practice","<Username>","To Be Investigated","Closed Non Suspicious","Already Investigated"
    And Logout

    Examples: 
      | username           | UserName       | Username       | CustomerID     | Alert_Description | AlertTypeOrSubType         | AlertOrgUnit      | ReportingSortCode | SuccessMessage                         |
      | L2 Investigator UK | tec26044hopsis | Tech Ops IS    | UT_CUS_012_REF | Test              | AML - Corressponding Alert | Islands/Gibraltar |            111111 | CFG-20009 - Workflow action completed. |
      | L2 Investigator UK | teamleaderis   | Team Leader IS | UT_CUS_012_REF | Test              | AML - Corressponding Alert | Islands/Gibraltar |            111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-26411 @TMENDURE-38462 @Sprint-120 @Regression
  Scenario Outline: 04_Island TL and Island Techops users doesn't have close-non suspicious Key Actions. AML-Manual Alert with New status
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by source and status "<CreatedBetween>","<AlertSource>","<ActiveInactive>","<Status>","<AlertTypeOrSubType>","<AlertOrgUnit>"
    And Open Alert
    And ToBeInvestigated
    Then Close Alert as non suspicious1
    And Verify Alert audit details "Close As Non Suspicious","User Comment: Testing Practice","<Username>","To Be Investigated","Closed Non Suspicious","Already Investigated"
    And Logout

    Examples: 
      | UserName  | Username    | CreatedBetween | AlertSource | AlertTypeOrSubType        | AlertOrgUnit      | Status | ActiveInactive | SuccessMessage                         |
      | techopsis | Tech Ops IS | 01/01/2023     | SM          | AML - Suspicious Activity | Islands/Gibraltar | New    | Active         | CFG-20009 - Workflow action completed. |

  @LBGAML-26361 @TMENDURE-39743 @Sprint-113 @Sprint-120
  Scenario Outline: Island user_Customer Management Category field comes in Case Management section
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    Then Verify customer management category dropdown values
    And Logout

    Examples: 
      | UserName          | user                | CASE_NAME | CASE_DESCRIPTION | ORGANIZATION_UNIT | CaseType                    | SuccessMessage                         |
      | l2investigatoris  | L2 Investigator IS  | Test      | Testing          | Islands/Gibraltar | AML - Correspondent Banking | CFG-20009 - Workflow action completed. |
      | l2investigatoris  | L2 Investigator IS  | Test      | Testing          | Islands/Gibraltar | AML - Suspicious Activity   | CFG-20009 - Workflow action completed. |
      | l2investigatorfiu | L2 Investigator FIU | Test      | Testing          | Islands/Gibraltar | AML - Manual SAR            | CFG-20009 - Workflow action completed. |

  @LBGAML-26357 @TMENDURE-39998 @Sprint-113 @Sprint-120
  Scenario Outline: Island Case goes to 'AML Decision Completed- Closed' status
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Close Alert as non suspicious1
    And Verify Case Audit Log "Close Non-Suspicious","","","<user>","Under Investigation","Closed","Closed as Non-Suspicious"
    And Logout

    Examples: 
      | UserName         | user               | CASE_NAME | CASE_DESCRIPTION | ORGANIZATION_UNIT | CaseType                    | SuccessMessage                         |
      | l2investigatoris | L2 Investigator IS | Test      | Testing          | Islands/Gibraltar | AML - Correspondent Banking | CFG-20009 - Workflow action completed. |
      | l2investigatoris | L2 Investigator IS | Test      | Testing          | Islands/Gibraltar | AML - Suspicious Activity   | CFG-20009 - Workflow action completed. |
      | l2investigatoris | L2 Investigator IS | Test      | Testing          | Islands/Gibraltar | AML - Manual SAR            | CFG-20009 - Workflow action completed. |

  @LBGAML-26395 @TMENDURE-40503 @Sprint-121 @Regression
  Scenario Outline: Disclosures count is mismatching in C&C and Search cases.
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<status>"
    And Count search case results
    When Navigate to command and control -> report builder
    And GenerateReport_CurrentAMLAlertsByStatus "<Channel>","<DataSource>","<Category>","<Dimension>","<Metric>","<Series>","<GraphType>"
    And On Detailed View tab verify All Sections are displayed
    And Export detailed view
    And Logout

    Examples: 
      | CreatedBetween        | Channel | DataSource       | Category  | Dimension   | Metric         | Series | GraphType |
      | 01/01/2023-30/08/2023 | AML     | Disclosure Cases | AML Cases | Case Status | Count of Cases | Bar    |           |

  #------------------------------------------------------ Sprint 126---------------------------------------------------------------------------------
  #---------------Author Viknesh BAE
  #---Run the scenarios in the priority-->
  @LBGAML-28221-1 @S126-Olway @LBGAML-28566-1 @DisclosureFilingManualWithoutHybrid-1
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Link created associated party to case
    And Create disclosure
    Then Verify whether "<KeyAction>" is present
    And Verify the action comment fields "<KeyAction>"
    And Verify the cancel functionality of action comment "<KeyAction>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", ""
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    When Navigate to disclosure details from Alert details screen
    Then Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    And Validate defence request details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    When Manually submit disclosure "<SuccessMessage>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", ""
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    When Save Alert ID, case ID, disclosure ID, action date in JSON into folder "<FolderName>"

    Examples: 
      | UserName         | Alert_Description | AlertTypeOrSubType        | AlertOrgUnit   | RequestDefence | ReportingSortCode | CustomerID | CustomerCategory | Consent | SuccessMessage                         | Group                       | User           | NonGroup                     | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | AssociatedPartySource | AssociatedPartyPEP | AssociatedPartySanctioned | AssociatedPartyOnWatchList | AssociatedPartyBankrupt | KeyAction                        | Reason                                                          | FolderName   | FromStatus             | ToStatus               |
      | l2investigatoruk | Test              | AML - Suspicious Activity | United Kingdom |                |            111111 | %U%        | Respondent       | Consent | CFG-20009 - Workflow action completed. | GG_NetReveal_UK_Team_Leader | Team Leader UK | GG_NetReveal_FM_UK_Read-Only | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TestAutoRelAlert         | AP                      | Other                   | Trading                   | Manual                | Yes                | No                        | No                         | Yes                     | Customer Management not Reviewed | Customer review not completed - referred to other Business Unit | LBGAML-28221 | Disclosure in Progress | Disclosure in Progress |

  #---------------Author Viknesh BAE
  @LBGAML-28221-2 @S126-Olway @LBGAML-28566-2 @DisclosureFilingManualWithoutHybrid-2
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    And Select content disclosures from case details
    Then Click on Update SAR ID and complete the workflow "<SARID>", "<SuccessMessage>"
    And Verify case status "AML Decision Complete - Reported and Closed: Key Actions"

    Examples: 
      | UserName         | SuccessMessage                         | FolderName   | SARID  |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | LBGAML-28221 | 112233 |

  #---------------Author Viknesh BAE
  @LBGAML-28221-3 @S126-Olway @LBGAML-28566-3 @DisclosureFilingManualWithoutHybrid-3
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    Then Verify case status "Reported and Closed"
    And Verify case audit log details post update "<Reason>", "<KeyAction>", "<FolderName>", "<FromStatus>", "<ToStatus>", "<Comment>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search for Alert with Alert ID from JSON folder "<FolderName>"
    Then Verify Alert status in matching Alerts "Linked-Reported"
    When Select Alert ID from search results
    Then Verify Alert audit log details "Linked-Reported"
    And Verify previous and previous previous status from cases table

    Examples: 
      | UserName         | SuccessMessage                         | FolderName   | SARID  | KeyAction                               | Reason                                                          | FromStatus                                  | ToStatus            | Comment                                                                                                             |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | LBGAML-28221 | 112233 | Customer Management not Reviewed (Auto) | Customer review not completed - referred to other Business Unit | AML Decision Complete - Reported and Closed | Reported and Closed | Customer Management not Reviewed (Auto). The system has automatically moved the Case to Reported and Closed status. |

  #---------------Author Viknesh BAE
  #---Run the scenarios in the priority-->
  @LBGAML-28221-1 @S126-Olway @LBGAML-28571-1 @DisclosureFilingManualWithoutHybrid-1
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    When ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Link created associated party to case
    And Create disclosure
    Then Verify whether "<KeyAction>" is present
    And Verify the action comment fields "<KeyAction>"
    And Verify the cancel functionality of action comment "<KeyAction>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", ""
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    When Navigate to disclosure details from Alert details screen
    Then Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    And Validate defence request details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    When Manually submit disclosure "<SuccessMessage>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", ""
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    When Save Alert ID, case ID, disclosure ID, action date in JSON into folder "<FolderName>"
    And Logout

    Examples: 
      | UserName      | Alert_Description | AlertTypeOrSubType        | AlertOrgUnit   | RequestDefence | ReportingSortCode | CustomerID | CustomerCategory | Consent | SuccessMessage                         | Group                       | User           | NonGroup                     | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | AssociatedPartySource | AssociatedPartyPEP | AssociatedPartySanctioned | AssociatedPartyOnWatchList | AssociatedPartyBankrupt | KeyAction                        | Reason                                                          | FolderName   | FromStatus             | ToStatus               | Consent |
      | l2invconsents | Test              | AML - Suspicious Activity | United Kingdom |                |            111111 | %U%        | Respondent       | Consent | CFG-20009 - Workflow action completed. | GG_NetReveal_UK_Team_Leader | Team Leader UK | GG_NetReveal_FM_UK_Read-Only | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TestAutoRelAlert         | AP                      | Other                   | Trading                   | Manual                | Yes                | No                        | No                         | Yes                     | Customer Management not Reviewed | Customer review not completed - referred to other Business Unit | LBGAML-28571 | Disclosure in Progress | Disclosure in Progress | Consent |

  #---------------Author Viknesh BAE
  @LBGAML-28221-2 @S126-Olway @LBGAML-28571-2 @DisclosureFilingManualWithoutHybrid-2
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    And Select content disclosures from case details
    Then Click on Update SAR ID and complete the workflow "<SARID>", "<SuccessMessage>"
    And Verify case status "DAML Awaiting Decision"

    Examples: 
      | UserName      | SuccessMessage                         | FolderName   | SARID  |
      | l2invconsents | CFG-20009 - Workflow action completed. | LBGAML-28571 | 112233 |

  #---------------Author Viknesh BAE
  @LBGAML-28221-3 @S126-Olway @LBGAML-28571-3 @DisclosureFilingManualWithoutHybrid-3
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    Then Verify case status "Reported and Closed"
    And Verify case audit log details post update "<Reason>", "<KeyAction>", "<FolderName>", "<FromStatus>", "<ToStatus>", "<Comment>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search for Alert with Alert ID from JSON folder "<FolderName>"
    Then Verify Alert status in matching Alerts "Linked-Reported"
    When Select Alert ID from search results
    Then Verify Alert audit log details "Linked-Reported"
    And Verify previous and previous previous status from cases table

    Examples: 
      | UserName      | SuccessMessage                         | FolderName   | SARID  | KeyAction                               | Reason                                                          | FromStatus                                  | ToStatus            | Comment                                                                                                             |
      | l2invconsents | CFG-20009 - Workflow action completed. | LBGAML-28571 | 112233 | Customer Management not Reviewed (Auto) | Customer review not completed - referred to other Business Unit | AML Decision Complete - Reported and Closed | Reported and Closed | Customer Management not Reviewed (Auto). The system has automatically moved the Case to Reported and Closed status. |

  #---------------Author Viknesh BAE
  #---Run the scenarios in the priority-->
  @LBGAML-28221-1 @S126-Olway @LBGAML-28569-1 @DisclosureFilingManualWithoutHybrid-1
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Link created associated party to case
    And Create disclosure
    Then Verify whether "<KeyAction>" is present
    And Verify the action comment fields "<KeyAction>"
    And Verify the cancel functionality of action comment "<KeyAction>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", ""
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    When Navigate to disclosure details from Alert details screen
    Then Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    And Validate defence request details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    When Manually submit disclosure "<SuccessMessage>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", ""
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    And Logout
    Given User logs into Netreveal Application"<UserName2>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder
    And Select case ID from search results
    And Select content disclosures from case details
    And Click Edit button and click Rework button to complete workflow "<SuccessMessage>"
    Then Verify whether "<KeyAction>" is present
    When Click Rework button
    Then Approve disclosure and validate status "<SuccessMessage>"
    When Manually submit disclosure "<SuccessMessage>"
    And Save Alert ID, case ID, disclosure ID, action date in JSON into folder "<FolderName>"
    And Logout

    Examples: 
      | UserName         | UserName2        | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | RequestDefence | ReportingSortCode | CustomerID | CustomerCategory | Consent | SuccessMessage                         | Group                       | User           | NonGroup                     | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | AssociatedPartySource | AssociatedPartyPEP | AssociatedPartySanctioned | AssociatedPartyOnWatchList | AssociatedPartyBankrupt | KeyAction                        | Reason                                                          | FolderName   | FromStatus             | ToStatus               | Consent |
      | l1investigatoruk | l2investigatoruk | Test              | AML - Manual SAR   | United Kingdom |                |            111111 | %U%        | Respondent       | Consent | CFG-20009 - Workflow action completed. | GG_NetReveal_UK_Team_Leader | Team Leader UK | GG_NetReveal_FM_UK_Read-Only | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TestAutoRelAlert         | AP                      | Other                   | Trading                   | Manual                | Yes                | No                        | No                         | Yes                     | Customer Management not Reviewed | Customer review not completed - referred to other Business Unit | LBGAML-28569 | Disclosure in Progress | Disclosure in Progress | Consent |

  #---------------Author Viknesh BAE
  @LBGAML-28221-2 @S126-Olway @LBGAML-28569-2 @DisclosureFilingManualWithoutHybrid-2
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    And Select content disclosures from case details
    Then Click on Update SAR ID and complete the workflow "<SARID>", "<SuccessMessage>"
    And Verify case status "AML Decision Complete - Reported and Closed: Key Actions"
    And Logout

    Examples: 
      | UserName         | SuccessMessage                         | FolderName   | SARID  |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | LBGAML-28569 | 112233 |

  #---------------Author Viknesh BAE
  @LBGAML-28221-3 @S126-Olway @LBGAML-28569-3 @DisclosureFilingManualWithoutHybrid-3
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    Then Verify case status "Reported and Closed"
    And Verify case audit log details post update "<Reason>", "<KeyAction>", "<FolderName>", "<FromStatus>", "<ToStatus>", "<Comment>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search for Alert with Alert ID from JSON folder "<FolderName>"
    Then Verify Alert status in matching Alerts "Linked-Reported"
    When Select Alert ID from search results
    Then Verify Alert audit log details "Linked-Reported"
    And Verify previous and previous previous status from cases table
    And Logout

    Examples: 
      | UserName         | SuccessMessage                         | FolderName   | SARID  | KeyAction                               | Reason                                                          | FromStatus                                  | ToStatus            | Comment                                                                                                             |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | LBGAML-28569 | 112233 | Customer Management not Reviewed (Auto) | Customer review not completed - referred to other Business Unit | AML Decision Complete - Reported and Closed | Reported and Closed | Customer Management not Reviewed (Auto). The system has automatically moved the Case to Reported and Closed status. |

  #---------------Author Viknesh BAE
  @LBGAML-28221-1 @S126-Olway @LBGAML-28573-1 @DisclosureFilingManualWithHybrid-1
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Link created associated party to case
    And Create disclosure
    Then Verify whether "<KeyAction>" is present
    And Verify the action comment fields "<KeyAction>"
    And Verify the cancel functionality of action comment "<KeyAction>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", ""
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    When Navigate to disclosure details from Alert details screen
    Then Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    And Validate defence request details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    When Manually submit disclosure "<SuccessMessage>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", ""
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    When Save Alert ID, case ID, disclosure ID, action date in JSON into folder "<FolderName>"

    Examples: 
      | UserName  | Alert_Description | AlertTypeOrSubType        | AlertOrgUnit   | RequestDefence | ReportingSortCode | CustomerID | CustomerCategory | Consent | SuccessMessage                         | Group                       | User           | NonGroup                     | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | AssociatedPartySource | AssociatedPartyPEP | AssociatedPartySanctioned | AssociatedPartyOnWatchList | AssociatedPartyBankrupt | KeyAction                        | Reason                                                          | FolderName   | FromStatus             | ToStatus               |
      | Techopsuk | Test              | AML - Suspicious Activity | United Kingdom |                |            111111 | %U%        | Respondent       | Consent | CFG-20009 - Workflow action completed. | GG_NetReveal_UK_Team_Leader | Team Leader UK | GG_NetReveal_FM_UK_Read-Only | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TestAutoRelAlert         | AP                      | Other                   | Trading                   | Manual                | Yes                | No                        | No                         | Yes                     | Customer Management not Reviewed | Customer review not completed - referred to other Business Unit | LBGAML-28573 | Disclosure in Progress | Disclosure in Progress |

  #---------------Author Viknesh BAE
  @LBGAML-28221-2 @S126-Olway @LBGAML-28573-2 @DisclosureFilingManualWithHybrid-2
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    And Select content disclosures from case details
    Then Click on Update SAR ID and complete the workflow "<SARID>", "<SuccessMessage>"
    And Verify case status "AML Decision Complete - Reported and Closed: Key Actions"

    Examples: 
      | UserName  | SuccessMessage                         | FolderName   | SARID  |
      | Techopsuk | CFG-20009 - Workflow action completed. | LBGAML-28573 | 112233 |

  #---------------Author Viknesh BAE
  @LBGAML-28221-3 @S126-Olway @LBGAML-28573-3 @DisclosureFilingManualWithHybrid-3
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    Then Verify case status "Reported and Closed"
    And Verify case audit log details post update "<Reason>", "<KeyAction>", "<FolderName>", "<FromStatus>", "<ToStatus>", "<Comment>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search for Alert with Alert ID from JSON folder "<FolderName>"
    Then Verify Alert status in matching Alerts "Linked-Reported"
    When Select Alert ID from search results
    Then Verify Alert audit log details "Linked-Reported"
    And Verify previous and previous previous status from cases table

    Examples: 
      | UserName  | SuccessMessage                         | FolderName   | SARID  | KeyAction                               | Reason                                                          | FromStatus                                  | ToStatus            | Comment                                                                                                             |
      | Techopsuk | CFG-20009 - Workflow action completed. | LBGAML-28573 | 112233 | Customer Management not Reviewed (Auto) | Customer review not completed - referred to other Business Unit | AML Decision Complete - Reported and Closed | Reported and Closed | Customer Management not Reviewed (Auto). The system has automatically moved the Case to Reported and Closed status. |

  #---------------Author Viknesh BAE
  @LBGAML-28221-1 @S126-Olway @LBGAML-28589-1 @DisclosureFilingManualWithHybrid-1
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Link created associated party to case
    And Create disclosure
    Then Verify whether "<KeyAction>" is present
    And Verify the action comment fields "<KeyAction>"
    And Verify the cancel functionality of action comment "<KeyAction>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", "<Category>"
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    When Navigate to disclosure details from Alert details screen
    Then Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    And Validate defence request details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    When Manually submit disclosure "<SuccessMessage>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", "<Category>"
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    And Logout
    Given User logs into Netreveal Application"<UserName2>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder
    And Select case ID from search results
    And Select content disclosures from case details
    And Click Edit button and click Rework button to complete workflow "<SuccessMessage>"
    Then Verify whether "<KeyAction>" is present
    When Click Rework button
    Then Approve disclosure and validate status "<SuccessMessage>"
    When Manually submit disclosure "<SuccessMessage>"
    And Save Alert ID, case ID, disclosure ID, action date in JSON into folder "<FolderName>"
    And Logout

    Examples: 
      | UserName         | UserName2        | Alert_Description | AlertTypeOrSubType | AlertOrgUnit   | RequestDefence | ReportingSortCode | CustomerID | CustomerCategory | Consent | SuccessMessage                         | Group                       | User           | NonGroup                     | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | AssociatedPartySource | AssociatedPartyPEP | AssociatedPartySanctioned | AssociatedPartyOnWatchList | AssociatedPartyBankrupt | KeyAction                                   | Reason                                           | FolderName   | FromStatus             | ToStatus               | Consent | Category      |
      | l1investigatoruk | l2investigatoruk | Test              | AML - Manual SAR   | United Kingdom |                |            111111 | %U%        | Respondent       | Consent | CFG-20009 - Workflow action completed. | GG_NetReveal_UK_Team_Leader | Team Leader UK | GG_NetReveal_FM_UK_Read-Only | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TestAutoRelAlert         | AP                      | Other                   | Trading                   | Manual                | Yes                | No                        | No                         | Yes                     | Customer Decision Complete (All Maintained) | Customer review complete � Maintain Relationship | LBGAML-28589 | Disclosure in Progress | Disclosure in Progress | Consent | Adverse Media |

  #---------------Author Viknesh BAE
  @LBGAML-28221-2 @S126-Olway @LBGAML-28589-2 @DisclosureFilingManualWithHybrid-2
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    And Select content disclosures from case details
    Then Click on Update SAR ID and complete the workflow "<SARID>", "<SuccessMessage>"
    And Verify case status "AML Decision Complete - Reported and Closed: Key Actions"
    And Logout

    Examples: 
      | UserName         | SuccessMessage                         | FolderName   | SARID  |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | LBGAML-28589 | 112233 |

  #---------------Author Viknesh BAE
  @LBGAML-28221-3 @S126-Olway @LBGAML-28589-3 @DisclosureFilingManualWithHybrid-3
  Scenario Outline: Customer Management Not Reviewed Route_l2investigatoruk_Disclosure Filing_Manual_without Hybrid
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    Then Verify case status "Reported and Closed - No Exits: Key Actions"
    And Verify case audit log details post update "<Reason>", "<KeyAction>", "<FolderName>", "<FromStatus>", "<ToStatus>", "<Comment>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search for Alert with Alert ID from JSON folder "<FolderName>"
    Then Verify Alert status in matching Alerts "No Exits"
    When Select Alert ID from search results
    Then Verify Alert audit log details "Linked Reported - No Exits"
    And Verify previous and previous previous status from cases table
    And Logout

    Examples: 
      | UserName         | SuccessMessage                         | FolderName   | SARID  | KeyAction                                          | Reason                                           | FromStatus                                  | ToStatus                       | Comment                                                                                                                                   |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | LBGAML-28589 | 112233 | Customer Decision Complete (All Maintained) (Auto) | Customer review complete � Maintain Relationship | AML Decision Complete - Reported and Closed | Reported and Closed - No Exits | Customer Decision Complete (All Maintained) (Auto). The system has automatically moved the Case to Reported and Closed - No Exits status. |

  #---------------Author Viknesh BAE
  @LBGAML-28221-1 @S126-Olway @LBGAML-28605-1 @DisclosureFilingManualWithHybrid-1
  Scenario Outline: At Least 1 Exit Route_l2investigatoruk_Disclosure Filing_Manual_with Hybrid_Customer Decision Complete (At Least 1 Exit) auto action verification
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Link created associated party to case
    And Create disclosure
    Then Verify whether "<KeyAction>" is present
    And Verify the action comment fields "<KeyAction>"
    And Verify the cancel functionality of action comment "<KeyAction>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", "<Category>"
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    When Navigate to disclosure details from Alert details screen
    Then Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    And Validate defence request details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    When Manually submit disclosure "<SuccessMessage>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", "<Category>"
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    When Save Alert ID, case ID, disclosure ID, action date in JSON into folder "<FolderName>"

    Examples: 
      | UserName         | Alert_Description | AlertTypeOrSubType        | AlertOrgUnit   | RequestDefence | ReportingSortCode | CustomerID | CustomerCategory | Consent | SuccessMessage                         | Group                       | User           | NonGroup                     | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | AssociatedPartySource | AssociatedPartyPEP | AssociatedPartySanctioned | AssociatedPartyOnWatchList | AssociatedPartyBankrupt | KeyAction                                    | Reason                          | FolderName   | FromStatus             | ToStatus               | SARID  | Category      |
      | l2investigatoruk | Test              | AML - Suspicious Activity | United Kingdom |                |            111111 | %U%        | Respondent       | Consent | CFG-20009 - Workflow action completed. | GG_NetReveal_UK_Team_Leader | Team Leader UK | GG_NetReveal_FM_UK_Read-Only | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TestAutoRelAlert         | AP                      | Other                   | Trading                   | Manual                | Yes                | No                        | No                         | Yes                     | Customer Decision Complete (At Least 1 Exit) | Customer review complete � Exit | LBGAML-28605 | Disclosure in Progress | Disclosure in Progress | 112233 | Adverse Media |

  #---------------Author Viknesh BAE
  @LBGAML-28221-2 @S126-Olway @LBGAML-28605-2 @DisclosureFilingManualWithHybrid-2
  Scenario Outline: At Least 1 Exit Route_l2investigatoruk_Disclosure Filing_Manual_with Hybrid_Customer Decision Complete (At Least 1 Exit) auto action verification
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    And Select content disclosures from case details
    Then Click on Update SAR ID and complete the workflow "<SARID>", "<SuccessMessage>"
    And Verify case status "AML Decision Complete - Reported and Closed: Key Actions"

    Examples: 
      | UserName         | SuccessMessage                         | FolderName   | SARID  |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | LBGAML-28605 | 112233 |

  #---------------Author Viknesh BAE
  @LBGAML-28221-3 @S126-Olway @LBGAML-28605-3 @DisclosureFilingManualWithHybrid-3
  Scenario Outline: At Least 1 Exit Route_l2investigatoruk_Disclosure Filing_Manual_with Hybrid_Customer Decision Complete (At Least 1 Exit) auto action verification
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    Then Verify case status "Customer Management Decisioning - Reported Pending Exit: Key Actions"
    And Verify case audit log details post update "<Reason>", "<KeyAction>", "<FolderName>", "<FromStatus>", "<ToStatus>", "<Comment>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search for Alert with Alert ID from JSON folder "<FolderName>"
    Then Verify Alert status in matching Alerts "Linked"
    When Select Alert ID from search results
    Then Verify Alert audit log details "Linked"
    And Verify previous and previous previous status from cases table

    Examples: 
      | UserName         | SuccessMessage                         | FolderName   | SARID  | KeyAction                                           | Reason                          | FromStatus                                  | ToStatus                                                | Comment                                                                                                             |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | LBGAML-28605 | 112233 | Customer Decision Complete (At Least 1 Exit) (Auto) | Customer review complete � Exit | AML Decision Complete - Reported and Closed | Customer Management Decisioning - Reported Pending Exit | Customer Decision Complete (At Least 1 Exit) (Auto). The system has automatically moved the Case to Customer Management Decisioning Reported Pending Exit status. |

  #---------------Author Viknesh BAE
  @LBGAML-28221-1 @S126-Olway @LBGAML-28614-1 @DisclosureFilingManualWithHybrid-1
  Scenario Outline: At Least 1 Exit Route_l1investigatoruk_Disclosure Filing_Manual_with Hybridbasic
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Link created associated party to case
    And Create disclosure
    Then Verify whether "<KeyAction>" is present
    And Verify the action comment fields "<KeyAction>"
    And Verify the cancel functionality of action comment "<KeyAction>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", "<Category>"
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    When Navigate to disclosure details from Alert details screen
    Then Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    And Validate defence request details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    When Manually submit disclosure "<SuccessMessage>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", "<Category>"
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    And Logout
    Given User logs into Netreveal Application"<UserName2>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder
    And Select case ID from search results
    And Select content disclosures from case details
    And Click Edit button and click Rework button to complete workflow "<SuccessMessage>"
    Then Verify whether "<KeyAction>" is present
    When Click Rework button
    Then Approve disclosure and validate status "<SuccessMessage>"
    When Manually submit disclosure "<SuccessMessage>"
    And Save Alert ID, case ID, disclosure ID, action date in JSON into folder "<FolderName>"
    And Logout

    Examples: 
      | UserName         | UserName2        | Alert_Description | AlertTypeOrSubType        | AlertOrgUnit   | RequestDefence | ReportingSortCode | CustomerID | CustomerCategory | Consent | SuccessMessage                         | Group                       | User           | NonGroup                     | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | AssociatedPartySource | AssociatedPartyPEP | AssociatedPartySanctioned | AssociatedPartyOnWatchList | AssociatedPartyBankrupt | KeyAction                                    | Reason                          | FolderName   | FromStatus             | ToStatus               | SARID  | Category      |
      | l1investigatoruk | l2investigatoruk | Test              | AML - Suspicious Activity | United Kingdom |                |            111111 | %U%        | Respondent       | Consent | CFG-20009 - Workflow action completed. | GG_NetReveal_UK_Team_Leader | Team Leader UK | GG_NetReveal_FM_UK_Read-Only | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TestAutoRelAlert         | AP                      | Other                   | Trading                   | Manual                | Yes                | No                        | No                         | Yes                     | Customer Decision Complete (At Least 1 Exit) | Customer review complete � Exit | LBGAML-28614 | Disclosure in Progress | Disclosure in Progress | 112233 | Adverse Media |

  #---------------Author Viknesh BAE
  @LBGAML-28221-2 @S126-Olway @LBGAML-28614-2 @DisclosureFilingManualWithHybrid-2
  Scenario Outline: At Least 1 Exit Route_l1investigatoruk_Disclosure Filing_Manual_with Hybridbasic
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    And Select content disclosures from case details
    Then Click on Update SAR ID and complete the workflow "<SARID>", "<SuccessMessage>"
    And Verify case status "AML Decision Complete - Reported and Closed: Key Actions"

    Examples: 
      | UserName         | SuccessMessage                         | FolderName   | SARID  |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | LBGAML-28614 | 112233 |

  #---------------Author Viknesh BAE
  @LBGAML-28221-3 @S126-Olway @LBGAML-28614-3 @DisclosureFilingManualWithHybrid-3
  Scenario Outline: At Least 1 Exit Route_l1investigatoruk_Disclosure Filing_Manual_with Hybridbasic
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    Then Verify case status "Customer Management Decisioning - Reported Pending Exit: Key Actions"
    And Verify case audit log details post update "<Reason>", "<KeyAction>", "<FolderName>", "<FromStatus>", "<ToStatus>", "<Comment>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search for Alert with Alert ID from JSON folder "<FolderName>"
    Then Verify Alert status in matching Alerts "Linked"
    When Select Alert ID from search results
    Then Verify Alert audit log details "Linked"
    And Verify previous and previous previous status from cases table

    Examples: 
      | UserName         | SuccessMessage                         | FolderName   | SARID  | KeyAction                                           | Reason                          | FromStatus                                  | ToStatus                                                | Comment                                                                                                             |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | LBGAML-28614 | 112233 | Customer Decision Complete (At Least 1 Exit) (Auto) | Customer review complete � Exit | AML Decision Complete - Reported and Closed | Customer Management Decisioning - Reported Pending Exit | Customer Decision Complete (At Least 1 Exit) (Auto). The system has automatically moved the Case to Customer Management Decisioning Reported Pending Exit status. |

  #---------------Author Viknesh BAE
  @LBGAML-28223-1 @S126-Olway @LBGAML-28594-1 @DisclosureFilingAutoWithHybrid-1
  Scenario Outline: All Maintained Route_l2investigatorplusl2cb_Disclosure Filing_Auto_with Hybrid Basic_4
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Link created associated party to case
    And Create disclosure
    Then Verify whether "<KeyAction>" is present
    And Verify the action comment fields "<KeyAction>"
    And Verify the cancel functionality of action comment "<KeyAction>"
    When Fill mandatory action comment fields and click on save "<Reason>", "<KeyAction>", "<Category>"
    Then Verify case audit log details "<Reason>", "<KeyAction>", "<FromStatus>", "<ToStatus>"
    And Verify whether Alert status is displayed as linked
    When Navigate to disclosure details from Alert details screen
    Then Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    And Validate defence request details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    When Manually submit disclosure "<SuccessMessage>"
    When Save Alert ID, case ID, disclosure ID, action date in JSON into folder "<FolderName>"
    And Logout

    Examples: 
      | UserName               | Alert_Description | AlertTypeOrSubType          | AlertOrgUnit   | RequestDefence | ReportingSortCode | CustomerID | CustomerCategory | Consent | SuccessMessage                         | Group                       | User           | NonGroup                     | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | AssociatedPartySource | AssociatedPartyPEP | AssociatedPartySanctioned | AssociatedPartyOnWatchList | AssociatedPartyBankrupt | KeyAction                                   | Reason                                           | FolderName   | FromStatus             | ToStatus               | Consent | Category      |
      | l2investigatorplusl2cb | Test              | AML - Correspondent Banking | United Kingdom |                |            111111 | %U%        | Respondent       | Consent | CFG-20009 - Workflow action completed. | GG_NetReveal_UK_Team_Leader | Team Leader UK | GG_NetReveal_FM_UK_Read-Only | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TestAutoRelAlert         | AP                      | Other                   | Trading                   | Manual                | Yes                | No                        | No                         | Yes                     | Customer Decision Complete (All Maintained) | Customer review complete � Maintain Relationship | LBGAML-28594 | Disclosure in Progress | Disclosure in Progress | Consent | Adverse Media |

  #---------------Author Viknesh BAE
  @LBGAML-28223-2 @S126-Olway @LBGAML-28594-2 @DisclosureFilingAutoWithHybrid-2
  Scenario Outline: All Maintained Route_l2investigatorplusl2cb_Disclosure Filing_Auto_with Hybrid Basic_4
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    And Verify case status "AML Decision Complete - Reported and Closed: Key Actions"
    And Logout

    Examples: 
      | UserName               | SuccessMessage                         | FolderName   | SARID  |
      | l2investigatorplusl2cb | CFG-20009 - Workflow action completed. | LBGAML-28594 | 112233 |

  #---------------Author Viknesh BAE
  @LBGAML-28223-3 @S126-Olway @LBGAML-28594-3 @DisclosureFilingAutoWithHybrid-3
  Scenario Outline: All Maintained Route_l2investigatorplusl2cb_Disclosure Filing_Auto_with Hybrid Basic_4
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    Then Verify case status "Reported and Closed - No Exits: Key Actions"
    And Verify case audit log details post update "<Reason>", "<KeyAction>", "<FolderName>", "<FromStatus>", "<ToStatus>", "<Comment>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search for Alert with Alert ID from JSON folder "<FolderName>"
    Then Verify Alert status in matching Alerts "Linked Reported - No Exits"
    When Select Alert ID from search results
    Then Verify Alert audit log details "Linked Reported - No Exits"
    And Verify previous and previous previous status from cases table
    And Logout

    Examples: 
      | UserName               | SuccessMessage                         | FolderName   | SARID  | KeyAction                                          | Reason                                           | FromStatus                                  | ToStatus                       | Comment                                                                                                                                   |
      | l2investigatorplusl2cb | CFG-20009 - Workflow action completed. | LBGAML-28594 | 112233 | Customer Decision Complete (All Maintained) (Auto) | Customer review complete � Maintain Relationship | AML Decision Complete - Reported and Closed | Reported and Closed - No Exits | Customer Decision Complete (All Maintained) (Auto). The system has automatically moved the Case to Reported and Closed - No Exits status. |

  #---------------Author Viknesh BAE
  @LBGAML-28223-1 @S126-Olway @LBGAML-28580-1 @DisclosureFilingAutoWithHybrid-1
  Scenario Outline: Manage Customer(s) Route_l2investigatoruk_Disclosure Filing_Auto_with Hybrid Basic
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Link created associated party to case
    And Create disclosure
    Then Verify whether "<KeyAction>" is not displayed
    And Verify whether Alert status is displayed as linked
    When Navigate to disclosure details from Alert details screen
    Then Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    And Validate defence request details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    When Manually submit disclosure "<SuccessMessage>"
    When Save Alert ID, case ID, disclosure ID, action date in JSON into folder "<FolderName>"
    And Logout

    Examples: 
      | UserName         | Alert_Description | AlertTypeOrSubType      | AlertOrgUnit   | RequestDefence | ReportingSortCode | CustomerID | CustomerCategory | Consent | SuccessMessage                         | Group                       | User           | NonGroup                     | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | AssociatedPartySource | AssociatedPartyPEP | AssociatedPartySanctioned | AssociatedPartyOnWatchList | AssociatedPartyBankrupt | KeyAction          | Reason                                           | FolderName   | FromStatus             | ToStatus               | Consent | Category      |
      | l2investigatoruk | Test              | AML - Financial Markets | United Kingdom |                |            111111 | %U%        | Respondent       | Consent | CFG-20009 - Workflow action completed. | GG_NetReveal_UK_Team_Leader | Team Leader UK | GG_NetReveal_FM_UK_Read-Only | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TestAutoRelAlert         | AP                      | Other                   | Trading                   | Manual                | Yes                | No                        | No                         | Yes                     | Manage Customer(s) | Customer review complete � Maintain Relationship | LBGAML-28580 | Disclosure in Progress | Disclosure in Progress | Consent | Adverse Media |

  #---------------Author Viknesh BAE
  @LBGAML-28223-2 @S126-Olway @LBGAML-28580-2 @DisclosureFilingAutoWithHybrid-2
  Scenario Outline: All Maintained Route_l2investigatorplusl2cb_Disclosure Filing_Auto_with Hybrid Basic_4
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    And Verify case status "AML Decision Complete - Reported and Closed: Key Actions"
    And Logout

    Examples: 
      | UserName         | SuccessMessage                         | FolderName   | SARID  |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | LBGAML-28580 | 112233 |

  #---------------Author Viknesh BAE
  @LBGAML-28223-3 @S126-Olway @LBGAML-28580-3 @DisclosureFilingAutoWithHybrid-3
  Scenario Outline: All Maintained Route_l2investigatorplusl2cb_Disclosure Filing_Auto_with Hybrid Basic_4
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    Then Verify case status "AML Decision Complete - Reported and Closed: Key Actions"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search for Alert with Alert ID from JSON folder "<FolderName>"
    And Select Alert ID from search results
    And Verify whether Alert status is displayed as linked
    And Logout

    Examples: 
      | UserName         | SuccessMessage                         | FolderName   | SARID  | KeyAction                                          | Reason                                           | FromStatus                                  | ToStatus                       | Comment                                                                                                                                   |
      | l2investigatoruk | CFG-20009 - Workflow action completed. | LBGAML-28580 | 112233 | Customer Decision Complete (All Maintained) (Auto) | Customer review complete � Maintain Relationship | AML Decision Complete - Reported and Closed | Reported and Closed - No Exits | Customer Decision Complete (All Maintained) (Auto). The system has automatically moved the Case to Reported and Closed - No Exits status. |

  #---------------Author Viknesh BAE
  @LBGAML-28223-1 @S126-Olway @LBGAML-28583-1 @DisclosureFilingAutoWithHybrid-1
  Scenario Outline: Manage Customer(s) Route_l2investigatorplusl2cb_Disclosure Filing_Auto_with Hybrid Basic
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When ToBeInvestigated
    And Link to new case "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Create personal associated party "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<AssociatedPartyCategory>","<AssociatedPartyOccupation>"
    And Link created associated party to case
    And Create disclosure
    Then Verify whether "<KeyAction>" is not displayed
    And Verify whether Alert status is displayed as linked
    When Navigate to disclosure details from Alert details screen
    Then Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    And Validate defence request details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    When Manually submit disclosure "<SuccessMessage>"
    When Save Alert ID, case ID, disclosure ID, action date in JSON into folder "<FolderName>"
    And Logout

    Examples: 
      | UserName               | Alert_Description | AlertTypeOrSubType          | AlertOrgUnit   | RequestDefence | ReportingSortCode | CustomerID | CustomerCategory | Consent | SuccessMessage                         | Group                       | User           | NonGroup                     | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType               | SuccessMessage                         | AssociatedPartyFirstName | AssociatedPartyLastName | AssociatedPartyCategory | AssociatedPartyOccupation | AssociatedPartySource | AssociatedPartyPEP | AssociatedPartySanctioned | AssociatedPartyOnWatchList | AssociatedPartyBankrupt | KeyAction          | Reason                                           | FolderName   | FromStatus             | ToStatus               | Consent | Category      |
      | l2investigatorplusl2cb | Test              | AML - Correspondent Banking | United Kingdom |                |            111111 | %U%        | Respondent       | Consent | CFG-20009 - Workflow action completed. | GG_NetReveal_UK_Team_Leader | Team Leader UK | GG_NetReveal_FM_UK_Read-Only | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Suspicious Activity | CFG-20009 - Workflow action completed. | TestAutoRelAlert         | AP                      | Other                   | Trading                   | Manual                | Yes                | No                        | No                         | Yes                     | Manage Customer(s) | Customer review complete � Maintain Relationship | LBGAML-28583 | Disclosure in Progress | Disclosure in Progress | Consent | Adverse Media |

  #---------------Author Viknesh BAE
  @LBGAML-28223-2 @S126-Olway @LBGAML-28583-2 @DisclosureFilingAutoWithHybrid-2
  Scenario Outline: Manage Customer(s) Route_l2investigatorplusl2cb_Disclosure Filing_Auto_with Hybrid Basic
		Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    And Verify case status "AML Decision Complete - Reported and Closed: Key Actions"
    And Logout

    Examples: 
      | UserName               | SuccessMessage                         | FolderName   | SARID  |
      | l2investigatorplusl2cb | CFG-20009 - Workflow action completed. | LBGAML-28583 | 112233 |

  #---------------Author Viknesh BAE
  @LBGAML-28223-3 @S126-Olway @LBGAML-28583-3 @DisclosureFilingAutoWithHybrid-3
  Scenario Outline: Manage Customer(s) Route_l2investigatorplusl2cb_Disclosure Filing_Auto_with Hybrid Basic
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to group work -> all cases
    And Search for the case with Case ID from JSON folder "<FolderName>"
    And Select case ID from search results
    Then Verify case status "AML Decision Complete - Reported and Closed: Key Actions"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search for Alert with Alert ID from JSON folder "<FolderName>"
    And Select Alert ID from search results
    And Verify whether Alert status is displayed as linked
    And Logout

    Examples: 
      | UserName               | SuccessMessage                         | FolderName   | SARID  | KeyAction                                          | Reason                                           | FromStatus                                  | ToStatus                       | Comment                                                                                                                                   |
      | l2investigatorplusl2cb | CFG-20009 - Workflow action completed. | LBGAML-28583 | 112233 | Customer Decision Complete (All Maintained) (Auto) | Customer review complete � Maintain Relationship | AML Decision Complete - Reported and Closed | Reported and Closed - No Exits | Customer Decision Complete (All Maintained) (Auto). The system has automatically moved the Case to Reported and Closed - No Exits status. |
