Feature: Validate the navigations of Netreveal application

  @TMENDURE-12913 @Regression
  Scenario Outline: TC17_Verify Consent User is able to update an Alert of type AML - Suspicious Activity from Consent to Consent-Pre Event when Alert Status=New
    Given User logs into Netreveal Application PP Consent L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>" 
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Reason              | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | Consent |
      | 24/05/2022     | AML - Suspicious Activity |             | Active         | New         | Consent - Pre Event | Test              | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | Consent |

  @TMENDURE-12914 @Regression
  Scenario Outline: TC18_Verify Consent User is able to update an Alert of type AML - Suspicious Activity from Consent to Not a Consent when Alert Status=New
    Given User logs into Netreveal Application PP Consent L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Reason        | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | Consent |
      | 24/05/2022     | AML - Suspicious Activity |             | Active         | New         | Not a Consent | Test              | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | Consent |

  @TMENDURE-12915 @Regression
  Scenario Outline: TC19_Verify Consent User is able to update an Alert of type AML - Suspicious Activity from Consent-Pre Event to Not a Consent when Alert Status=New
    Given User logs into Netreveal Application PP Consent L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Reason        | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | Consent             |
      | 24/05/2022     | AML - Suspicious Activity |             | Active         | New         | Not a Consent | Test              | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | Consent - Pre Event |

  @TMENDURE-12916 @Regression
  Scenario Outline: TC20_Verify Consent User is able to update an Alert of type AML - Suspicious Activity from Consent-Pre Event to Consent when Alert Status=New
    Given User logs into Netreveal Application PP Consent L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Reason  | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | Consent             |
      | 24/05/2022     | AML - Suspicious Activity |             | Active         | New         | Consent | Test              | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | Consent - Pre Event |

  @TMENDURE-12917 @Regression
  Scenario Outline: TC21_Verify Consent User is able to update an Alert of type AML - Manual SAR from Consent to Consent-Pre Event when Alert Status=New
    Given User logs into Netreveal Application PP Consent L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Reason              | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | Consent |
      | 24/05/2022     | AML - Manual SAR   |             | Active         | New         | Consent - Pre Event | Test              | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | Consent |

  @TMENDURE-12918 @Regression
  Scenario Outline: TC22_Verify Consent User is able to update an Alert of type AML - Manual SAR from Consent to Not a Consent when Alert Status=New
    Given User logs into Netreveal Application PP Consent L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>" 
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Reason        | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | Consent |
      | 24/05/2022     | AML - Manual SAR   |             | Active         | New         | Not a Consent | Test              | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | Consent |

  @TMENDURE-12919 @Regression
  Scenario Outline: TC23_Verify Consent User is able to update an Alert of type AML - Manual SAR from Consent-Pre Event to Not a Consent when Alert Status=New
    Given User logs into Netreveal Application PP Consent L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"  
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Reason        | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | Consent             |
      | 24/05/2022     | AML - Manual SAR   |             | Active         | New         | Not a Consent | Test              | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | Consent - Pre Event |

  @TMENDURE-12920 @Regression
  Scenario Outline: TC24_Verify Consent User is able to update an Alert of type AML - Manual SAR from Consent-Pre Event to Consent when Alert Status=New
    Given User logs into Netreveal Application PP Consent L1UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Reason  | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | Consent             |
      | 24/05/2022     | AML - Manual SAR   |             | Active         | New         | Consent | Test              | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | Consent - Pre Event |

  @TMENDURE-12921 @Regression
  Scenario Outline: TC25_Verify Consent User is able to update an Alert of type  AML - Suspicious Activity from Not a Consent to Consent when Alert Status=New
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Reason              | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | Consent |
      | 24/05/2022     | AML - Suspicious Activity |             | Active         | New         | Consent - Pre Event | Test              | United Kingdom |            111111 | CFG-20009 - Workflow action completed. |         |

  @TMENDURE-12922 @Regression
  Scenario Outline: TC26_Verify Consent User is able to update an Alert of type  AML - Suspicious Activity from Not a Consent to Consent- Pre Event when Alert Status=New
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Reason  | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | Consent |
      | 24/05/2022     | AML - Suspicious Activity |             | Active         | New         | Consent | Test              | United Kingdom |            111111 | CFG-20009 - Workflow action completed. |         |

  @TMENDURE-12923 @Regression
  Scenario Outline: TC27_Verify Consent User is able to update an Alert of type  AML - Manual SAR from Not a Consent to Consent when Alert Status=New
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"    
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Reason  | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | Consent |
      | 24/05/2022     | AML - Manual SAR   |             | Active         | New         | Consent | Test              | United Kingdom |            111111 | CFG-20009 - Workflow action completed. |         |

  @TMENDURE-12924 @Regression
  Scenario Outline: TC28_Verify Consent User is able to update an Alert of type  AML - Manual SAR from Not a Consent to Consent-Pre Event when Alert Status=New
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Reason              | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | Consent |
      | 24/05/2022     | AML - Manual SAR   |             | Active         | New         | Consent - Pre Event | Test              | United Kingdom |            111111 | CFG-20009 - Workflow action completed. |         |

  @TMENDURE-12925 @Regression
  Scenario Outline: TC29_Verify Consent User is able to update an Alert of type AML - Suspicious Activity from Consent to Consent-Pre Event when Alert Status=Triage
    Given User logs into Netreveal Application"<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    When Click key action "<AlertKeyAction>"
    And Select group and matching user "<Group>","<MatchingUser>"
    And Logout
    Given User logs into Netreveal Application"<UserName2>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID, CaseID and Alert type "<AlertTypeOrSubType>"
    And Search Alert by Alert ID ""
    And Open Alert
    And Click key action "Close as Non Suspicious"
    And Fill mandatory action comment fields and click on save "Already Investigated", "Close as Non Suspicious", ""
    And Navigate to Alert details
    And Logout
    Given User logs into Netreveal Application"<UserName3>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID, CaseID and Alert type "<AlertTypeOrSubType>"
    And Search Alert by Alert ID ""
    And Open Alert
    And Click key action "QA Review"
    And Fill mandatory action comment fields and click on save "Selected for QA Review", "QA Review", ""
    And Navigate to Alert details
    Then Verify whether "Alert QA: Key Actions" is present
    And Verify whether "Close" is present
    When Click key action "Reopen"
    And Fill mandatory action comment fields and click on save "Additional Information Received", "Reopen", ""
    Then Verify whether "Triage: Key Actions" is present
    And Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID ""
    And Open Alert    
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Reason              | Alert_Description | AlertOrgUnit   | ReportingSortCode | SuccessMessage                         | Consent | UserName         | UserName2    | UserName3 | UserName4        | AlertKeyAction | Group                       | MatchingUser   | KeyAction                    |
      | 26/05/2022     | AML - Suspicious Activity |             | Active         | Triage      | Consent - Pre Event | Test              | United Kingdom |            111111 | CFG-20009 - Workflow action completed. | Consent | l1investigatoruk | teamleaderuk | qauk      | l2investigatoruk | Request Close  | GG_NetReveal_UK_Team_Leader | Team Leader UK | Close Requested: Key Actions |

  @TMENDURE-12926
  Scenario Outline: TC30_Verify Consent User is able to update an Alert of type AML - Suspicious Activity from Consent to Not a Consent when Alert Status=Triage
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Reason        |
      | 26/05/2022     | AML - Suspicious Activity |             | Active         | Triage      | Not a Consent |

  @TMENDURE-12927
  Scenario Outline: TC31_Verify Consent User is able to update an Alert of type AML - Suspicious Activity from Consent-Pre Event to Not a Consent when Alert Status=Triage
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Reason        |
      | 26/05/2022     | AML - Suspicious Activity |             | Active         | Triage      | Not a Consent |

  @TMENDURE-12928
  Scenario Outline: TC32_Verify Consent User is able to update an Alert of type AML - Suspicious Activity from Consent-Pre Event to Consent when Alert Status=Triage
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Update consent "<Reason>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Reason  |
      | 26/05/2022     | AML - Suspicious Activity |             | Active         | Triage      | Consent |

  @TMENDURE-12929
  Scenario Outline: TC33_Verify Consent User is able to update an Alert of type AML - Manual SAR from Consent to Consent-Pre Event when Alert Status=Triage
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Reason              |
      | 26/04/2022     | AML - Manual SAR   |             | Active         | Triage      | Consent - Pre Event |

  @TMENDURE-12930
  Scenario Outline: TC34_Verify Consent User is able to update an Alert of type AML - Manual SAR from Consent to Not a Consent when Alert Status=Triage
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Reason        |
      | 26/04/2022     | AML - Manual SAR   |             | Active         | Triage      | Not a Consent |

  @TMENDURE-12931
  Scenario Outline: TC35-Verify Consent User is able to update an Alert of type AML - Manual SAR from Consent-Pre Event to Not a Consent when Alert Status=Triage
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Reason        |
      | 26/04/2021     | AML - Manual SAR   |             | Active         | Triage      | Not a Consent |

  @TMENDURE-12932
  Scenario Outline: TC36_Verify Consent User is able to update an Alert of type AML - Manual SAR from Consent-Pre Event to Consent when Alert Status=Triage
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Reason  |
      | 26/04/2021     | AML - Manual SAR   |             | Active         | Triage      | Consent |

  @TMENDURE-12933
  Scenario Outline: TC37_Verify Consent User is able to update an Alert of type  AML - Suspicious Activity from Not a Consent to Consent when Alert Status=Triage
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Reason  |
      | 26/05/2022     | AML - Suspicious Activity |             | Active         | Triage      | Consent |

  @TMENDURE-12934
  Scenario Outline: TC38_Verify Consent User is able to update an Alert of type  AML - Suspicious Activity from Not a Consent to Consent- Pre Event when Alert Status=Triage
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Reason              |
      | 26/05/2022     | AML - Suspicious Activity |             | Active         | Triage      | Consent - Pre Event |

  @TMENDURE-12935
  Scenario Outline: TC39_Verify Consent User is able to update an Alert of type  AML - Manual SAR from Not a Consent to Consent when Alert Status=Triage
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Reason  |
      | 26/05/2022     | AML - Manual SAR   |             | Active         | Triage      | Consent |

  @TMENDURE-12936
  Scenario Outline: TC40_Verify Consent User is able to update an Alert of type  AML - Manual SAR from Not a Consent to Consent-Pre Event when Alert Status=Triage
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Reason              |
      | 26/05/2022     | AML - Manual SAR   |             | Active         | Triage      | Consent - Pre Event |

  @TMENDURE-12937
  Scenario Outline: TC41-Verify Consent User is able to update an Alert of type AML - Suspicious Activity from Consent to Consent-Pre Event when Alert Status=To Be Investigated
    Given User logs into Netreveal Application PP Consent TMUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | Reason              |
      | 26/05/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | Consent - Pre Event |

  @TMENDURE-12938
  Scenario Outline: TC42-Verify Consent User is able to update an Alert of type AML - Suspicious Activity from Consent to Not a Consent when Alert Status=To Be Investigated
    Given User logs into Netreveal Application PP Consent TMUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | Reason        |
      | 26/05/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | Not a Consent |

  @TMENDURE-12939
  Scenario Outline: TC43-Verify Consent User is able to update an Alert of type AML - Suspicious Activity from Consent-Pre Event to Not a Consent when Alert Status=To Be Investigated
    Given User logs into Netreveal Application PP Consent TMUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | Reason        |
      | 26/05/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | Not a Consent |

  @TMENDURE-12940
  Scenario Outline: TC44-Verify Consent User is able to update an Alert of type AML - Suspicious Activity from Consent-Pre Event to Consent when Alert Status=To Be Investigated
    Given User logs into Netreveal Application PP Consent TMUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | Reason  |
      | 26/05/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | Consent |

  @TMENDURE-12941
  Scenario Outline: TC45-Verify Consent User is able to update an Alert of type AML - Manual SAR from Consent to Consent-Pre Event when Alert Status=To Be Investigated
    Given User logs into Netreveal Application PP Consent TMUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus        | Reason              |
      | 26/05/2022     | AML - Manual SAR   |             | Active         | To Be Investigated | Consent - Pre Event |

  @TMENDURE-12942
  Scenario Outline: TC46_Verify Consent User is able to update an Alert of type AML - Manual SAR from Consent to Not a Consent when Alert Status=To Be Investigated
    Given User logs into Netreveal Application PP Consent TMUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus        | Reason        |
      | 26/05/2022     | AML - Manual SAR   |             | Active         | To Be Investigated | Not a Consent |

  @TMENDURE-12943
  Scenario Outline: TC47_Verify Consent User is able to update an Alert of type AML - Manual SAR from Consent-Pre Event to Not a Consent when Alert Status=To Be Investigated
    Given User logs into Netreveal Application PP Consent TMUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus        | Reason        |
      | 26/05/2022     | AML - Manual SAR   |             | Active         | To Be Investigated | Not a Consent |

  @TMENDURE-12944
  Scenario Outline: TC048_Verify Consent User is able to update an Alert of type AML - Manual SAR from Consent-Pre Event to Consent when Alert Status=To Be Investigated
    Given User logs into Netreveal Application PP Consent TMUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus        | Reason  |
      | 26/05/2022     | AML - Manual SAR   |             | Active         | To Be Investigated | Consent |

  ##-------->Tmw
  @TMENDURE-12945
  Scenario Outline: TC049_Verify Consent User is able to update an Alert of type  AML - Suspicious Activity from Not a Consent to Consent when Alert Status=To Be Investigated
    Given User logs into Netreveal Application PP Consent TMUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | Reason  |
      | 31/05/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | Consent |

  @TMENDURE-12946
  Scenario Outline: TC050_Verify Consent User is able to update an Alert of type  AML - Suspicious Activity from Not a Consent to Consent- Pre Event when Alert Status=To Be Investigated
    Given User logs into Netreveal Application PP Consent TMUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | Reason              |
      | 31/05/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | Consent - Pre Event |

  @TMENDURE-12947 @Regression
  Scenario Outline: TC051_Verify Consent User is able to update an Alert of type AML - Manual SAR from Not a Consent to Consent when Alert Status=To Be Investigated
    Given User logs into Netreveal Application PP Consent TMUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> consent Alerts dashboard
    And Verify consent Alert dashboard
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus        | Reason  |
      | 31/05/2022     | AML - Manual SAR   |             | Active         | To Be Investigated | Consent |

  #########################
  @TMENDURE-16790
  Scenario Outline: TC01_Add note to Non-consent Inactive Cases for QA user
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active   | AddNoteText | Action   |
      | 27/05/2022     | AML - Manual SAR |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16789
  Scenario Outline: TC54-Add note to Non-consent Inactive Cases for TechOps user
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType               | CaseStatus | Active   | AddNoteText | Action   |
      | 27/05/2022     | AML - Suspicious Activity |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16788
  Scenario Outline: TC53-TMENDURE-16450-Add note to Non-consent Inactive Cases for TM user
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active   | AddNoteText | Action   |
      | 27/05/2022     | AML - Manual SAR |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16787
  Scenario Outline: TC52-TMENDURE-16450-Add note to Non-consent Inactive Cases for TL user
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType               | CaseStatus | Active   | AddNoteText | Action   |
      | 27/05/2022     | AML - Suspicious Activity |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16786
  Scenario Outline: TC51-TMENDURE-16450-Add note to Non-consent Inactive Cases for L2 user
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active   | AddNoteText | Action   |
      | 27/05/2022     | AML - Manual SAR |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16785
  Scenario Outline: TC50-TMENDURE-16450-Add note to Non-consent Inactive Cases for L1 user
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType               | CaseStatus | Active   | AddNoteText | Action   |
      | 27/05/2022     | AML - Suspicious Activity |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16783
  Scenario Outline: TC48-TMENDURE-16450-Add note to Non-consent Active Cases for QA user
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | AddNoteText | Action   |
      | 27/05/2022     | AML - Manual SAR |            | Active | Adding Note | Add Note |

  @TMENDURE-16782
  Scenario Outline: TC54-Add note to Non-consent Inactive Cases for TechOps user
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType               | CaseStatus | Active | AddNoteText | Action   |
      | 27/05/2022     | AML - Suspicious Activity |            | Active | Adding Note | Add Note |

  @TMENDURE-16781
  Scenario Outline: TC53-TMENDURE-16450-Add note to Non-consent Inactive Cases for TM user
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | AddNoteText | Action   |
      | 27/05/2022     | AML - Manual SAR |            | Active | Adding Note | Add Note |

  @TMENDURE-16780
  Scenario Outline: TC52-TMENDURE-16450-Add note to Non-consent Inactive Cases for TL user
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType               | CaseStatus | Active | AddNoteText | Action   |
      | 27/05/2022     | AML - Suspicious Activity |            | Active | Adding Note | Add Note |

  @TMENDURE-16779
  Scenario Outline: TC51-TMENDURE-16450-Add note to Non-consent Inactive Cases for L2 user
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | AddNoteText | Action   |
      | 27/05/2022     | AML - Manual SAR |            | Active | Adding Note | Add Note |

  @TMENDURE-16778
  Scenario Outline: TC50-TMENDURE-16450-Add note to Non-consent Inactive Cases for L1 user
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType               | CaseStatus | Active | AddNoteText | Action   |
      | 27/05/2022     | AML - Suspicious Activity |            | Active | Adding Note | Add Note |

  @TMENDURE-16776
  Scenario Outline: TC41-TMENDURE-16450-Add note to Non-consent Inactive Alert for QA user
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 27/05/2022     | AML - Manual SAR   |             | Inactive       |             | Add Note |

  @TMENDURE-16775
  Scenario Outline: TC40-TMENDURE-16450-Add note to Non-consent Inactive Alert for TechOps user
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 27/05/2022     | AML - Suspicious Activity |             | Inactive       |             | Add Note |

  @TMENDURE-16774
  Scenario Outline: TC39-TMENDURE-16450-Add note to Non-consent Inactive Alert for TM user
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 27/05/2022     | AML - Manual SAR   |             | Inactive       |             | Add Note |

  @TMENDURE-16773
  Scenario Outline: TC38-TMENDURE-16450-Add note to Non-consent Inactive Alert for TL user
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 27/05/2022     | AML - Suspicious Activity |             | Inactive       |             | Add Note |

  @TMENDURE-16772
  Scenario Outline: TC37-TMENDURE-16450-Add note to Non-consent Inactive Alert for L2 user
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 27/05/2022     | AML - Suspicious Activity |             | Inactive       |             | Add Note |

  @TMENDURE-16771
  Scenario Outline: TC36-TMENDURE-16450-Add note to Non-consent Inactive Alert for L1 user
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 27/05/2022     | AML - Manual SAR   |             | Inactive       |             | Add Note |

  @TMENDURE-16769
  Scenario Outline: TC34-TMENDURE-16450-Add note to Non-consent Active Alert for QA user
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 27/05/2022     | AML - Suspicious Activity |             | Active         |             | Add Note |

  @TMENDURE-16768
  Scenario Outline: TC33-TMENDURE-16450-Add note to Non-consent Active Alert for TechOps user
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 27/05/2022     | AML - Manual SAR   |             | Active         |             | Add Note |

  @TMENDURE-16767
  Scenario Outline: TC32-TMENDURE-16450-Add note to Non-consent Active Alert for TM user
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 27/05/2022     | AML - Suspicious Activity |             | Active         |             | Add Note |

  @TMENDURE-16766
  Scenario Outline: TC31-TMENDURE-16450-Add note to Non-consent Active Alert for TL user
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 27/05/2022     | AML - Manual SAR   |             | Active         |             | Add Note |

  @TMENDURE-16765
  Scenario Outline: TC30-TMENDURE-16450-Add note to Non-consent Active Alert for L2 user
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 27/05/2022     | AML - Suspicious Activity |             | Active         |             | Add Note |

  @TMENDURE-16764
  Scenario Outline: TC29-TMENDURE-16450-Add note to Non-consent Active Alert for L1 user
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 27/05/2022     | AML - Manual SAR   |             | Active         |             | Add Note |

  @TMENDURE-16762
  Scenario Outline: TC27-TMENDURE-16450-Add note to Consent Inactive Cases for QA user
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType               | CaseStatus | Active   | AddNoteText | Action   |
      | 27/05/2022     | AML - Suspicious Activity |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16761
  Scenario Outline: TC26-TMENDURE-16450-Add note to Consent-pre Event Inactive Cases for TechOps user
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent pre event
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active   | AddNoteText | Action   |
      | 30/05/2022     | AML - Manual SAR |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16760
  Scenario Outline: TC25-TMENDURE-16450-Add note to Consent Inactive Cases for TM user
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType               | CaseStatus | Active   | AddNoteText | Action   |
      | 27/05/2022     | AML - Suspicious Activity |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16759
  Scenario Outline: TC24-TMENDURE-16450-Add note to Consent Inactive Cases for TL user
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent pre event
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active   | AddNoteText | Action   |
      | 30/05/2022     | AML - Manual SAR |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16758
  Scenario Outline: TC23-TMENDURE-16450-Add note to Consent Inactive Cases for L2 user
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType               | CaseStatus | Active   | AddNoteText | Action   |
      | 27/05/2022     | AML - Suspicious Activity |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16757
  Scenario Outline: TC22-TMENDURE-16450-Add note to Consent Inactive Cases for L1 user
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent pre event
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active   | AddNoteText | Action   |
      | 30/05/2022     | AML - Manual SAR |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16755
  Scenario Outline: TC20-TMENDURE-16450-Add note to Consent Active Cases for QA user
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType               | CaseStatus | Active | AddNoteText | Action   |
      | 27/05/2022     | AML - Suspicious Activity |            | Active | Adding Note | Add Note |

  @TMENDURE-16754
  Scenario Outline: TC19-TMENDURE-16450-Add note to Consent Active Cases for TechOps user
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent pre event
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | AddNoteText | Action   |
      | 30/05/2022     | AML - Manual SAR |            | Active | Adding Note | Add Note |

  @TMENDURE-16753
  Scenario Outline: TC18-TMENDURE-16450-Add note to Consent Active Cases for TM user
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType               | CaseStatus | Active | AddNoteText | Action   |
      | 27/05/2022     | AML - Suspicious Activity |            | Active | Adding Note | Add Note |

  @TMENDURE-16752
  Scenario Outline: TC17-TMENDURE-16450-Add note to Consent Active Cases for TL user
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent pre event
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | AddNoteText | Action   |
      | 30/05/2022     | AML - Manual SAR |            | Active | Adding Note | Add Note |

  @TMENDURE-16751
  Scenario Outline: TC16-TMENDURE-16450-Add note to Consent Active Cases for L2 user
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType               | CaseStatus | Active | AddNoteText | Action   |
      | 27/05/2022     | AML - Suspicious Activity |            | Active | Adding Note | Add Note |

  @TMENDURE-16750
  Scenario Outline: TC15-TMENDURE-16450-Add note to Consent Active Cases for L1 user
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent pre event
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | AddNoteText | Action   |
      | 30/05/2022     | AML - Manual SAR |            | Active | Adding Note | Add Note |

  @TMENDURE-16748
  Scenario Outline: TC13-TMENDURE-16450-Add note to Consent Inactive Alert for QA user
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Suspicious Activity |             | Inactive       |             | Add Note |

  @TMENDURE-16747
  Scenario Outline: TC12-TMENDURE-16450-Add note to Consent Inactive Alert for TechOps user
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Manual SAR   |             | Inactive       |             | Add Note |

  @TMENDURE-16746
  Scenario Outline: TC11-TMENDURE-16450-Add note to Consent Inactive Alert for TM user
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Suspicious Activity |             | Inactive       |             | Add Note |

  @TMENDURE-16745
  Scenario Outline: TC10-TMENDURE-16450-Add note to Consent Inactive Alert for TL user
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Manual SAR   |             | Inactive       |             | Add Note |

  @TMENDURE-16744
  Scenario Outline: TC09-TMENDURE-16450-Add note to Consent Inactive Alert for L2 user
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Suspicious Activity |             | Inactive       |             | Add Note |

  @TMENDURE-16743
  Scenario Outline: TC08-TMENDURE-16450-Add note to Consent Inactive Alert for L1 user
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Manual SAR   |             | Inactive       |             | Add Note |

  @TMENDURE-16741
  Scenario Outline: TC06-TMENDURE-16450-Add note to Consent Active Alert for QA user
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Suspicious Activity |             | Active         |             | Add Note |

  @TMENDURE-16740
  Scenario Outline: TC05-TMENDURE-16450-Add note to Consent Active Alert for TechOps user
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Manual SAR   |             | Active         |             | Add Note |

  @TMENDURE-16739
  Scenario Outline: TC04-TMENDURE-16450-Add note to Consent Active Alert for TM user
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Suspicious Activity |             | Active         |             | Add Note |

  @TMENDURE-16738
  Scenario Outline: TC03-TMENDURE-16450-Add note to Consent Active Alert for TL user
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Manual SAR   |             | Active         |             | Add Note |

  @TMENDURE-16737
  Scenario Outline: TC02-TMENDURE-16450-Add note to Consent Active Alert for L2 user
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Suspicious Activity |             | Active         |             | Add Note |

  @TMENDURE-16736
  Scenario Outline: TC01-TMENDURE-16450-Add note to Consent Active Alert for L1 user
    Given User logs into Netreveal Application PP L1UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Manual SAR   |             | Active         |             | Add Note |

  #-->1
  #####################
  @TMENDURE-16169
  Scenario Outline: TC50-TMENDURE-15118-QA user with Case status Order Received-Reported and Closed add document
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add document to case
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus                           | Active   | Action       |
      | 31/05/2022     | AML - Manual SAR | Order Received - Reported and Closed | Inactive | Add Document |

  @TMENDURE-16167
  Scenario Outline: TC48-TMENDURE-15118-QA user with Alerts status Linked DAML Reported add note
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus          | Action   |
      | 30/05/2022     | AML - Manual SAR   |             | Inactive       | Linked DAML Reported | Add Note |

  @TMENDURE-16166
  Scenario Outline: TC47-TMENDURE-15118-QA user with Alert status Linked Closed add note
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus   | Action   |
      | 30/05/2022     | AML - Manual SAR   |             | Inactive       | Linked Closed | Add Note |

  @TMENDURE-16165
  Scenario Outline: TC46-TMENDURE-15118-QA user with Alerts status Linked DAML Reported add document
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add attachment to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus          | Action       |
      | 30/05/2022     | AML - Manual SAR   |             | Inactive       | Linked DAML Reported | Add Document |

  @TMENDURE-16164
  Scenario Outline: TC45-TMENDURE-15118-QA user with Alert status Linked Closed add document
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add attachment to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus   | Action       |
      | 30/05/2022     | AML - Manual SAR   |             | Inactive       | Linked Closed | Add Document |

  @TMENDURE-16163
  Scenario Outline: TC44-TMENDURE-15118-QA user with Alerts status active add note
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Manual SAR   |             | Active         | New         | Add Note |

  @TMENDURE-16162
  Scenario Outline: TC43-TMENDURE-15118-QA user with Alert status active add document
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add attachment to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action       |
      | 30/05/2022     | AML - Manual SAR   |             | Active         | New         | Add Document |

  #2
  @TMENDURE-16161
  Scenario Outline: TC42-TMENDURE-15118-TM user with Case status Order Received-Reported and Closed add note
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus                           | Active   | AddNoteText | Action   |
      | 01/06/2022     | AML - Manual SAR | Order Received - Reported and Closed | Inactive | Adding Note | Add Note |

  @TMENDURE-16160
  Scenario Outline: TC41-TMENDURE-15118-TM user with Case status DAML Granted Reported and Closed add note
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus                         | Active | AddNoteText | Action   |
      | 30/05/2022     | AML - Manual SAR | DAML Granted - Reported and Closed | Active | Adding Note | Add Note |

  #--3
  @TMENDURE-16159
  Scenario Outline: TC40-TMENDURE-15118-TM user with Case status Order Received-Reported and Closed add document
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add document to case
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus                           | Active   | Action       |
      | 01/06/2022     | AML - Manual SAR | Order Received - Reported and Closed | Inactive | Add Document |

  #--->4
  @TMENDURE-16158
  Scenario Outline: TC39-TMENDURE-15118-TM user with Case status DAML Granted Reported and Closed add document
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add document to case
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus                         | Active   | Action       |
      | 01/06/2022     | AML - Manual SAR | DAML Granted - Reported And Closed | Inactive | Add Document |

  @TMENDURE-16155
  Scenario Outline: TC36-TMENDURE-15118-TM user with Alerts status Linked DAML Reported add document
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add attachment to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus          | Action       |
      | 01/06/2022     | AML - Manual SAR   |             | Inactive       | Linked DAML Reported | Add Document |

  @TMENDURE-16154
  Scenario Outline: TC35-TMENDURE-15118-TM user with Alert status Linked Closed add document
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add attachment to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus   | Action       |
      | 01/06/2022     | AML - Manual SAR   |             | Inactive       | Linked Closed | Add Document |

  @TMENDURE-16153
  Scenario Outline: TC34-TMENDURE-15118-TM user with Alerts status active add note
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Manual SAR   |             | Active         | New         | Add Note |

  @TMENDURE-16152
  Scenario Outline: TC33-TMENDURE-15118-TM user with Alert status active add document
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add attachment to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action       |
      | 01/06/2022     | AML - Manual SAR   |             | Active         | New         | Add Document |

  #-->5
  @TMENDURE-16151
  Scenario Outline: TC32-TMENDURE-15118-TL user with Case status Order Received-Reported and Closed add note
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus                           | Active   | AddNoteText | Action   |
      | 30/05/2022     | AML - Manual SAR | Order Received - Reported and Closed | Inactive | Adding Note | Add Note |

  #-->6
  @TMENDURE-16149
  Scenario Outline: TC30-TMENDURE-15118-TL user with Case status Order Received-Reported and Closed add document
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add document to case
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus                           | Active   | Action       |
      | 01/06/2022     | AML - Manual SAR | Order Received - Reported and Closed | Inactive | Add Document |

  @TMENDURE-16148
  Scenario Outline: TC29-TMENDURE-15118-TL user with Case status DAML Granted Reported and Closed add document
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add document to case
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus                         | Active | Action       |
      | 01/06/2022     | AML - Manual SAR | DAML Granted - Reported and Closed | Active | Add Document |

  @TMENDURE-16145
  Scenario Outline: TC26-TMENDURE-15118-TL user with Alerts status Linked DAML Reported add document
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add attachment to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus          | Action       |
      | 01/06/2022     | AML - Manual SAR   |             | Inactive       | Linked DAML Reported | Add Document |

  @TMENDURE-16144
  Scenario Outline: TC25-TMENDURE-15118-TL user with Alert status Linked Closed add document
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add attachment to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus   | Action       |
      | 01/06/2022     | AML - Manual SAR   |             | Inactive       | Linked Closed | Add Document |

  @TMENDURE-16143
  Scenario Outline: TC24-TMENDURE-15118-Consent TL UK Add Note to Inactive Case
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active   | AddNoteText | Action   |
      | 30/05/2022     | AML - Manual SAR |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16142
  Scenario Outline: TC23-TMENDURE-15118-Consent TL UK Add Document to Inactive Case
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add document to case
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active   | Action       |
      | 01/06/2022     | AML - Manual SAR |            | Inactive | Add Document |

  @TMENDURE-16141
  Scenario Outline: TC22-TMENDURE-15118-Consent Inactive Alert TL UK Add Note
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Manual SAR   |             | Inactive       |             | Add Note |

  @TMENDURE-16140
  Scenario Outline: TC21-TMENDURE-15118-Consent Inactive Alert TL UK Add Document
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add attachment to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action       |
      | 01/06/2022     | AML - Manual SAR   |             | Inactive       |             | Add Document |

  @TMENDURE-16139
  Scenario Outline: TC20-TMENDURE-15118-Consent TL UK Add Note to Case
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | AddNoteText | Action   |
      | 30/05/2022     | AML - Manual SAR |            | Active | Adding Note | Add Note |

  @TMENDURE-16138
  Scenario Outline: TC19-TMENDURE-15118-Consent TL UK Add Document to Case
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add document to case
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | Action       |
      | 01/06/2022     | AML - Manual SAR |            | Active | Add Document |

  @TMENDURE-16137
  Scenario Outline: TC18-TMENDURE-15118-Consent TL UK Add Note
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Manual SAR   |             | Active         |             | Add Note |

  @TMENDURE-16136
  Scenario Outline: TC17-TMENDURE-15118-Consent TL UK Add Document
    Given User logs into Netreveal Application PP Consent TLUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add attachment to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action       |
      | 01/06/2022     | AML - Manual SAR   |             | Active         |             | Add Document |

  #---->7
  @TMENDURE-16133
  Scenario Outline: TC14-TMENDURE-15118-L2 user with Case status Order Received-Reported and Closed add document
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add document to case
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus                           | Active | Action       |
      | 01/06/2022     | AML - Manual SAR | Order Received - Reported and Closed | Active | Add Document |

  @TMENDURE-16132
  Scenario Outline: TC13-TMENDURE-15118-L2 user with Case status DAML Granted Reported and Closed add document
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add document to case
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus                         | Active   | Action       |
      | 01/06/2022     | AML - Manual SAR | DAML Granted - Reported and Closed | Inactive | Add Document |

  @TMENDURE-16129
  Scenario Outline: TC10-TMENDURE-15118-L2 user with Alerts status Linked DAML Reported add document
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add attachment to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus          | Action       |
      | 01/06/2022     | AML - Manual SAR   |             | Inactive       | Linked DAML Reported | Add Document |

  @TMENDURE-16128
  Scenario Outline: TC09-TMENDURE-15118-L2 user with Alert status Linked Closed add document
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add attachment to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus   | Action       |
      | 01/06/2022     | AML - Manual SAR   |             | Inactive       | Linked Closed | Add Document |

  @TMENDURE-16127
  Scenario Outline: TC08-TMENDURE-15118-Consent L2 UK Add Note to Inactive Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active   | AddNoteText | Action   |
      | 30/05/2022     | AML - Manual SAR |            | Inactive | Adding Note | Add Note |

  @TMENDURE-16126
  Scenario Outline: TC07-TMENDURE-15118-Consent L2 UK Add Document to Inactive Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add document to case
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active   | Action       |
      | 01/06/2022     | AML - Manual SAR |            | Inactive | Add Document |

  @TMENDURE-16125
  Scenario Outline: TC06-TMENDURE-15118-Consent L2 Inactive Alert UK Add Note
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add note to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action   |
      | 30/05/2022     | AML - Manual SAR   |             | Inactive       |             | Add Note |

  @TMENDURE-16124
  Scenario Outline: TC05-TMENDURE-15118-Consent L2 Inactive Alert UK Add Document
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Add attachment to Alert
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus | Action       |
      | 01/06/2022     | AML - Manual SAR   |             | Inactive       |             | Add Document |

  @TMENDURE-16123
  Scenario Outline: TC04-TMENDURE-15118-Consent L2 UK Add Note to Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add note and verify "<AddNoteText>"
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | AddNoteText | Action   |
      | 31/05/2022     | AML - Manual SAR |            | Active | Adding Note | Add Note |

  @TMENDURE-16120
  Scenario Outline: TC01-TMENDURE-15118-Consent L2 UK Add Document
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Add document to case
    And Verify audit log history1 "<Action>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | Action       |
      | 01/06/2022     | AML - Manual SAR |            | Active | Add Document |

  @TMENDURE-12968
  Scenario Outline: TC74_Add a case of Case Type =AML-Suspicious Activity to an Alert with no Consent through  Link to Current Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Link Alert to current case "<SuccessMessage>"
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | SuccessMessage                         | Status  |
      | 02/06/2022     | AML - Manual SAR |            | Active | 02/06/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | CFG-20009 - Workflow action completed. | Consent |

  @TMENDURE-12967
  Scenario Outline: TC73_Add a case of Case Type =AML-Suspicious Activity to an Alert with Consent=Consent -Pre Event through  Link to Current Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Link Alert to current case "<SuccessMessage>"
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | SuccessMessage                         | Status |
      | 02/06/2022     | AML - Manual SAR |            | Active | 02/06/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | CFG-20009 - Workflow action completed. |        |

  @TMENDURE-12966
  Scenario Outline: TC72_Add a case of Case Type =AML-Suspicious Activity to an Alert with Consent=Consent  through  Link to Current Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Link Alert to current case "<SuccessMessage>"
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | SuccessMessage                         | Status |
      | 02/06/2022     | AML - Manual SAR |            | Active | 02/06/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | CFG-20009 - Workflow action completed. |        |

  @TMENDURE-12965
  Scenario Outline: TC71_Add a case of Case Type =AML-Manual SAR to an Alert with no Consent through  Link to Current Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Link Alert to current case "<SuccessMessage>"
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus        | SuccessMessage                         | Status  |
      | 02/06/2022     | AML - Manual SAR |            | Active | 02/06/2022     | AML - Manual SAR   |             | Active         | To Be Investigated | CFG-20009 - Workflow action completed. | Consent |

  @TMENDURE-12964
  Scenario Outline: TC70_Add a case of Case Type =AML-Manual SAR to an Alert with Consent=Consent -Pre Event through  Link to Current Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Link Alert to current case "<SuccessMessage>"
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus        | SuccessMessage                         | Status |
      | 02/06/2022     | AML - Manual SAR |            | Active | 02/06/2022     | AML - Manual SAR   |             | Active         | To Be Investigated | CFG-20009 - Workflow action completed. |        |

  @TMENDURE-12963
  Scenario Outline: TC69_Add a case of Case Type =AML-Manual SAR to an Alert with Consent=Consent  through Link to Current Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Link Alert to current case "<SuccessMessage>"
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus | Active | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus        | SuccessMessage                         | Status |
      | 02/06/2022     | AML - Manual SAR |            | Active | 02/06/2022     | AML - Manual SAR   |             | Active         | To Be Investigated | CFG-20009 - Workflow action completed. |        |

  #####
  @TMENDURE-12962
  Scenario Outline: TC68_Add a case of Case Type =AML-Suspicious Activity to an Alert with no Consent through Link to Existing Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Link my Alerts to existing case consent "<CaseID>"
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    #Ensure CaseID should be Consent case.
    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | CaseID     | Status  |
      | 02/06/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | C220601284 | Consent |

  @TMENDURE-12961
  Scenario Outline: TC67_Add a case of Case Type =AML-Suspicious Activity to an Alert with Consent=Consent -Pre Event through Link to Existing Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Link my Alerts to existing case consent "<CaseID>"
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    #Ensure CaseID should be NON Consent case.
    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | CaseID     | Status |
      | 02/06/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | C220601285 |        |

  @TMENDURE-12960
  Scenario Outline: TC66_Add a case of Case Type =AML-Suspicious Activity to an Alert with Consent=Consent  through Link to Existing Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Link my Alerts to existing case consent "<CaseID>"
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    #Ensure CaseID should be NON Consent case.
    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | CaseID     | Status |
      | 02/06/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | C220601285 |        |

  @TMENDURE-12959
  Scenario Outline: TC65_Add a case of Case Type =AML-Manual SAR to an Alert with no Consent through Link to Existing Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Link my Alerts to existing case consent "<CaseID>"
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    #Ensure CaseID should be Consent case.
    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus        | CaseID     | Status  |
      | 02/06/2022     | AML - Manual SAR   |             | Active         | To Be Investigated | C220601284 | Consent |

  @TMENDURE-12958
  Scenario Outline: TC64-Add a case of Case Type =AML-Manual SAR to an Alert with Consent=Consent -Pre Event through Link to Existing Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Link my Alerts to existing case consent "<CaseID>"
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    #Ensure CaseID should be NON Consent case.
    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus        | CaseID     | Status |
      | 02/06/2022     | AML - Manual SAR   |             | Active         | To Be Investigated | C220601285 |        |

  ###
  @TMENDURE-12957
  Scenario Outline: TC61_Create a case of Case Type =AML-Suspicious Activity from an Alert with Consent=Consent -Pre Event through Link to New Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Link Alert to new case
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | Status              |
      | 02/06/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | Consent - Pre Event |

  @TMENDURE-12956
  Scenario Outline: TC60_Create a case of Case Type =AML-Suspicious Activity from an Alert with Consent=Consent  through Link to New Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Link Alert to new case
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus        | Status  |
      | 02/06/2022     | AML - Suspicious Activity |             | Active         | To Be Investigated | Consent |

  @TMENDURE-12955
  Scenario Outline: TC59_Create a case of Case Type =AML-Manual SAR from an Alert with no Consent through Link to New Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert
    And Link Alert to new case
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus        | Status |
      | 02/06/2022     | AML - Manual SAR   |             | Active         | To Be Investigated |        |

  @TMENDURE-12954
  Scenario Outline: TC58_Create a case of Case Type =AML-Manual SAR from an Alert with Consent=Consent -Pre Event through Link to New Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent pre event
    And Link Alert to new case
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus        | Status             |
      | 02/06/2022     | AML - Manual SAR   |             | Active         | To Be Investigated | Consent Pre -Event |

  @TMENDURE-12953
  Scenario Outline: TC57_Create a case of Case Type =AML-Manual SAR from an Alert with Consent=Consent  through Link to New Case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Link Alert to new case
    And Search case by case ID and verify consent status "<Status>"
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType | AlertSource | ActiveInactive | AlertStatus        | Status  |
      | 02/06/2022     | AML - Manual SAR   |             | Active         | To Be Investigated | Consent |

  ###
  @TMENDURE-12952
  Scenario Outline: TC56_Create a case of Case Type =AML-Suspicious Activity with Consent=Consent-Pre Event
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select one customer from search result
    And Link customers to new case for consents "<TypeSubType>","<Consent>"
    Then Logout

    Examples: 
      | CUSTOMER_NAME | TypeSubType               | Consent             |
      | A%            | AML - Suspicious Activity | Consent - Pre Event |

  @TMENDURE-12951
  Scenario Outline: TC55_Create a case of Case Type =AML-Manual SAR  with Consent=Consent-Pre Event
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select one customer from search result
    And Link customers to new case for consents "<TypeSubType>","<Consent>"
    Then Logout

    Examples: 
      | CUSTOMER_NAME | TypeSubType      | Consent             |
      | B%            | AML - Manual SAR | Consent - Pre Event |

  @TMENDURE-12950
  Scenario Outline: TC54_Create a case of Case Type =AML-Suspicious Activity with Consent=Consent
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select one customer from search result
    And Link customers to new case for consents "<TypeSubType>","<Consent>"
    Then Logout

    Examples: 
      | CUSTOMER_NAME | TypeSubType               | Consent |
      | C%            | AML - Suspicious Activity | Consent |

  @TMENDURE-12949
  Scenario Outline: TC53_Create a case of Case Type =AML-Manual SAR with Consent=Consent
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select one customer from search result
    And Link customers to new case for consents "<TypeSubType>","<Consent>"
    Then Logout

    Examples: 
      | CUSTOMER_NAME | TypeSubType      | Consent |
      | D%            | AML - Manual SAR | Consent |

  @TMENDURE-12912
  Scenario Outline: TC16_Verify Consent User is able to create an Alert of type AML - Suspicious Activity and Consent-Pre Event
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select one customer from search result
    And Link customers to new Alert for consents "<TypeSubType>","<Consent>"
    Then Logout

    Examples: 
      | CUSTOMER_NAME | TypeSubType               | Consent             |
      | A%            | AML - Suspicious Activity | Consent - Pre Event |

  @TMENDURE-12911
  Scenario Outline: TC15_Verify Consent User is able to create an Alert of type AML - Suspicious Activity and Consent
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select one customer from search result
    And Link customers to new Alert for consents "<TypeSubType>","<Consent>"
    Then Logout

    Examples: 
      | CUSTOMER_NAME | TypeSubType               | Consent |
      | B%            | AML - Suspicious Activity | Consent |

  @TMENDURE-12910
  Scenario Outline: TC14_Verify Consent User is able to create an Alert of type AML - Manual SAR and Consent-Pre Event
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select one customer from search result
    And Link customers to new Alert for consents "<TypeSubType>","<Consent>"
    Then Logout

    Examples: 
      | CUSTOMER_NAME | TypeSubType      | Consent             |
      | C%            | AML - Manual SAR | Consent - Pre Event |

  @TMENDURE-12909
  Scenario Outline: TC13_Verify Consent User is able to create an Alert of type AML - Manual SAR and Consent
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by customer name "<CUSTOMER_NAME>"
    And Select one customer from search result
    And Link customers to new Alert for consents "<TypeSubType>","<Consent>"
    Then Logout

    Examples: 
      | CUSTOMER_NAME | TypeSubType      | Consent |
      | D%            | AML - Manual SAR | Consent |

  @TMENDURE-16801
  Scenario Outline: TC08-TMENDURE-15817-No QA available for status Under Investigation
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Verify no QA in key actions
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus          | Active |
      | 03/06/2022     | AML - Manual SAR | Under Investigation | Active |

  @TMENDURE-16800
  Scenario Outline: TC07-TMENDURE-15817-No QA available for status Disclosure in Progress
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Verify no QA in key actions
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus             | Active |
      | 03/06/2022     | AML - Manual SAR | Disclosure in Progress | Active |

  @TMENDURE-16799
  Scenario Outline: TC-06-TMENDURE-15817- Case in status Reported and Closed
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Verify no QA in key actions
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus          | Active |
      | 03/06/2022     | AML - Manual SAR | Reported and Closed | Active |

  @TMENDURE-16798
  Scenario Outline: TC05-TMENDURE-15817-Case in status Order Received- Reported and Closed
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Verify no QA in key actions
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus                           | Active   |
      | 03/06/2022     | AML - Manual SAR | Order Received - Reported and Closed | Inactive |

  @TMENDURE-16797
  Scenario Outline: TC04-TMENDURE-15817-Case in status DAML Granted- Reported and Closed
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Verify no QA in key actions
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus                         | Active   |
      | 03/03/2022     | AML - Manual SAR | DAML Granted - Reported and Closed | Inactive |

  @TMENDURE-16796
  Scenario Outline: TC03-TMENDURE-15817-Case in status DAML in Moratorium
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Verify no QA in key actions
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus         | Active |
      | 03/02/2022     | AML - Manual SAR | DAML in Moratorium | Active |

  @TMENDURE-16794
  Scenario Outline: TC01-TMENDURE-15817-Case in status DAML Requested
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all cases
    And Search case by type or subtype and status "<CreatedBetween>","<TypeSubType>","<CaseStatus>","<Active>"
    And Open case consent
    And Verify no QA in key actions
    Then Logout

    Examples: 
      | CreatedBetween | TypeSubType      | CaseStatus     | Active |
      | 03/06/2022     | AML - Manual SAR | DAML Requested | Active |

  @TMENDURE-16805
  Scenario Outline: TMENDURE-15233-TC4- No QA for Linked Closed Alert
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Verify no QA in key actions
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus   |
      | 03/06/2022     | AML - Suspicious Activity |             | Inactive       | Linked Closed |

  @TMENDURE-16804
  Scenario Outline: TMENDURE-15233-TC3-No QA for Linked DAML Reported Alert
    Given User logs into Netreveal Application PP Consent L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And Verify no QA in key actions
    Then Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus          |
      | 03/06/2022     | AML - Suspicious Activity |             | Inactive       | Linked DAML Reported |

  @TMENDURE-16803 @Fix
  Scenario Outline: TMENDURE-15233-TC2- QA on consent Alert and Reopen it
    Given User logs into Netreveal Application PP L2UKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by type, source and status "<CreatedBetween>","<AlertTypeOrSubType>","<AlertSource>","<ActiveInactive>","<AlertStatus>"
    And Open Alert consent
    And QA review
    Then Logout
    Given User logs into Netreveal Application PP SupervisorUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Verify no QA in key actions
    Then Logout
    Given User logs into Netreveal Application PP QACheckUKUser
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<AlertID>"
    And Reopen Alert
    And Logout

    Examples: 
      | CreatedBetween | AlertTypeOrSubType        | AlertSource | ActiveInactive | AlertStatus           | AlertID |
      | 06/06/2022     | AML - Suspicious Activity |             | Inactive       | Closed NON Suspicious |         |
