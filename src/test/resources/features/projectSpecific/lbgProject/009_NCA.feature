Feature: Validate the navigations of Netreveal application

  #----------------------->Author Prasanth  BAE
  @LBGAML-25376 @LBGAML-19163 @Regression @Drop1
  Scenario Outline: TC001-Ability for NetReveal to provide a number of associated workflow statuses once disclosure submitted-1
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToGroupWorkAndAllDisclosures
    Then Verify Disclosures status field"NCA Rejected","Pending Submission","Submitted","Technical Status Request Failure","Technical Submission Failure" and"Reported and Closed"
    And Search Disclousures"<CaseId>","<Status>" and verify Disclosure status
    And Logout
    Examples: 
      | CaseId | Status    |
      | C%     | Submitted |

  @LBGAML-25376 @LBGAML-19163 @Regression @Drop1
  Scenario Outline: TC002-Ability for NetReveal to provide a number of associated workflow statuses once disclosure submitted-2
    Given User logs into Netreveal Application lbgdev User
    When Navigate To WorkflowConfigurator Workflows
    And Filter Elements by "<ElementCode>"
    Then Verify the status codes "S_DISC_API_117","S_DISC_API_119","S_DISC_API_120" and "S_DISC_API_121"

    Examples: 
      | ElementCode  |
      | S_DISC_API_% |

  #----------------------->Author Prasanth  BAE
   @LBGAML-25608 @LBGAML-25371 @LBGAML-17217 @LBGAML-22977 @LBGAML-23024 @TMENDURE-19758 @Regression @Drop1 
  Scenario Outline: TC003-Limit reason for suspicion rationale to 8000 characters for Non-Consent case
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    Then Verify Narrative limit is not changed in case detail Screen"<SuccessMessage>"
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    Then Verify the error msg for without Selecting any glossary code
    And Verify error msg for Non acceptable spl character in case Narrative"Glossary Codes: XXF1XXWikipedia is a multilingual free online encyclopedia written � and maintained by a community of volunteers through open collaboration and a wiki-based editing system. Its editors are known as WikipediansWikipedia is a multilingual free online encyclopedia written and maintained by a community of volunteers through open collaboration and a wiki-based editing system. Its editors are known as Wikipedians."
    And Save without case Narrative & verify error msg
    And In Reason Validation verify error msg for more than 8000 and minimum 200 charcters in Narrative Field
    And Verify maximum Glossary code limit 5
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    And Logout
    Examples: 
      | CustomerName    | CustomerType | CaseType   | Consent | CASE_DESCRIPTION            | RequestDefence | KnownLEAInterest | LEAInterestLocation | Bank_Sort_Code | SuccessMessage                         | 
      | UT_CUS_005_NAME | Personal     | Manual SAR |         | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. | 
      | UT_CUS_189_NAME | Non-Personal | Manual SAR |         | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  

  #----------------------->Author Prasanth  BAE
   @LBGAML-25608 @LBGAML-25371 @LBGAML-17217 @LBGAML-22977 @LBGAML-23024 @TMENDURE-19758 @Regression @Drop1  
  Scenario Outline: TC003-Limit reason for suspicion rationale to 8000 characters for Associated Party (Non-Consent case)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    Then Verify Narrative limit is not changed in case detail Screen"<SuccessMessage>"
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    Then Verify the error msg for without Selecting any glossary code
    And Verify error msg for Non acceptable spl character in case Narrative"Glossary Codes: XXF1XXWikipedia is a multilingual free online encyclopedia written � and maintained by a community of volunteers through open collaboration and a wiki-based editing system. Its editors are known as WikipediansWikipedia is a multilingual free online encyclopedia written and maintained by a community of volunteers through open collaboration and a wiki-based editing system. Its editors are known as Wikipedians."
    And Save without case Narrative & verify error msg
    And In Reason Validation verify error msg for more than 8000 and minimum 200 charcters in Narrative Field
    And Verify maximum Glossary code limit 5
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Examples: 
      | CustomerName     | CustomerType | CaseType   | Consent | RequestDefence | KnownLEAInterest | LEAInterestLocation | Bank_Sort_Code | SuccessMessage                         |  |
      | AutomationTest1  | Personal     | Manual SAR |         |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  |
      | automationtest21 | Corporate    | Manual SAR |         |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  |

  #----------------------->Author Prasanth  BAE
   @LBGAML-25608 @LBGAML-25371 @LBGAML-17217 @LBGAML-22977 @LBGAML-23024 @TMENDURE-19758 @Regression @Drop1
  Scenario Outline: TC004-Limit reason for suspicion rationale to 8000 characters for Consent case
    Given User logs into Netreveal Application PP Consent L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    Then Verify Narrative limit is not changed in case detail Screen"<SuccessMessage>"
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    Then Verify the error msg for without Selecting any glossary code
    And Verify error msg for Non acceptable spl character in case Narrative"Glossary Codes: XXF1XXWikipedia is a multilingual free online encyclopedia written � and maintained by a community of volunteers through open collaboration and a wiki-based editing system. Its editors are known as WikipediansWikipedia is a multilingual free online encyclopedia written and maintained by a community of volunteers through open collaboration and a wiki-based editing system. Its editors are known as Wikipedians."
    And Save without case Narrative & verify error msg
    And In Reason Validation verify error msg for more than 8000 and minimum 200 charcters in Narrative Field
    And Verify maximum Glossary code limit 5
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerName    | CustomerType | CaseType   | Consent | CASE_DESCRIPTION            | RequestDefence | KnownLEAInterest | LEAInterestLocation | Bank_Sort_Code | SuccessMessage                         |  |
      | UT_CUS_002_NAME | Personal     | Manual SAR | Consent | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  |
      | UT_CUS_190_NAME | Non-Personal | Manual SAR | Consent | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  |

  #----------------------->Author Prasanth  BAE
  @LBGAML-18263 @TMENDURE-20989 @Regression @Drop1
  Scenario Outline: TC005-Character limit for associated party email address to be reduced in disclosure for Non-Consent Case
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory field in Email address popup
    And Verify "<Email>" address field is not accepting more than 254 characters
    And verify Email is present in tree view "<Email>"
    When Edit Email Address"<Email1>"
    Then verify Email is present in tree view "<Email1>"
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Validtate Email field is not accepting more than 254 characters in other Information"<Email>"
    And Verify updated Email in disclosure is not reflected in Party Associated Information Record"<Email2>"
    And Verify updated Email in Customer Summary is not reflected in Disclosure
    When Mass validate Subject
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Then Download the Attached File & verify

    Examples: 
      | CustomerName | CustomerType | CaseType                  | Consent | KnownLEAInterest | LEAInterestLocation | Email2           | Email1                           | Email                                                                                                                                                                                                                                                          | SuccessMessage                         | Bank_Sort_Code |
      | TestAuto AP1 | Personal     | AML - Suspicious Activity |         | No               |                     | abcxyz@gmail.com | prasanth.mathialagan@mphasis.com | nbifimfcwnlqsdlsrvlbuepveewlcklkjxncdrfmtkxcvolbpzjvgowzwnhtihphtwwqstojghqhbzjxyizxzwmtfheewkrpekbnhihhppymvobpgdvgzoxlramrsczwftxapasugmhmimfajgsowuprhlekrvwvsdigzqrhusqcahjkhefbjbvbcbevjbubjbvjabjkbajkcjabvkjsabjkvbkajbvjkabjkbabsjajkdjjkbca@gmail.com | CFG-20009 - Workflow action completed. |         111111 |
      | Test Corp1   | Corporate    | AML - Suspicious Activity |         | No               |                     | abcxyz@gmail.com | prasanth.mathialagan@mphasis.com | nbifimfcwnlqsdlsrvlbuepveewlcklkjxncdrfmtkxcvolbpzjvgowzwnhtihphtwwqstojghqhbzjxyizxzwmtfheewkrpekbnhihhppymvobpgdvgzoxlramrsczwftxapasugmhmimfajgsowuprhlekrvwvsdigzqrhusqcahjkhefbjbvbcbevjbubjbvjabjkbajkcjabvkjsabjkvbkajbvjkabjkbabsjajkdjjkbca@gmail.com | CFG-20009 - Workflow action completed. |         111111 |

  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-18245 @LBGAML-23982 @TMENDURE-20989 @Regression @Drop1
  Scenario Outline: TC006-Character limit for Customer email address to be reduced in disclosure_Customer Details Screen Changes for Non-Consent Case
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory field in Email address popup
    And Verify "<Email>" address field is not accepting more than 254 characters
    And verify Email is present in tree view "<Email>"
    When Edit Email Address"<Email1>"
    Then verify Email is present in tree view "<Email1>"
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    Then Validtate Email field is not accepting more than 254 characters in other Information"<Email>"
    And Verify updated Email in disclosure is not reflected in Customer Associated Information Record"<Email2>"
    And Verify updated Email in Customer Summary is not reflected in Disclosure
    When Mass validate Subject
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Examples: 
      | CustomerName    | CustomerType | CaseType   | Consent | CASE_DESCRIPTION            | RequestDefence | KnownLEAInterest | LEAInterestLocation | Bank_Sort_Code | SuccessMessage                         | Email2           | Email1                           | Email                                                                                                                                                                                                                                                          |
      | UT_CUS_190_NAME | Non-Personal | Manual SAR |         | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. | abcxyz@gmail.com | prasanth.mathialagan@mphasis.com | nbifimfcwnlqsdlsrvlbuepveewlcklkjxncdrfmtkxcvolbpzjvgowzwnhtihphtwwqstojghqhbzjxyizxzwmtfheewkrpekbnhihhppymvobpgdvgzoxlramrsczwftxapasugmhmimfajgsowuprhlekrvwvsdigzqrhusqcahjkhefbjbvbcbevjbubjbvjabjkbajkcjabvkjsabjkvbkajbvjkabjkbabsjajkdjjkbca@gmail.com |
      | UT_CUS_003_NAME | Personal     | Manual SAR |         | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. | abcxyz@gmail.com | prasanth.mathialagan@mphasis.com | nbifimfcwnlqsdlsrvlbuepveewlcklkjxncdrfmtkxcvolbpzjvgowzwnhtihphtwwqstojghqhbzjxyizxzwmtfheewkrpekbnhihhppymvobpgdvgzoxlramrsczwftxapasugmhmimfajgsowuprhlekrvwvsdigzqrhusqcahjkhefbjbvbcbevjbubjbvjabjkbajkcjabvkjsabjkvbkajbvjkabjkbabsjajkdjjkbca@gmail.com |

  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-17212 @LBGAML-23953 @LBGAML-25605 @TMENDURE-19753 @Regression @Drop1 
  Scenario Outline: TC007-Current Address to be changed to dropdown for Main Party (Non-Consent Case)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in Address popup
    Then verify "Yes","No" and "Unknown" Present in Current Address
    When Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>"
    Then Verify the address detatils"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>" & "Yes","No" and "Unknown" in Current address ddn
    And verify "<Type>" is not present in tree view
    When Add address details"<CurrentAddress1>","<AddressLine1_1>","<AddressLine2>","<Zip>"and "<Type1>"
    Then Verify the address detatils"<CurrentAddress1>","<AddressLine1_1>","<AddressLine2>","<Zip>"and "<Type1>" & "Yes","No" and "Unknown" in Current address ddn
    And verify "<Type1>" is not present in tree view
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>" for other Customer
    Then Verify the address detatils"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>" & "Yes","No" and "Unknown" in Current address ddn
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then verify "Yes","No" and "Unknown" Present & update "<CurrentAddress2>" in Disclosure"<AddressLine1>","<AddressLine1_1>"
    When Validate Subject Details for other customer"<CustomerType>"
    Then verify "Yes","No" and "Unknown" Present & update "<CurrentAddress2>" for other customer
    And Verify Updated current address in disclosure is not reflected in Customer Screen"<CurrentAddress>","<Party>"
    And Verify Updated current address in customer screen is not reflected in Disclosure
    When Validate Reporting Details"<RequestDefence>"
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Examples: 
      | Zip    | AddressLine2 | CustomerName    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CurrentAddress2 | CurrentAddress | AddressLine1 | Type | CurrentAddress1 | AddressLine1_1 | Type1      | CaseType   | CASE_DESCRIPTION            | Consent | CustomerID     | SuccessMessage                         | Bank_Sort_Code | Party    |
      | 123456 | abcd         | UT_CUS_004_NAME | Personal     |                | No               |                     | Unknown         | No             |          123 | Home | Yes             |            333 | Registered | Manual SAR | Automation Case Discription |         | UT_CUS_005_REF | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | 123456 | abcd         | UT_CUS_189_NAME | Non-Personal |                | No               |                     | Unknown         | No             |          123 | Home | Yes             |            333 | Registered | Manual SAR | Automation Case Discription |         | UT_CUS_190_REF | CFG-20009 - Workflow action completed. |         111111 | Customer |

  #----------------------->Author Prasanth  BAE
  @LBGAML-17213 @TMENDURE-19754 @Regression @Drop1 
  Scenario Outline: TC008-Current Address to be changed to dropdown for Associated Party (Non-Consent Case)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in Address popup
    Then verify "Yes","No" and "Unknown" Present in Current Address
    When Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>"
    Then Verify the address detatils"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>" & "Yes","No" and "Unknown" in Current address ddn
    And verify "<AddressType>" is not present in tree view
    When Add address details"<CurrentAddress1>","<AddressLine1_1>","<AddressLine2>","<Zip>"and "<Type1>"
    Then Verify the address detatils"<CurrentAddress1>","<AddressLine1_1>","<AddressLine2>","<Zip>"and "<Type1>" & "Yes","No" and "Unknown" in Current address ddn
    And verify "<Type1>" is not present in tree view
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkAssociatedPartyToCase "<CustomerName2>","<CustomerType>"
    And Delete existing Associated party data after link
    And Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>" for other Party
    Then Verify the address detatils"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>" & "Yes","No" and "Unknown" in Current address ddn
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then verify "Yes","No" and "Unknown" Present & update "<CurrentAddress2>" in Disclosure"<AddressLine1>","<AddressLine1_1>"
    When Validate Subject Details for other customer"<CustomerType>"
    Then verify "Yes","No" and "Unknown" Present & update "<CurrentAddress2>" for other customer
    And Verify Updated current address in disclosure is not reflected in Customer Screen"<CurrentAddress>","<Party>"
    And Verify Updated current address in customer screen is not reflected in Disclosure
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
  And Logout
    Examples: `
      | Zip    | AddressLine2 | CustomerName     | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CurrentAddress2 | CurrentAddress | AddressLine1 | Type | CurrentAddress1 | AddressLine1_1 | Type1      | CaseType   | Consent | CustomerName2    | SuccessMessage                         | Bank_Sort_Code | Party |
      | 123456 | abcd         | AutomationTest2  | Personal     |                | No               |                     | No              | Unknown        |          123 | Home | Yes             |            111 | Registered | Manual SAR |         | AutomationTest3  | CFG-20009 - Workflow action completed. |         111111 |       |
      | 123456 | abcd         | AutomationTest23 | Corporate    |                | No               |                     | No              | Unknown        |          123 | Home | Yes             |            111 | Registered | Manual SAR |         | AutomationTest29 | CFG-20009 - Workflow action completed. |         111111 |       |

  #----------------------->Author Muthu  BAE
  @LGAML-25351 @LBGAML-17214 @TMENDURE-19755 @Regression @Drop1  
  Scenario Outline: TC009-Telephone Type to be Mandatory for_Personal/Non Personal Customers(Non-Consent Case)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in PhoneNumber popup
    And verify "Fixed"and"Mobile" Present in NumberType
    When Add PhoneNumber details"<Number>","<PersonalBusiness>","<NumberType>"
    Then Verify the PhoneNumber detatils"<Number>","<PersonalBusiness>"and "<NumberType>" & "Fixed","Mobile" present in Edit Screen
    And verify "<NumberType>" is not present in phone tree view
    When Add PhoneNumber details"<Number1>","<PersonalBusiness>","<NumberType>"
    Then Verify the PhoneNumber detatils"<Number1>","<PersonalBusiness>"and "<NumberType>" & "Fixed","Mobile" present in Edit Screen
    And verify "<NumberType>" is not present in phone tree view
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Add PhoneNumber details"<Number1>","<PersonalBusiness>"and "<NumberType1>" for other Customer
    Then Verify the PhoneNumber detatils"<Number1>","<PersonalBusiness>"and "<NumberType1>" & "Fixed","Mobile" present in Edit Screen
    And verify "<NumberType1>" is not present in phone tree view
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate Subject Details for other customer"<CustomerType>"
    Then verify "Fixed" and "Mobile" Present & update "<NumberType1>" in Disclosure"<Number>","<Number1>"
    And verify "Fixed" and "Mobile" Present & update "<NumberType1>" in Disclosure for other Customer
    And Verify updated values in disclosure is not reflected in Customer Associated Information Record"<NumberType>","<Party>"
    And Verify updated Mobile in Customer Summary is not reflected in Disclosure
    When validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Examples: 
      | Party    | Consent | CustomerName    | CustomerID     | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | PersonalBusiness | Number    | Number1   | NumberType | NumberType1 | CaseType         | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Customer |         | UT_CUS_030_NAME | UT_CUS_031_REF | Personal     |                | No               |                     | Personal         | 987654321 | 123456789 | Fixed      | Mobile      | AML - Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |
      | Customer |         | UT_CUS_198_NAME | UT_CUS_199_REF | Non-Personal |                | No               |                     | Personal         | 987654321 | 123456789 | Fixed      | Mobile      | AML - Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  #----------------------->Author Muthu  BAE
  @LBGAML-17215 @TMENDURE-19755 @Regression @Drop1
  Scenario Outline: TC010-Telephone Type to be Mandatory for_Personal/Non Personal Associated Party(Non-Consent Case)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in PhoneNumber popup
    And verify "Fixed"and"Mobile" Present in NumberType
    When Add PhoneNumber details"<Number>","<PersonalBusiness>","<NumberType>"
    Then Verify the PhoneNumber detatils"<Number>","<PersonalBusiness>"and "<NumberType>" & "Fixed","Mobile" present in Edit Screen
    And verify "<NumberType>" is not present in phone tree view
    When Add PhoneNumber details"<Number1>","<PersonalBusiness>","<NumberType>"
    Then Verify the PhoneNumber detatils"<Number1>","<PersonalBusiness>"and "<NumberType>" & "Fixed","Mobile" present in Edit Screen
    And verify "<NumberType>" is not present in phone tree view
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkAssociatedPartyToCase "<CustomerName2>","<CustomerType>"
    And Delete existing Associated party data after link
    And Add PhoneNumber details"<Number1>","<PersonalBusiness>"and "<NumberType>" for other Party
    Then Verify the PhoneNumber detatils"<Number1>","<PersonalBusiness>"and "<NumberType>" & "Fixed","Mobile" present in Edit Screen
    And verify "<NumberType>" is not present in phone tree view
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate Subject Details for other customer"<CustomerType>"
    Then verify "Fixed" and "Mobile" Present & update "<NumberType1>" in Disclosure"<Number>","<Number1>"
    And verify "Fixed" and "Mobile" Present & update "<NumberType>" in Disclosure for other Customer
    And Verify updated values in disclosure is not reflected in Customer Associated Information Record"<NumberType>","<Party>"
    And Verify updated Mobile in Customer Summary is not reflected in Disclosure
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | Party | Consent | CustomerName     | CustomerName2    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | PersonalBusiness | Number    | Number1   | NumberType | NumberType1 | CaseType         | SuccessMessage                         | Bank_Sort_Code |
      |       |         | AutomationTest1  | AutomationTest2  | Personal     |                | No               |                     | Personal         | 987654321 | 123456789 | Fixed      | Mobile      | AML - Manual SAR | CFG-20009 - Workflow action completed. |         111111 |
      |       |         | automationtest21 | automationtest22 | Corporate    |                | No               |                     | Personal         | 987654321 | 123456789 | Fixed      | Mobile      | AML - Manual SAR | CFG-20009 - Workflow action completed. |         111111 |

  #----------------------->Author Muthu  BAE
  @LBGAML-25373-1 @LBGAML-17206 @TMENDURE-19492 @Regression @Drop1 
  Scenario Outline: TC011 - Transgender option for Customer-1(AML - Manual SAR)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Get the GenderValue in Both customers
    And Create Disclosure
    Then verify "","Female","Male"and"Transgender" gender values in ddn & update for main customer"<Gender>"
    And verify "","Female","Male"and"Transgender" gender values in ddn & update for other customer"<Gender>"
    And verify updated gender in disclosure is not reflected in Summary
    And validate Address Details
    And Validate Other Informations
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    Then ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CaseType   | CASE_DESCRIPTION            | CustomerName   | CustomerID  | CustomerType | Gender      | Bank_Sort_Code | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType      | SuccessMessage                         | Name           | Groups                      |
      | Manual SAR | Automation Case Discription | UT_CUS_075%    | UT_CUS_076% | Personal     | Transgender |         111111 | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Manual SAR | CFG-20009 - Workflow action completed. | Team Leader UK | GG_NetReveal_UK_Team_Leader |
      | Manual SAR | Automation Case Discription | Stephanie Toms | UT_CUS_085% | Personal     | Transgender |         111111 | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Manual SAR | CFG-20009 - Workflow action completed. | Team Leader UK | GG_NetReveal_UK_Team_Leader |

  #---------------------->  Author Muthu BAE
  @LBGAML-17207 @TMENDURE-19493 @Regression @Drop1 
  Scenario Outline: TC012 - Transgender option for AssociatedParty-1(AML - Manual SAR )
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<AssociatedPartyName>","<AssociatedPartyType>"
    And Delete existing data
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkAssociatedPartyToCase "<AssociatedPartyName2>","<AssociatedPartyType>"
    And Delete existing Associated party data after link
    And Get the GenderValue for AssociatedParties
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    Then verify "","Female","Male"and"Transgender" gender values in ddn & update for main customer"<Gender>"
    And verify "","Female","Male"and"Transgender" gender values in ddn & update for other customer"<Gender>"
    And verify updated gender in disclosure is not reflected in AssociatedParty Summary & update"<Gender1>"
    And Verify updated gender in summary screen is not reflected in disclosure
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | Gender1 | Consent | AssociatedPartyName | AssociatedPartyName2 | AssociatedPartyType | Gender      | Bank_Sort_Code | SuccessMessage                         | CaseType         | SuccessMessage                         |
      | Male    |         | Muthu               | Rani                 | Personal            | Transgender |         111111 | CFG-20009 - Workflow action completed. | AML - Manual SAR | CFG-20009 - Workflow action completed. |
      | Male    |         | Unknown             | Null                 | Personal            | Transgender |         111111 | CFG-20009 - Workflow action completed. | AML - Manual SAR | CFG-20009 - Workflow action completed. |

  #------------------------------------Drop1 set2------------------------------------------------------------
  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-18199 @TMENDURE-20981 @Regression @Drop1Set2
  Scenario Outline: TC013-Nationality Field mandatory on Customer summary (Passport)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And SearchCustomer"<CustomerID>","<CustomerType>"
    And Delete existing data
    Then verify OtherIdentification is raed only
    And Verify Number Field is mandatory in AddPassport popup
    And Select "United Kingdom" in CountryOfIssue and Verify Number Field is Nine Digit
    When Add passport Details"<Number>","<CountryOfIssue>" and Verify
    Then Verify "<Number>" is displayed in tree view
    And Edit Passport Details"<Number1>","<CountryOfIssue1>" and Verify error msg
    And Edit Passport Details"<Number2>","<CountryOfIssue1>" and Verify
    And Verify "<Number2>" is displayed in tree view

    Examples: 
      | Number1     | CustomerID | CustomerType | Number   | CountryOfIssue | Number2   | CountryOfIssue1 |
      | 22345678910 |  110716558 | Non-Personal | 12345678 | India          | 123456789 | United Kingdom  |
      | 22345678910 |  114131021 | Personal     | 12345678 | India          | 123456789 | United Kingdom  |
  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-18199 @TMENDURE-20981 @Regression @Drop1Set2
  Scenario Outline: TC014-Nationality Field mandatory on Customer and Associated party summary (Passport)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<AssociatedPartyName>","<AssociatedPartyType>"
    And Delete existing data
    Then Verify Number Field is mandatory in AddPassport popup
    And Select "United Kingdom" in CountryOfIssue and Verify Number Field is Nine Digit
    When Add passport Details"<Number>","<CountryOfIssue>" and Verify
    Then Verify "<Number>" is displayed in tree view
    And Edit Passport Details"<Number1>","<CountryOfIssue1>" and Verify error msg
    And Edit Passport Details"<Number2>","<CountryOfIssue1>" and Verify
    And Verify "<Number2>" is displayed in tree view

    Examples: 
      | Number1     | AssociatedPartyName | AssociatedPartyType | Number   | CountryOfIssue | Number2   | CountryOfIssue1 |
      | 12345678910 | AutomationTest1     | Personal            | 12345678 | India          | 123456789 | United Kingdom  |
      | 12345678910 | automationtest21    | Corporate           | 12345678 | India          | 123456789 | United Kingdom  |

  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-17210 @TMENDURE-19496 @Drop1
  Scenario Outline: TC015 - Additions/Removals to Customer Address Type for personal/Non-Personal customers & Disclosure(Non-Consent Case)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in Address popup
    And Verify "Accommodation","Home","Other","Registered","Trading" and "Unknown" values present in AddressType
    When Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<AddressType>"
    And Edit address detaiils"<CurrentAddress_1>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>","<AddressType_1>" and "<AddressLine1>"
    Then Verify the address detatils"<CurrentAddress_1>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>"and "<AddressType_1>" & AddressType ddn
    And verify "<AddressType_1>" is not present in tree view
    When Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<AddressType>"
    And Edit address detaiils"<CurrentAddress_1>","<AddressLine1_2>","<AddressLine2_1>","<Zip_1>","<AddressType_2>" and "<AddressLine1>"
    Then Verify the address detatils"<CurrentAddress_1>","<AddressLine1_2>","<AddressLine2_1>","<Zip_1>"and "<AddressType_2>" & AddressType ddn
    And verify "<AddressType_2>" is not present in tree view
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<AddressType_1>" for other Customer
    And Edit address detaiils"<CurrentAddress_2>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>","<AddressType>" and "<AddressLine1>"
    Then Verify the address detatils"<CurrentAddress_2>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>"and "<AddressType>" & AddressType ddn
    And verify "<AddressType_1>" is not present in tree view
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate Subject Details for other customer"<CustomerType>"
    Then Verify "Accommodation","Home","Other","Registered","Trading","Unknown" values present & update"<AddressType_3>"
    And Verify "Accommodation","Home","Other","Registered","Trading","Unknown" values present & update"<AddressType1_3>" for other Customer
    And Verify Updated AddressType in disclosure is not reflected in Customer Screen"<AddressType>","<Party>"
    And Verify Updated AddressType in customer screen is not reflected in Disclosure
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    

    Examples: 
    | Zip_1  | Zip    | AddressLine2_1 | AddressLine2 | RequestDefence | Party    | LEAInterestLocation | KnownLEAInterest | CustomerName    | CustomerType | Consent | CurrentAddress | CurrentAddress_2 | AddressLine1 | AddressLine1_2 | AddressType_3 | AddressType | CurrentAddress_1 | AddressLine1_1 | AddressType_1 | AddressType_2 | CaseType   | CASE_DESCRIPTION            | CustomerID     | Bank_Sort_Code | SuccessMessage                         |
    | 654321 | 123456 | xyz            | abcd         |                | Customer |                     | No               | UT_CUS_005_NAME | Personal     |         | Yes            | Unknown          |          123 |            111 | Unknown       | Home        | No               |            321 | Registered    | Registered    | Manual SAR | Automation Case Discription | UT_CUS_006_REF |         111111 | CFG-20009 - Workflow action completed. |
    | 654321 | 123456 | xyz            | abcd         |                | Customer |                     | No               | UT_CUS_194_NAME | Non-Personal |         | Yes            | Unknown          |          123 |            111 | Unknown       | Home        | No               |            321 | Registered    | Registered    | Manual SAR | Automation Case Discription | UT_CUS_192_REF |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-17210 @TMENDURE-19496
  Scenario Outline: TC016 - Additions/Removals to Customer Address Type for personal/Non-Personal customers
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify User is unable to enter more than 100 charcters in AddressLine Fields and State Field"<CurrentAddress>","<AddressType>"
    And Verify User is unable to enter more than 20 charcters in Zip/postal code field"<CurrentAddress>","<AddressType>"
    And Verify Valid from and To Date Error message"<CurrentAddress>","<AddressType>"
    And Validate Copy button functionality in Edit address popup screen"<CurrentAddress>","<AddressType>"

    Examples: 
      | CustomerName    | CustomerType | CurrentAddress | AddressType |
      | UT_CUS_005_NAME | Personal     | Yes            | Home        |

  #----------------------->Author Prasanth  BAE
  @LBGAML-17211 @TMENDURE-19497 @Drop1
  Scenario Outline: TC017 - Additions/Removals to Associated Parties Address Type for personal/Corporate & Disclosure(Non-Consent Case)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in Address popup
    And Verify "Accommodation","Home","Other","Registered","Trading" and "Unknown" values present in AddressType
    When Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<AddressType>"
    And Edit address detaiils"<CurrentAddress_1>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>","<AddressType_1>" and "<AddressLine1>"
    Then Verify the address detatils"<CurrentAddress_1>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>"and "<AddressType_1>" & AddressType ddn
    And verify "<AddressType_1>" is not present in tree view
    When Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<AddressType>"
    And Edit address detaiils"<CurrentAddress_1>","<AddressLine1_2>","<AddressLine2_1>","<Zip_1>","<AddressType_2>" and "<AddressLine1>"
    Then Verify the address detatils"<CurrentAddress_1>","<AddressLine1_2>","<AddressLine2_1>","<Zip_1>"and "<AddressType_2>" & AddressType ddn
    And verify "<AddressType_2>" is not present in tree view
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkAssociatedPartyToCase "<CustomerName2>","<CustomerType>"
    And Delete existing Associated party data after link
    And Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<AddressType_1>" for other Party
    And Edit address detaiils"<CurrentAddress_2>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>","<AddressType>" and "<AddressLine1>"
    Then Verify the address detatils"<CurrentAddress_2>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>"and "<AddressType>" & AddressType ddn
    And verify "<AddressType_1>" is not present in tree view
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate Subject Details for other customer"<CustomerType>"
    Then Verify "Accommodation","Home","Other","Registered","Trading","Unknown" values present & update"<AddressType>"
    And Verify "Accommodation","Home","Other","Registered","Trading","Unknown" values present & update"<AddressType1>" for other Customer
    And Verify Updated AddressType in disclosure is not reflected in Customer Screen"<AddressType_3>","<Party>"
    And Verify Updated AddressType in customer screen is not reflected in Disclosure
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | Zip_1  | Zip    | AddressLine2_1 | AddressLine2 | RequestDefence | Party | LEAInterestLocation | KnownLEAInterest | CustomerName     | CustomerType | Consent | CurrentAddress | CurrentAddress_2 | AddressLine1 | AddressLine1_2 | AddressType_3 | AddressType | CurrentAddress_1 | AddressLine1_1 | AddressType_1 | AddressType_2 | CaseType   | CustomerName2    | Bank_Sort_Code | SuccessMessage                         |
      | 654321 | 123456 | xyz            | abcd         |                |       |                     | No               | AutomationTest1  | Personal     |         | Yes            | Unknown          |          123 |            111 | Unknown       | Home        | No               |            321 | Registered    | Registered    | Manual SAR | AutomationTest2  |         111111 | CFG-20009 - Workflow action completed. |
      | 654321 | 123456 | xyz            | abcd         |                |       |                     | No               | automationtest21 | Corporate    |         | Yes            | Unknown          |          123 |            111 | Unknown       | Home        | No               |            321 | Registered    | Registered    | Manual SAR | automationtest22 |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-19252 @Regression @Drop1
  Scenario Outline: TC018 - Limit information brought to disclosure related to Utility Account, Vehicles, Passes and NHS information for Cusutomers personal\Non-personal
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify"Car Registration","National Health Service Number" and "Pass ID Number" is present in InformationType
    When Add "<InformationType>" and "<Value>"
    And Add "<InformationType1>" and "<Value>"
    And Add "<InformationType2>" and "<Value>"
    Then Verify "Utility Bill/Bank Statement" is present in IdType under OtherIdentification"<CustomerType>"
    When Add"<IdType>","<IdNumber>" and "<IdDetail>" in OtherIdentification"<CustomerType>"
    And link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    Then Verify"Car Registration","National Health Service Number" and "Pass ID Number" is present in InformationType for other Customer
    When Add "<InformationType>" and "<Value>"
    And Add "<InformationType1>" and "<Value>"
    And Add "<InformationType2>" and "<Value>"
    Then Verify "Utility Bill/Bank Statement" is present in IdType under OtherIdentification"<CustomerType>"
    When Add"<IdType>","<IdNumber>" and "<IdDetail>" in OtherIdentification"<CustomerType>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Subject Details for other customer"<CustomerType>"
    Then Verify car registration,NHS number,Pass Id,UtilityBill/Bank statement links are not present
    And Verify car registration,NHS number,Pass Id,UtilityBill/Bank statement links are not present for other customer
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | RequestDefence | KnownLEAInterest | LEAInterestLocation | Consent | CustomerName    | CustomerType | InformationType  | InformationType1               | InformationType2 | Value  | IdType                      | IdNumber | IdDetail | CaseType   | CASE_DESCRIPTION            | CustomerID     | Bank_Sort_Code | SuccessMessage                         |
      |                | No               |                     |         | UT_CUS_007_NAME | Personal     | Car Registration | National Health Service Number | Pass ID Number   | 123456 | Utility Bill/Bank Statement |      123 |      123 | Manual SAR | Automation Case Discription | UT_CUS_008_REF |         111111 | CFG-20009 - Workflow action completed. |
      |                | No               |                     |         | UT_CUS_192_NAME | Non-Personal | Car Registration | National Health Service Number | Pass ID Number   | 123456 | Utility Bill/Bank Statement |      123 |      123 | Manual SAR | Automation Case Discription | UT_CUS_193_REF |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-19252 @Drop1 @Regression
  Scenario Outline: TC019-Limit information brought to disclosure related to Utility Account, Vehicles, Passes and NHS information for Cusutomers personal\Non-personal
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify"Car Registration","National Health Service Number" and "Pass ID Number" is present in InformationType
    When Add "<InformationType>" and "<Value>"
    And Add "<InformationType1>" and "<Value>"
    And Add "<InformationType2>" and "<Value>"
    Then Verify "Utility Bill/Bank Statement" is present in IdType under OtherIdentification"<CustomerType>"
    When Add"<IdType>","<IdNumber>" and "<IdDetail>" in OtherIdentification"<CustomerType>"
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkAssociatedPartyToCase "<CustomerName2>","<CustomerType>"
    And Delete existing Associated party data after link
    Then Verify"Car Registration","National Health Service Number" and "Pass ID Number" is present in InformationType for other Party
    When Add "<InformationType>" and "<Value>"
    And Add "<InformationType1>" and "<Value>"
    And Add "<InformationType2>" and "<Value>"
    Then Verify "Utility Bill/Bank Statement" is present in IdType under OtherIdentification"<CustomerType>"
    When Add"<IdType>","<IdNumber>" and "<IdDetail>" in OtherIdentification"<CustomerType>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate Subject Details for other customer"<CustomerType>"
    Then Verify car registration,NHS number,Pass Id,UtilityBill/Bank statement links are not present
    And Verify car registration,NHS number,Pass Id,UtilityBill/Bank statement links are not present for other customer
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | RequestDefence | KnownLEAInterest | LEAInterestLocation | Consent | CustomerName     | CustomerType | InformationType  | InformationType1               | InformationType2 | Value  | IdType                      | IdNumber | IdDetail | CaseType   | CustomerName2    | Bank_Sort_Code | SuccessMessage                         |
      |                | No               |                     |         | AutomationTest1  | Personal     | Car Registration | National Health Service Number | Pass ID Number   | 123456 | Utility Bill/Bank Statement |      123 |      123 | Manual SAR | AutomationTest2  |         111111 | CFG-20009 - Workflow action completed. |
      |                | No               |                     |         | automationtest21 | Corporate    | Car Registration | National Health Service Number | Pass ID Number   | 123456 | Utility Bill/Bank Statement |      123 |      123 | Manual SAR | automationtest22 |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25371 @LBGAML-19243 @Regression @Drop1Set2 
  Scenario Outline: TC020-Ability to add information relating to 'funds to fraud ledger, 'UK Nexus Activity', and 'Funds to Overseas'
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    Then verify Defence Request Details hyperlink is not present
    And Verify "","DAML","DATF","Threshold Variation" present in RequestDefence DropDown
    And Select "DAML" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Verify Mandatory fields in Defence Request Details
    When Validate Defence Request Details"DAML"
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    Then Select "DATF" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Verify Mandatory fields in Defence Request Details
    When Validate Defence Request Details"DATF"
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    Then Select "Threshold Variation" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    When Validate Reason
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    And Logout
    Examples: 
      | CustomerName    | CustomerType | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         | RequestDefence |
      | UT_CUS_009_NAME | Personal     | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. |                |
      | UT_CUS_189_NAME | Non-Personal | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. |                |

  #----------------------->Author Prasanth  BAE
 @LBGAML-25371 @LBGAML-19243 @Regression @Drop1Set2
  Scenario Outline: TC021-Ability to add information relating to 'funds to fraud ledger, 'UK Nexus Activity', and 'Funds to Overseas'
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate Reporting Details"<RequestDefence>"
    Then verify Defence Request Details hyperlink is not present
    And Verify "","DAML","DATF","Threshold Variation" present in RequestDefence DropDown
    And Select "DAML" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Verify Mandatory fields in Defence Request Details
    When Validate Defence Request Details"DAML"
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    Then Select "DATF" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Verify Mandatory fields in Defence Request Details
    When Validate Defence Request Details"DATF"
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    Then Select "Threshold Variation" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    When Validate Reporting Details"<RequestDefence1>"
    And Validate Reason
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
   
    Examples: 
      | RequestDefence1     | Consent | CustomerName     | CustomerType | CaseType   | Bank_Sort_Code | SuccessMessage                         | RequestDefence |
      | Threshold Variation |         | AutomationTest1  | Personal     | Manual SAR |         111111 | CFG-20009 - Workflow action completed. |                |
      | Threshold Variation |         | automationtest21 | Corporate    | Manual SAR |         111111 | CFG-20009 - Workflow action completed. |                |

  #----------------------->Author Prasanth  BAE
 @LBGAML-25373 @LBGAML-18250 @TMENDURE-20994 @Regression @Drop1Set2 
  Scenario Outline: TC022-LEA Interest Related fields for Main Party in disclosures for Personal/Non-Personal customers
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    Then Verify KnownLEAInterest & LEAInterestLocation is present in Main Subject
    And Verify KnownLEAInterest is set to No & LEAInterestLocation is null
    And Verify "","GBNI","Overseas" values present in LEAInterestLocation dropdown
    And Verify the Error Message when LEAInterestLocation dropdown is set to null"<CustomerType>"
    When Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Verify KnownLEAInterest & LEAInterestLocation is not present in Other Subject
    And Validate Subject Details for other customer"<CustomerType>"
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerName    | CustomerType | CustomerID     | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         | KnownLEAInterest | LEAInterestLocation | RequestDefence |
      | UT_CUS_010_NAME | Personal     | UT_CUS_011_REF | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | Yes              | Overseas            |                |
      | UT_CUS_194_NAME | Non-Personal | UT_CUS_195_REF | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | Yes              | Overseas            |                |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-18250 @TMENDURE-20994 @Regression @Drop1Set2  
  Scenario Outline: TC023-LEA Interest Related fields for Main Party in disclosures for Personal/Corporate Associated Parties
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkAssociatedPartyToCase "<AName>","<CustomerType>"
    And Delete existing Associated party data after link
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    Then Verify KnownLEAInterest & LEAInterestLocation is present in Main Subject
    And Verify KnownLEAInterest is set to No & LEAInterestLocation is null
    And Verify "","GBNI","Overseas" values present in LEAInterestLocation dropdown
    And Verify the Error Message when LEAInterestLocation dropdown is set to null"<CustomerType>"
    When Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Verify KnownLEAInterest & LEAInterestLocation is not present in Other Subject
    And Validate Subject Details for other customer"<CustomerType>"
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerName     | CustomerType | AName             | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         | KnownLEAInterest | LEAInterestLocation | RequestDefence |
      #| AutomationTest2  | Personal     | AutomationTest3   | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | Yes              | Overseas            |                |
      | automationtest22 | Corporate    | automationtest211 | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | Yes              | Overseas            |                |

  #----------------------->Author Prasanth  BAE
 @LBGAML-25371-1 @LBGAML-19241 @Regression @Drop1
  Scenario Outline: TC024-Ability to add supporting information related to future specified activity_Scenario Personal/Non-Personal customers
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    Then Select "<DestinationType>" and verify corresponding fielsd are enabled
    And Verify Mandatory fields "<DestinationType>"
    And Validate maximum legnth for the fileds"<DestinationType>"
    Then Select "<DestinationType1>" and verify corresponding fielsd are enabled
    And Verify Mandatory fields "<DestinationType1>"
    And Validate maximum legnth for the fileds"<DestinationType1>"
    And verify the error msg for fields Account Number,SortCode,IBAN,BIC
    Then Select "<DestinationType2>" and verify corresponding fielsd are enabled
    And Verify Mandatory fields "<DestinationType2>"
    And Validate maximum legnth for the fileds"<DestinationType2>"
    When Validate Reporting Details"<RequestDefence1>"
    Then Select "<DestinationType>" and verify corresponding fielsd are enabled
    And Verify Mandatory fields "<DestinationType>"
    And Validate maximum legnth for the fileds"<DestinationType>"
    Then Select "<DestinationType1>" and verify corresponding fielsd are enabled
    And Verify Mandatory fields "<DestinationType1>"
    And Validate maximum legnth for the fileds"<DestinationType1>"
    And verify the error msg for fields Account Number,SortCode,IBAN,BIC
    Then Select "<DestinationType2>" and verify corresponding fielsd are enabled
    And Verify Mandatory fields "<DestinationType2>"
    And Validate maximum legnth for the fileds"<DestinationType2>"
    And Validate Reporting Details"<RequestDefence2>"
    When Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    And Logout
    Examples: 
      | RequestDefence2     | DestinationType2 | DestinationType1 | CustomerName    | CustomerType | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         | KnownLEAInterest | LEAInterestLocation | RequestDefence | RequestDefence1 | DestinationType |
      | Threshold Variation | Description      | Account          | UT_CUS_012_NAME | Personal     | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | No               |                     | DAML           | DATF            | Address         |
      | Threshold Variation | Description      | Account          | UT_CUS_195_NAME | Non-Personal | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | No               |                     | DAML           | DATF            | Address         |

  #----------------------->Author Prasanth  BAE
 @LBGAML-25371 @LBGAML-19241 @Regression @Drop1
  Scenario Outline: TC025-Ability to add supporting information related to future specified activity_Scenario Personal/Corporate Parties
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate Reporting Details"<RequestDefence>"
    Then Select "<DestinationType>" and verify corresponding fielsd are enabled
    And Verify Mandatory fields "<DestinationType>"
    And Validate maximum legnth for the fileds"<DestinationType>"
    Then Select "<DestinationType1>" and verify corresponding fielsd are enabled
    And Verify Mandatory fields "<DestinationType1>"
    And Validate maximum legnth for the fileds"<DestinationType1>"
    And verify the error msg for fields Account Number,SortCode,IBAN,BIC
    Then Select "<DestinationType2>" and verify corresponding fielsd are enabled
    And Verify Mandatory fields "<DestinationType2>"
    And Validate maximum legnth for the fileds"<DestinationType2>"
    When Validate Reporting Details"<RequestDefence1>"
    Then Select "<DestinationType>" and verify corresponding fielsd are enabled
    And Verify Mandatory fields "<DestinationType>"
    And Validate maximum legnth for the fileds"<DestinationType>"
    Then Select "<DestinationType1>" and verify corresponding fielsd are enabled
    And Verify Mandatory fields "<DestinationType1>"
    And Validate maximum legnth for the fileds"<DestinationType1>"
    And verify the error msg for fields Account Number,SortCode,IBAN,BIC
    Then Select "<DestinationType2>" and verify corresponding fielsd are enabled
    And Verify Mandatory fields "<DestinationType2>"
    And Validate maximum legnth for the fileds"<DestinationType2>"
    And Validate Reporting Details"<RequestDefence2>"
    When Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | RequestDefence2     | DestinationType2 | DestinationType1 | CustomerName     | CustomerType | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         | KnownLEAInterest | LEAInterestLocation | RequestDefence | RequestDefence1 | DestinationType |
      | Threshold Variation | Description      | Account          | AutomationTest1  | Personal     | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | No               |                     | DAML           | DATF            | Address         |
      | Threshold Variation | Description      | Account          | automationtest21 | Corporate    | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | No               |                     | DAML           | DATF            | Address         |

  #---------------------->  Author Muthu BAE
  @LBGAML-19220 @TC-524889 @LBGAML-25377 @Regression @Drop1 @manual
  Scenario Outline: TC026 - Ability to initiate submission process in manual workflow (Customer)
    Given User logs into Netreveal Application"<UserName>"
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    When ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    When Validate Reporting Details"<RequestDefence>"
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And verify "Submit Disclosure" is present & after submit "Pending Submission" action is present
    And verify the Case Audit Log details"<UserName>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    And NavigateToGroupWorkAndAllDisclosures
    When Search Disclosure
    Then verify the Case Audit Log details"<UserName>"
   And Logout
    Examples: 
      | PassWord  | UserName         | CASE_DESCRIPTION            | CaseType         | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      | Password1 | teamleaderuk     | Automation Case Discription | AML - Manual SAR | UT_CUS_200%  | Non-Personal |         111111 | CFG-20009 - Workflow action completed. |
      | Password1 | techopsuk        | Automation Case Discription | AML - Manual SAR | UT_CUS_031%  | Personal     |         111111 | CFG-20009 - Workflow action completed. |
      | Password1 | l2investigatoruk | Automation Case Discription | AML - Manual SAR | UT_CUS_201%  | Non-Personal |         111111 | CFG-20009 - Workflow action completed. |

  #---------------------->  Author Muthu BAE
  @LBGAML-19220 @TC-524889 @LBGAML-25377 @Regression @Drop1
  Scenario Outline: TC027 - Ability to initiate submission process in manual workflow (Associated Party)
    Given User logs into Netreveal Application"<UserName>"
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And Create Disclosure
    When ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Reporting Details"<RequestDefence>"
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And verify "Submit Disclosure" is present & after submit "Pending Submission" action is present
    And verify the Case Audit Log details"<UserName>"
    And Logout
    Given User logs into Netreveal Application lbgdev User
    And NavigateToGroupWorkAndAllDisclosures
    When Search Disclosure
    Then verify the Case Audit Log details"<UserName>"

    Examples: 
      | PassWord  | UserName         | CaseType         | CustomerName     | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      | Password1 | teamleaderuk     | AML - Manual SAR | AutomationTest1  | Personal     |         111111 | CFG-20009 - Workflow action completed. |
      | Password1 | techopsuk        | AML - Manual SAR | AutomationTest1  | Personal     |         111111 | CFG-20009 - Workflow action completed. |
      | Password1 | l2investigatoruk | AML - Manual SAR | automationtest21 | Corporate    |         111111 | CFG-20009 - Workflow action completed. |

  #---------------------->  Author Muthu BAE
 @LBGAML-25371 @LBGAML-19240 @TC-526373 @Regression @Drop1  
  Scenario Outline: TC028 - Ability to pick between defence requested and threshold variation for Personal/Non Personal Customers
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    Then verify "consent Required"field is not present
    And verify "Request Defence or Threshold Variation" field is present
    And Verify "","DAML","DATF","Threshold Variation" present in RequestDefence DropDown
    And Select "DAML" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And without any value select and verify error message displayed
    And verify "Acquiring","Arranging" and "Conceal"Present
    And Validate Defence Request Details"DAML"
    And Select "DATF" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And without any value select and verify error message displayed
    And verify "Arranging","Concerned","Funding","Insuring" and "Possession"Present
    And Validate Defence Request Details"DATF"
    And Select "Threshold Variation" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Reporting Details"<RequestDefence>"
    And Select "" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Reporting Details"<RequestDefence1>"
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | RequestDefence1 | RequestDefence      | CASE_DESCRIPTION            | CaseType         | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      |                 | Threshold Variation | Automation Case Discription | AML - Manual SAR | UT_CUS_031%  | Personal     |         111111 | CFG-20009 - Workflow action completed. |
      #|                 | Threshold Variation | Automation Case Discription | AML - Manual SAR | UT_CUS_200%  | Non-Personal |         111111 | CFG-20009 - Workflow action completed. |

  #---------------------->  Author Muthu BAE
 @LBGAML-25371 @LBGAML-19240 @TC-526373 @Regression @Drop1 
  Scenario Outline: TC029 - Ability to pick between defence requested and threshold variation for Personal/Corporate Associated Parties
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then verify "consent Required"field is not present
    And verify "Request Defence or Threshold Variation" field is present
    And Verify "","DAML","DATF","Threshold Variation" present in RequestDefence DropDown
    And Select "DAML" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And without any value select and verify error message displayed
    And verify "Acquiring","Arranging" and "Conceal"Present
    And Validate Defence Request Details"DAML"
    And Select "DATF" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And without any value select and verify error message displayed
    And verify "Arranging","Concerned","Funding","Insuring" and "Possession"Present
    And Validate Defence Request Details"DATF"
    And Select "Threshold Variation" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Reporting Details"<RequestDefence>"
    And Select "" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Reporting Details"<RequestDefence1>"
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | RequestDefence1 | RequestDefence      | CaseType         | CustomerName     | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      |                 | Threshold Variation | AML - Manual SAR | AutomationTest1  | Personal     |         111111 | CFG-20009 - Workflow action completed. |
      |                 | Threshold Variation | AML - Manual SAR | automationtest21 | Corporate    |         111111 | CFG-20009 - Workflow action completed. |

  #---------------------->  Author Muthu BAE
  @LBGAML-25371 @LBGAML-19239 @TC-524874 @Regression @Drop1
  Scenario Outline: TC030 - Ability to pick between defence requested and threshold variation Personal/Non Personal Customers
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    Then verify "consent Required"field is not present
    And verify "Request Defence or Threshold Variation" field is present
    And Verify "","DAML","DATF","Threshold Variation" present in RequestDefence DropDown
    And Select "DAML" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Defence Request Details"DAML"
    And Select "DATF" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Defence Request Details"DATF"
    And Select "Threshold Variation" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Reporting Details"<RequestDefence>"
    And Select "" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Reporting Details"<RequestDefence1>"
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Then Download the Attached File & verify

    Examples: 
      | RequestDefence1 | RequestDefence      | CASE_DESCRIPTION            | CaseType         | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      |                 | Threshold Variation | Automation Case Discription | AML - Manual SAR | UT_CUS_200%  | Non-Personal |         111111 | CFG-20009 - Workflow action completed. |
      |                 | Threshold Variation | Automation Case Discription | AML - Manual SAR | UT_CUS_018%  | Personal     |         111111 | CFG-20009 - Workflow action completed. |

  #---------------------->  Author Muthu BAE
  @LBGAML-25371 @LBGAML-19239 @TC-524874 @Regression @Drop1
  Scenario Outline: TC031 - Ability to pick between defence requested and threshold variation Personal/Corporate Associated Parties
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then verify "consent Required"field is not present
    And verify "Request Defence or Threshold Variation" field is present
    And Verify "","DAML","DATF","Threshold Variation" present in RequestDefence DropDown
    And Select "DAML" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Defence Request Details"DAML"
    And Select "DATF" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Defence Request Details"DATF"
    And Select "Threshold Variation" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Reporting Details"<RequestDefence>"
    And Select "" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Reporting Details"<RequestDefence1>"
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Then Download the Attached File & verify

    Examples: 
      | RequestDefence1 | RequestDefence      | CASE_DESCRIPTION            | CaseType         | CustomerName     | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      |                 | Threshold Variation | Automation Case Discription | AML - Manual SAR | AutomationTest2  | Personal     |         111111 | CFG-20009 - Workflow action completed. |
      |                 | Threshold Variation | Automation Case Discription | AML - Manual SAR | automationtest21 | Corporate    |         111111 | CFG-20009 - Workflow action completed. |

  #---------------------->  Author Muthu BAE
  @LBGAML-25373 @LBGAML-18252 @TMENDURE-20996 @Drop1
  Scenario Outline: TC032 - NCA - IsAlias Field for otherParty_1_Personal/Non Personal Customers
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkCustomerToCase "<CustomerName>","<CustomerType>"
    And LinkCustomerToCase "<CustomerName1>","<CustomerType1>"
    And LinkCustomerToCase "<CustomerName2>","<CustomerType>"
    And Delete existing data after link
    And Create Disclosure
    Then verify "Related to Main As" field is not present in Disclosure
    And Verify "Alias of the Main Subject" Field is present in Disclosure
    And Verify "Alias of the Main Subject" Field is present and selected as "<yes>" in Disclosure
    And Verify "Alias of the Main Subject" Field is present and selected as "<No>" in Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate Subject Details for other customer"<CustomerType1>"
    And Validate Subject Details for other customer"<CustomerType>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Then Download the Attached File & verify
    And verify updated values in disclosure is not reflected in Customer Summary

    Examples: 
      | CustomerName     | CustomerType | CustomerName2 | CustomerName1 | CustomerType1 | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | CUST-CT-10101001 | Non-Personal | UT_CUS_189%   | UT_CUS_001%   | Personal      | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  #---------------------->  Author Muthu BAE
  @LBGAML-25373 @LBGAML-18252 @TMENDURE-20996  @Drop1
  Scenario Outline: TC033 - NCA - IsAlias Field for otherParty_2_Associated Party - Main Subject
    and Associated Party Personal/NonPersonal - Other Subject

    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkAssociatedPartyToCase "<AssociatedPartyName>","<AssociatedPartyType>"
    And LinkAssociatedPartyToCase "<AssociatedPartyName1>","<AssociatedPartyType1>"
    And LinkAssociatedPartyToCase "<AssociatedPartyName2>","<AssociatedPartyType>"
    And Delete existing data after link
    And Create Disclosure
    Then verify "Related to Main As" field is not present in Disclosure
    And Verify "Alias of the Main Subject" Field is present in Disclosure
    And Verify "Alias of the Main Subject" Field is present and selected as "<yes>" in Disclosure
    And Verify "Alias of the Main Subject" Field is present and selected as "<No>" in Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<AssociatedPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Other Informations
    When Validate Reporting Details"<>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Then Download the Attached File & verify
    And verify updated values in disclosure is not reflected in Associatedparty Summary"<AssociatedPartyName1>","<AssociatedPartyName2>"

    Examples: 
      | CASE_NAME | AssociatedPartyName | AssociatedPartyName1 | AssociatedPartyName2 | AssociatedPartyType | AssociatedPartyType1 | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Test      | AutomationTest3     | ABC                  | Bob Brown            | Personal            | Corporate            | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  #---------------------->  Author Muthu BAE
  @LBGAML-25373 @LBGAML-18252 @TMENDURE-20996  @Drop1
  Scenario Outline: TC034 - NCA - IsAlias Field for otherParty_3_CounterParty - Main Subject And CounterParty Personal/NonPersonal - Other Subject    Given User logs into Netreveal Application PP L2UKUser
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkCounterPartyToCase "<CounterPartyName>"
    And LinkCounterPartyToCase "<CounterPartyName1>"
    And LinkCounterPartyToCase "<CounterPartyName2>"
    And Delete existing data after link
    And Create Disclosure
    Then verify "Related to Main As" field is not present in Disclosure
    And Verify "Alias of the Main Subject" Field is present in Disclosure for counterparties
    And Verify "Alias of the Main Subject" Field is present and selected as "<No>" in Disclosure
    And Verify "Alias of the Main Subject" Field is present and selected as "<No>" in Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CounterPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Other Informations
    When Validate Reporting Details"<>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Then Download the Attached File & verify
    And verify updated values in disclosure is not reflected in CounterParties Summary

    Examples: 
      | CounterPartyName | CounterPartyType | CounterPartyName2  | CounterPartyName1 | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Akamaihd         | Non-Personal     | Bradley Williamson | Crutop            | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  #---------------------->  Author Muthu BAE
  @LBGAML-25373 @LBGAML-18252 @TMENDURE-20996  @Drop1
  Scenario Outline: TC035 - NCA - IsAlias Field for otherParty_4_Associated Party - Main Subject And Customer - Other Subject
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    Then VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkAssociatedPartyToCase "<AssociatedPartyName>","<AssociatedPartyType>"
    And LinkCustomerToCase "<CustomerName>","<CustomerType>"
    And LinkCustomerToCase "<CustomerName1>","<CustomerType1>"
    And Delete existing data after link
    And Create Disclosure
    Then verify "Related to Main As" field is not present in Disclosure
    And Verify "Alias of the Main Subject" Field is present in Disclosure for counterparties
    And Verify "Alias of the Main Subject" Field is present and selected as "<No>" in Disclosure
    And Verify "Alias of the Main Subject" Field is present and selected as "<No>" in Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<AssociatedPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Other Informations
    When Validate Reporting Details"<>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Then Download the Attached File & verify
    And verify updated values in disclosure is not reflected in CounterParties Summary

    Examples: 
      | CustomerName     | CustomerType | AssociatedPartyName | AssociatedPartyType | CustomerName1 | CustomerType1 | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | CUST-CT-10101010 | Non-Personal | ABC                 | Non-Personal        | UT_CUS_001%   | Personal      | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  #---------------------->  Author Muthu BAE
  #Pre-requisite:
  #Navigate to Group Work > All Disclosures,
  #Search for Disclosures in status Reported and Closed.
  #Note the Subject Names (Personal /Non-Personal Customer) in the Search Results.
   @LBGAML-25608 @LBGAML-25371 @LBGAML-18257 @TMENDURE-21001 @Regression @Drop1
  Scenario Outline: TC036 - NCA - SAR ID New Mandatory Field for Personal and Non Personal Customers
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    When ValidateReportingSource "<Bank_Sort_Code>"
    Then verify Previous Discloure Id is not present
    And Verify Related Reports sub section is collapsed on default
    And Verify all related repoort Field is present
    And Select "012123" in RelatedReport and Verify Error message
    And Select "12345" in RelatedReport and Verify Error message
    And Select "1234567890123" in RelatedReport and Verify Error message
    And Select "123123" in RelatedReport and Verify"<SuccessMessage>"
    And Select "12345678901" in RelatedReport and Verify"<SuccessMessage>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CASE_DESCRIPTION            | SuccessMessage                         | CaseType         | CustomerName | CustomerType | Bank_Sort_Code |
      | Automation Case Discription | CFG-20009 - Workflow action completed. | AML - Manual SAR | UT_CUS_200%  | Non-Personal |         111111 |
      | Automation Case Discription | CFG-20009 - Workflow action completed. | AML - Manual SAR | UT_CUS_032%  | Personal     |         111111 |

   @LBGAML-25608 @LBGAML-25371 @LBGAML-18257 @TMENDURE-21001 @Regression @Drop1
  Scenario Outline: TC037 - NCA - SAR ID New Mandatory Field for Personal/Corporate AssociatedParties
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<AssociatedPartyName>","<AssociatedPartyType>"
    And Delete existing data
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And Create Disclosure
    When ValidateReportingSource "<Bank_Sort_Code>"
    Then verify Previous Discloure Id is not present
    And Verify all related repoort Field is present
    And Select "012123" in RelatedReport and Verify Error message
    And Select "12345" in RelatedReport and Verify Error message
    And Select "1234567890123" in RelatedReport and Verify Error message
    And Select "123123" in RelatedReport and Verify"<SuccessMessage>"
    And Select "12345678901" in RelatedReport and Verify"<SuccessMessage>"
    And Validate Subject Details"<AssociatedPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Then Download the Attached File & verify

    Examples: 
      | CaseType         | AssociatedPartyName | AssociatedPartyType | Bank_Sort_Code | SuccessMessage                         |
      | AML - Manual SAR | automationtest21    | Corporate           |         111111 | CFG-20009 - Workflow action completed. |
      | AML - Manual SAR | AutomationTest1     | Personal            |         111111 | CFG-20009 - Workflow action completed. |

  # Author by Chandra
  @LBGAML-18248 @TMENDURE-20992 @Regression @Drop1
  Scenario Outline: TC038 - PEP Related Fields for Personal Associated Parties-Disclosure_Screen_Changes
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<AssociatedPartyName>","<AssociatedPartyType>"
    And Delete existing data
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkAssociatedPartyToCase "<AssociatedPartyName1>","<AssociatedPartyType>"
    And Delete existing Associated party data after link
    When User update PEP,PEPType details to Associated party
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    Then verify Is PEP and PEP UK or Overseas fields are displayed for "MainSubject"
    And verify "","Overseas" and "UK" values are present in ddn
    And Verify the default values for Is PEP and PEP UK or Overseas ddn
    And Verify the "<Error>" when Is PEP is selected as "Yes" & PEP UK or Overseas ddn as "" for "MainSubject"
    And Verify the "<error>" when Is PEP is selected as "No" & PEP UK or Overseas ddn as "<PEPType>" for "MainSubject"
    And Verify the "<error>" when Is PEP is selected as "No" & PEP UK or Overseas ddn as "<PEPType1>" for "MainSubject"
    And Verify the "<SuccessMessage>" when Is PEP is selected as "Yes" & PEP UK or Overseas ddn as "<PEPType1>" for "MainSubject"
    And Verify the "<SuccessMessage>" when Is PEP is selected as "Yes" & PEP UK or Overseas ddn as "<PEPType>" for "MainSubject"
    And verify Is PEP and PEP UK or Overseas fields are displayed for "OtherSubject"
    And verify "","Overseas" and "UK" values are present in ddn
    And Verify the default values for Is PEP and PEP UK or Overseas ddn for other Subject
    And Verify the "<Error>" when Is PEP is selected as "Yes" & PEP UK or Overseas ddn as "" for "OtherSubject"
    And Verify the "<error>" when Is PEP is selected as "No" & PEP UK or Overseas ddn as "<PEPType>" for "OtherSubject"
    And Verify the "<error>" when Is PEP is selected as "No" & PEP UK or Overseas ddn as "<PEPType1>" for "OtherSubject" 
    And Verify the "<SuccessMessage>" when Is PEP is selected as "Yes" & PEP UK or Overseas ddn as "<PEPType1>" for "OtherSubject"
    And Verify the "<SuccessMessage>" when Is PEP is selected as "Yes" & PEP UK or Overseas ddn as "<PEPType>" for "OtherSubject"
    And Validate Reporting Details"<>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
And Logout
    Examples: 
      |error|Error| AssociatedPartyType | AssociatedPartyName | AssociatedPartyName1 | SuccessMessage                         | Bank_Sort_Code |PEPType|PEPType1|
      |If a subject's 'Is PEP' value is marked as 'No' then a 'PEP UK or Overseas' value must not be specified|If a subject's 'Is PEP' value is marked as 'Yes' then a 'PEP UK Or Overseas' value must also be specified| Personal            | AutomationTest1     | AutomationTest3      | CFG-20009 - Workflow action completed. |         111111 |Overseas|UK|

  # Author by Chandra
  @LBGAML-18248 @TMENDURE-20992
  Scenario Outline: TC039 - PEP Related Fields for Personal Associated Parties_CDD/KYC Screen Changes
    Given User logs into Netreveal Application PP L1UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<AssociatedPartyName>","<AssociatedPartyType>"
    Then verify "PEP" and "PEP Type"fields are present
    And verify "","Overseas" and "Domestic" values are present in ddn
    And verify IsPEP is selected as "No"and verify PEP Type field is null
    And select "Yes" as PEP and "" as PEP Type and verify error message
    And select "Yes" as PEP and "<PEPType>"
    And Verify PEP TYpe  selected value is same in edit popup

    Examples: 
      | AssociatedPartyType | AssociatedPartyName | Bank_Sort_Code | PEPType  |
      | Personal            | AutomationTest3     |         111111 | Domestic |

  #------------------------ Author Chandra BAE
  @LBGAML-25373 @LBGAML-17306 @TMENDURE-19760 @Regression @Drop1
  Scenario Outline: TC040-PEP Related Fields for Personal Customers_Disclosure Screen Changes.
    Given User logs into Netreveal Application PP L2UKUser
    When CreateCaseFromHomePage
    And LinkCustomerToCase "<CustomerID>","<CustomerType>"
    And LinkCustomerToCase "<CustomerID1>","<CustomerType>"
    And Note PEP,PEP Type values
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    Then verify Is PEP and PEP UK or Overseas fields are displayed for "MainSubject"
    And verify "","Overseas" and "UK" values are present in ddn
    And Verify the default values for Is PEP and PEP UK or Overseas ddn
    And verify the error msg when Is PEP is selected as "Yes" & PEP UK or Overseas ddn as "" for "MainSubject"
    And verify the error msg when Is PEP is selected as "No" & PEP UK or Overseas ddn as "Overseas" for "MainSubject"
    And verify the error msg when Is PEP is selected as "No" & PEP UK or Overseas ddn as "UK" for "MainSubject"
    And Verify the "<successmessage>" when Is PEP is selected as "Yes" & PEP UK or Overseas ddn as "UK" for "MainSubject"
    And Verify the "<successmessage>" when Is PEP is selected as "Yes" & PEP UK or Overseas ddn as "Overseas" for "MainSubject"
    And verify Is PEP and PEP UK or Overseas fields are displayed for "OtherSubject"
    And verify "","Overseas" and "UK" values are present in ddn
    And Verify the default values for Is PEP and PEP UK or Overseas ddn for other Subject
    And verify the error msg when Is PEP is selected as "Yes" & PEP UK or Overseas ddn as "" for "OtherSubject"
    And verify the error msg when Is PEP is selected as "No" & PEP UK or Overseas ddn as "Overseas" for "OtherSubject"
    And verify the error msg when Is PEP is selected as "No" & PEP UK or Overseas ddn as "UK" for "OtherSubject"
    And Verify the "<successmessage>" when Is PEP is selected as "Yes" & PEP UK or Overseas ddn as "Uk" for "OtherSubject"
    And Verify the "<successmessage>" when Is PEP is selected as "Yes" & PEP UK or Overseas ddn as "Overseas" for "OtherSubject"
    And Validate Reporting Details"<>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<successmessage>"

    Examples: 
      | CustomerID | CustomerType | CustomerID1 | Bank_Sort_Code | successmessage                         |
      |    2000073 | Personal     |     2000074 |         111111 | CFG-20009 - Workflow action completed. |

  #-------------------------------------NCA DROP-2---------------------------------------------------------------------
  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-17202 @TMENDURE-19487 @Regression @Drop2
  Scenario Outline: TC001- Nationality Field Mandatory for Passport for Customer - Personal
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When Add passport Details"<Number>","<CountryOfIssue>"
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Add passport Details"<Number1>","<CountryOfIssue1>" and Verify for other Customer
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    Then Verify Passport information is displayed under other information on tree view for Main customers
    And Verify  Relabeled "Edit Other Information Item - Passport" is present
    And Verify Country Of Issue/Nationality field is present with Populated Value"<Customer>"
    And Verify  Passport Number is 9 digit when Country Of Issue/Nationality field as "United Kingdom"
    And Verify Further Information is max 200 character & Information Vlaue is 30 characters when Country Of Issue/Nationality field is other than "United Kingdom" for"<Customer>","<SuccessMessage>"
    When update"<Number1>","<CountryOfIssue1>" in disclosure for"<Customer>"
    And Validate Subject Details for other customer"<CustomerType>"
    And Verify Passport information is displayed under other information on tree view for other customer
    And Verify  Relabeled "Edit Other Information Item - Passport" is present
    And Verify Country Of Issue/Nationality field is present with Populated Value"<Customer1>"
    And Verify  Passport Number is 9 digit when Country Of Issue/Nationality field as "United Kingdom"
    And Verify Further Information is max 200 character & Information Vlaue is 30 characters when Country Of Issue/Nationality field is other than "United Kingdom" for"<Customer>","<SuccessMessage>"
    When update"<Number>","<CountryOfIssue>" in disclosure for"<Customer1>"
    Then Verify updated CountryOfIssue in disclosure is not reflected in customer Screen"<Number2>","<CountryOfIssue2>","<Party>"
    And Verify Updated CountryOfIssue in customer screen is not reflected in disclosure
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
        And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
And Logout
    Examples: 
      | Party    | Customer | Number   | CountryOfIssue | Number1 | CountryOfIssue1 | Number2 | CountryOfIssue2 | RequestDefence | Party    | LEAInterestLocation | KnownLEAInterest | CustomerName    | CustomerType | Consent | CaseType   | CASE_DESCRIPTION            | CustomerID     | Bank_Sort_Code | SuccessMessage                         |
      | Customer | Main     | 12345678 | AU             |  123456 | BD              |  100100 | AF              |                | Customer |                     | No               | UT_CUS_005_NAME | Personal     |         | Manual SAR | Automation Case Discription | UT_CUS_006_REF |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-17202 @TMENDURE-19487 @Regression @Drop2
  Scenario Outline: TC002-Nationality Field Mandatory for Passport for IFS Customer - Personal
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate other information other than Passport details
    And Verify the error msg on Mass Validate Subject
    Then Verify Passport information is displayed under other information on tree view for Main customers
    And Verify  Relabeled "Edit Other Information Item - Passport" is present
    And Verify COI/Nationality field is empty for IFS customer
    And Verify  Passport Number is 9 digit when Country Of Issue/Nationality field as "United Kingdom"
    When update"<Number>","<CountryOfIssue>" in disclosure for"<Customer>"
    And Verify Further Information is max 200 character & Information Vlaue is 30 characters when Country Of Issue/Nationality field is other than "United Kingdom" for"<Customer>","<SuccessMessage>"
    When update"<Number>","<CountryOfIssue>" in disclosure for"<Customer>"
    Then Verify updated CountryOfIssue in disclosure is not reflected in customer Screen
    When Mass validate Subject
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
        And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
And Logout
    Examples: 
      | Party    | Customer | Number   | CountryOfIssue | RequestDefence | LEAInterestLocation | KnownLEAInterest | CustomerName | CustomerType | Consent | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         |
      | Customer | Main     | 12345678 | AU             |                |                     | No               | Eve Lynch    | Personal     |         | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-17203 @Regression @Drop2
  Scenario Outline: TC003- Nationality Field Mandatory for Passport for Associated Party - Personal
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Add passport Details"<Number>","<CountryOfIssue>"
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkAssociatedPartyToCase "<CustomerName2>","<CustomerType>"
    And Delete existing Associated party data after link
    And Add passport Details"<Number1>","<CountryOfIssue1>" and Verify for other Party
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    Then Verify Passport information is displayed under other information on tree view for Main customers
    And Verify  Relabeled "Edit Other Information Item - Passport" is present
    And Verify Country Of Issue/Nationality field is present with Populated Value"<Customer>"
    And Verify  Passport Number is 9 digit when Country Of Issue/Nationality field as "United Kingdom"
    And Verify Further Information is max 200 character & Information Vlaue is 30 characters when Country Of Issue/Nationality field is other than "United Kingdom" for"<Customer>","<SuccessMessage>"
    When update"<Number1>","<CountryOfIssue1>" in disclosure for"<Customer>"
    And Validate Subject Details for other customer"<CustomerType>"
    And Verify Passport information is displayed under other information on tree view for other customer
    And Verify  Relabeled "Edit Other Information Item - Passport" is present
    And Verify Country Of Issue/Nationality field is present with Populated Value"<Customer1>"
    And Verify  Passport Number is 9 digit when Country Of Issue/Nationality field as "United Kingdom"
    And Verify Further Information is max 200 character & Information Vlaue is 30 characters when Country Of Issue/Nationality field is other than "United Kingdom" for"<Customer>","<SuccessMessage>"
    When update"<Number>","<CountryOfIssue>" in disclosure for"<Customer1>"
    Then Verify updated CountryOfIssue in disclosure is not reflected in customer Screen"<Number2>","<CountryOfIssue2>","<Party>"
    And Verify Updated CountryOfIssue in customer screen is not reflected in disclosure
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | Party | Customer | Number   | CountryOfIssue | Number1 | CountryOfIssue1 | Number2 | CountryOfIssue2 | RequestDefence | LEAInterestLocation | KnownLEAInterest | CustomerName    | CustomerType | Consent | CaseType   | CustomerName2   | Bank_Sort_Code | SuccessMessage                         |
      |       | Main     | 12345678 | AU             |  123456 | BD              |  100100 | AF              |                |                     | No               | AutomationTest1 | Personal     |         | Manual SAR | AutomationTest2 |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
   @LBGAML-25390-0 @LBGAML-19882
  Scenario Outline: TC004-Restrict the number of other parties that can be added to a disclosure to 50_1_l2uk
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search "<CustomerId>","<CustomerType>" & select 52 from that list
    And Create case from selected Customer"<CaseType>","<Consent>"
    And Create Disclosure
    Then verify count of other parties "51" and color is "#FF0000"
    When ValidateReportingSource "<Bank_Sort_Code>"
    And validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And Mass validate Subject
    Then verify error msg for exceeding other parties limit
    When Remove 2 other parties from disclosure
    Then verify count of other parties "49" and color is "#4A4D4E"
    And add other party to disclosure
    Then verify count of other parties "50" and color is "#4A4D4E"
    When Mass validate Subject
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerId | CustomerType | CaseType         | Consent | Bank_Sort_Code | SuccessMessage                         |
      | 1%         | Non-Personal | AML - Manual SAR |         |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
   @LBGAML-25390-0 @LBGAML-19882
  Scenario Outline: TC005-Restrict the number of other parties that can be added to a disclosure to 50_2_l1uk
    Given User logs into Netreveal Application PP L1UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search "<CustomerId>","<CustomerType>" & select 52 from that list
    And Create case from selected Customer"<CaseType>","<Consent>"
    And Create Disclosure
    Then verify count of other parties "51" and color is "#FF0000"
    When ValidateReportingSource "<Bank_Sort_Code>"
    And validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And Mass validate Subject
    Then verify error msg for exceeding other parties limit
    When Remove 2 other parties from disclosure
    Then verify count of other parties "49" and color is "#4A4D4E"
    And add other party to disclosure
    Then verify count of other parties "50" and color is "#4A4D4E"
    When Mass validate Subject
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And Logout
    And User logs into Netreveal Application PP L2UKUser
    And NavigateToGroupWorkAndAllDisclosures
    And Search Disclosure
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerId | CustomerType | CaseType         | Consent | Bank_Sort_Code | SuccessMessage                         |
      | 1%         | Non-Personal | AML - Manual SAR |         |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25390-0 @LBGAML-19882
  Scenario Outline: TC006-Restrict the number of other parties that can be added to a disclosure to 50_3_l1uk
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search "<CustomerId>","<CustomerType>" & select 40 from that list
    And Create case from selected Customer"<CaseType>","<Consent>"
    And NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And Link 12 Associated parties Current Case"<CustomerName1>","<CustomerType1>"
    And Create Disclosure
    Then verify count of other parties "51" and color is "#FF0000"
    When ValidateReportingSource "<Bank_Sort_Code>"
    When Mass validate Subject
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    Then verify error msg for exceeding other parties limit
    When Remove 2 other parties from disclosure
    Then verify count of other parties "49" and color is "#4A4D4E"
    And add other party to disclosure
    Then verify count of other parties "50" and color is "#4A4D4E"
    When Mass validate Subject
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And Logout
    And User logs into Netreveal Application PP L2UKUser
    And NavigateToGroupWorkAndAllDisclosures
    And Search Disclosure
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerType1 | CustomerName1 | CustomerId | CustomerType | CaseType         | Consent | Bank_Sort_Code | SuccessMessage                         |
      | Corporate     | T%            | 1%         | Non-Personal | AML - Manual SAR |         |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-20465 @Regression @Drop2
  Scenario Outline: TC007-Ability to include up to 3 nationalities in Edit Personal Subject, and disclose them for Personal Customer-1
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Make a note of the existing Nationality value
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify Nationality,Nationality2,Nationality3 ddn fields are present in step2 of Disclosure"Main"
    And Vrify dropdowns contains various contry values along with null & no duplicate values
    When update "<Nationality>","<Nationality2>","<Nationality3>" ddn values in disclosure"Main"
    And validate Address Details
    And Validate Subject Details for other customer"<CustomerType>"
    Then Verify Nationality,Nationality2,Nationality3 ddn fields are present in step2 of Disclosure""
    And Vrify dropdowns contains various contry values along with null & no duplicate values
    When update "<Nationality>","<Nationality2>","<Nationality3>" ddn values in disclosure""
    Then Verify updated ddn in disclosure is not reflected in customer screen"<Party>"
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | Nationality3 | Nationality2 | Nationality | Bank_Sort_Code | Party    | Customer | LEAInterestLocation | KnownLEAInterest | CustomerName    | CustomerType | Consent | CaseType   | CASE_DESCRIPTION            | CustomerID     | Bank_Sort_Code | SuccessMessage                         |
      | Denmark      | Bahamas      | Algeria     |         111111 | Customer | Main     |                     | No               | UT_CUS_015_NAME | Personal     |         | Manual SAR | Automation Case Discription | UT_CUS_016_REF |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-20465 @Regression @Drop2
  Scenario Outline: TC008-Ability to include up to 3 nationalities in Edit Personal Subject, and disclose them for Personal Associated Parties-2
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkAssociatedPartyToCase "<CustomerName2>","<CustomerType>"
    And Delete existing Associated party data after link
    And Make a note of the "<Nationality>" value for Parties
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify Nationality,Nationality2,Nationality3 ddn fields are present in step2 of Disclosure"Main"
    And Vrify dropdowns contains various contry values along with null & no duplicate values
    When update "<Nationality1>","<Nationality2>","<Nationality3>" ddn values in disclosure"Main"
    And Validate Subject Details for other customer"<CustomerType>"
    Then Verify Nationality,Nationality2,Nationality3 ddn fields are present in step2 of Disclosure""
    And Vrify dropdowns contains various contry values along with null & no duplicate values
    When update "<Nationality1>","<Nationality2>","<Nationality3>" ddn values in disclosure""
    Then Verify updated ddn in disclosure is not reflected in customer screen"<Nationality2>","<Nationality3>"
    And Verify updated Nationality in customer screen is not reflected in disclosure
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | Nationality | Nationality3 | Nationality2 | Nationality1 | Bank_Sort_Code | Party | Customer | LEAInterestLocation | KnownLEAInterest | CustomerName    | CustomerType | Consent | CaseType   | CASE_DESCRIPTION            | CustomerName2   | Bank_Sort_Code | SuccessMessage                         |
      | Algeria     | Denmark      | Bahamas      | Antarctica   |         111111 |       | Main     |                     | No               | AutomationTest2 | Personal     |         | Manual SAR | Automation Case Discription | AutomationTest3 |         111111 | CFG-20009 - Workflow action completed. |

  ###Author Muthu BAE ###
  @LBGAML-25373 @LBGAML-17200 @TMENDURE-19485 @Regression @Drop2 @Reg2
  Scenario Outline: TC009-Telephone Type to be Mandatory for_Personal/Non Personal Customers(Non-Consent Case)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in DrivingLicense popup
    When Add DrivingLicense details"<Number>"and "<Countryofissue>"
    Then Verify the DrivingLicense details"<Number1>"and "<Countryofissue1>","Main"
    And verify "<Countryofissue1>" is not present in DL tree view
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<AssociatedName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in DrivingLicense popup
    When Add DrivingLicense details"<Number1>"and "<Countryofissue1>"
    Then Verify the DrivingLicense details"<Number>"and "<Countryofissue>",""
    And verify "<Countryofissue>" is not present in DL tree view
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkCustomerToCase "<CustomerName>","<SuccessMessage>"
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify DrivingLicence information is displayed under other information on tree view for Main customers
    And Verify  Relabeled "Edit Other Information Item - Driving Licence" is present
    And verify DrivingLicense updated value reflected in disclosure for "Main"
    And verify duplicate values are not present in "<Country of issue>"
    And verify "Further Information"field acceptes maximum 200 character"Main"
    And update DrivingLicense details"<Number>"and "<Countryofissue>" for "Main"
    And Validate Subject Details for other customer"<CustomerType>"
    Then Verify DrivingLicence information is displayed under other information on tree view for AssociatedParty
    And Verify  Relabeled "Edit Other Information Item - Driving Licence" is present
    And verify DrivingLicense updated value reflected in disclosure for ""
    And verify duplicate values are not present in "<Country of issue>"
    And verify "Further Information"field acceptes maximum 200 character""
    And update DrivingLicense details"<Number1>"and "<Countryofissue1>" for ""
    And Verify updated values in disclosure is not reflected in Customer Associated Information Record "<Number2>","<Countryofissue2>" ,"<Party>"
    And Verify updated drivingLicence in Customer Summary is not reflected in Disclosure
    When Validate Subject Details for other customer"<CustomerType>"
    When validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | Party    | AssociatedName  | Consent | CustomerName | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | Number    | Number1   | Number2  | Countryofissue | Countryofissue1 | Countryofissue1 | CaseType         | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Customer | AutomationTest2 |         | UT_CUS_007%  | Personal     |                | No               |                     | 987654321 | 123456789 | 33333333 | AU             | BM              | KE              | AML - Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

 @LBGAML-25371-2 @LBGAML-20244 @Regression @Drop2 @Reg2 
  Scenario Outline: TC-010 NCA Prohibited act values provided in the report must be
    correct for the legislation the report is submitted under -Customer_1
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Select "DATF" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And verify "<Errormessage>" is present
    And Select "DAML" and "TerrorismAct2000" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And verify "<Errormessage>" is present
    And Select "DATF" and "TerrorismAct2000" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Select "DAML" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Select "Threshold Variation" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Other Informations
    When validate Address Details
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    And Logout
    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence |Errormessage |
      | Personal     | UT_CUS_012%  | CFG-20009 - Workflow action completed. |         111111 |                |Error 1      |

 @LBGAML-25371-2 @LBGAML-20244 @Regression @Drop2 @Reg2 
  Scenario Outline: Tc-011 NCA Prohibited act values provided in the report must be
    correct for the legislation the report is submitted under -Customer_1
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<AssociatedPartyName>","<AssociatedPartyType>"
    And Delete existing data
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<AssociatedPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Select "DATF" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And verify "<Errormessage>" is present
    And Select "DAML" and "TerrorismAct2000" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And verify "<Errormessage>" is present
    And Select "DATF" and "TerrorismAct2000" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Select "DAML" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Select "Threshold Variation" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    And Logout
    Examples: 
      | AssociatedPartyType | AssociatedPartyName | SuccessMessage                         | Bank_Sort_Code | RequestDefence |Errormessage|
      | Personal            | AutomationTest2     | CFG-20009 - Workflow action completed. |         111111 |                |Error 1      |

 @LBGAML-25371 @LBGAML-18256 @TMENDURE-21000 @Regression @Drop2 @Reg2
  Scenario Outline: Tc-012 New Summary Reason For Suspicion Textbox_1
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    Then verify summary Reason dropdown field is present
    And verify summary Reason dropdown field is mandatory field
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | Party    | Consent | CustomerName | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType         | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Customer |         | UT_CUS_009%  | Personal     |                | No               |                     | AML - Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

 @LBGAML-25371 @LBGAML-18256 @TMENDURE-21000 @Regression @Drop2 @Reg2
  Scenario: TC-013 NCA - New Summary Reason For Suspicion Textbox_2_Admin User
    Given User logs into Netreveal Application PP AdminUserName
    When NavigateToAdministrationAndMaintenanceAndLookupList
    And Verify "DISCLOSURE_SUMMARY" is present

  ##Author Muthu
 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2
  Scenario Outline: TC-014 Ability to add supporting information related to criminal/terrorist property - Disclosure Changes _1
    Disclosure Changes _1
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<AssociatedPartyName>","<AssociatedPartyType>"
    And Delete existing data
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
        When Validate Reporting Details"<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Defence Request Details"DAML"
    And verify new "Criminal/Terrorrist Properties" subsection is present
    And verify "Help"button is present and verify "Hint"
    And verify "Add item" button is present
    And verify "PropertyDescription","PropertyValue","PropertyCurrency"and"LocationType" mandatory fields are present
    And verify "PropertyDescription"mandatoryfield and maximum 2000 character
    And verify "PropertyValue"mandatoryfield and number value only
    And verify "PropertyCurrency" cannot be ""
    And verify "Address","Account"and"Description" values are present in "LocationType"Dropdown
    And Validate Subject Details"<AssociatedPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | AssociatedPartyType | AssociatedPartyName | SuccessMessage                         | Bank_Sort_Code | RequestDefence |
      | Personal            | AutomationTest2     | CFG-20009 - Workflow action completed. |         111111 |                |

 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2
  Scenario Outline: TC-015 Ability to add supporting information related to criminal/terrorist property - 'Location Type' = 'Address' - Add
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
        When Validate Reporting Details"<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Defence Request Details"DAML"
    And verify new "Criminal/Terrorrist Properties" subsection is present
    And verify "Help"button is present and verify "Hint"
    And verify "Add item" button is present
    And verify "PropertyDescription","PropertyValue","PropertyCurrency"and"LocationType" mandatory fields are present
    And select "Address" in LocationType dropdown and verify enabled fields
    And verify "AddressLines1","AddressLines2","<Country>"and"Zip/Postalcode"mandatory fields
    And verify "AddressLines3"and "city/Town/Country" non mandatory fields
    And verify "AddressLines1" mandatoryfield and maximum 50 characters
    And verify "AddressLines2" mandatoryfield and maximum 50 characters
    And verify "AddressLines3" mandatoryfield and maximum 50 characters
    And verify "City/Town/Country" mandatoryfield and maximum 50 characters
    And verify "Country" mandatoryfield and maximum 50 characters
    And verify "Zip/Postalcode" mandatoryfield and maximum 20 characters
    And update all mandatory fields
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   |

 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2 
  Scenario Outline: TC-016 Ability to add supporting information related to criminal/terrorist property - 'Location Type' = 'Address' - Edit
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    When ValidateReportingSource "<Bank_Sort_Code>"
        When Validate Reporting Details"<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Defence Request Details"DAML"
    And verify new "Criminal/Terrorrist Properties" subsection is present
    And verify "PropertyDescription","PropertyValue","PropertyCurrency"and"LocationType" mandatory fields are present
    And verify "PropertyDescription" field truncated 20 character
    And select "Address" in LocationType dropdown and verify enabled fields
    And update "<AddressLines1>","<AddressLines1>","<Country>"and"<ZipPostalcode>"mandatory fields
    And verify updated values reflected in Criminal/Terrorrist Property
    And verify LocationType Field is not Editable
    And verify non-mandatoryfield as Non mandatory
    And update "<AddressLines1>","<AddressLines2>","<Country>"and"<ZipPostalcode>"mandatory fields
    And verify delete field is working fine
    And Add 20 new "Criminal/TerrorristProperty"  data and selected "Address" dropdown field
    And verify 21st "Criminal/TerrorristProperty" is not added
    And verify delete field is working fine
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country | Country1 | AddressLines2 | AddressLines1 | ZipPostalcode | ZipPostalcode1 |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   | Aruba    | AddressLines2 | AddressLines1 | ZipPostal     | ZipPostalcode1 |

 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2 
  Scenario Outline: TC-017 Ability to add supporting information related to criminal/terrorist property - 'Location Type' = 'Account' - Add
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
        When Validate Reporting Details"<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Defence Request Details"DAML"
    And verify new "Criminal/Terrorrist Properties" subsection is present
    And verify "PropertyDescription","PropertyValue","PropertyCurrency"and"LocationType" mandatory fields are present
    And select "Account" in LocationType dropdown and verify enabled fields
    And without selecting any value and verify "errormessage"
    And verify "AccountNumber" non mandatoryfield and maximum 8 digit number
    And verify "Sortcode" non mandatoryfield and maximum 6 digit number
    And verify "BIC" non mandatoryfield and maximum 8-11 characters
    And verify "IBAN" non mandatoryfield and maximum 34 characters
    And verify "FinancialInstitutionName" non mandatoryfield and maximum 160 characters
    And verify "AccountName" non mandatoryfield and maximum 160 characters
    And verify "BuildingSocietyRollNumber" non mandatoryfield and maximum 18 characters
    And verify "OtherAcRef" non mandatoryfield and maximum 50 characters
    And verify "CustRefNum" non mandatoryfield and maximum 50 characters
    And verify "CryptoAssetLocation" non mandatoryfield and maximum 2000 characters
    And update all the values and verify updated values are reflected
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country | Country1 | AddressLines2 | AddressLines1 | ZipPostalcode | ZipPostalcode1 |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   | Aruba    | AddressLines2 | AddressLines1 | ZipPostal     | ZipPostalcode1 |

 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2 
  Scenario Outline: TC018- Ability to add supporting information related to criminal/terrorist property - 'Location Type' = 'Account' - Edit
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
        When Validate Reporting Details"<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Defence Request Details"DAML"
    And verify new "Criminal/Terrorrist Properties" subsection is present
    And verify "PropertyDescription","PropertyValue","PropertyCurrency"and"LocationType" mandatory fields are present
    And verify "PropertyDescription" field truncated 20 character
    And select "Account" in LocationType dropdown and verify enabled fields
    And update all the values and verify updated values are reflected tree view
    And verify "Account" updated values reflected in Criminal/Terrorrist Property
    And verify LocationType Field is not Editable
    And update all the mandatory fields
    And verify delete field is working fine
    And Add 20 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    And verify delete field is working fine
    Then Select "DATF" and "TerrorismAct2000" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And verify values are cleared
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country | Country1 | AddressLines2 | AddressLines1 | ZipPostalcode | ZipPostalcode1 |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   | Aruba    | AddressLines2 | AddressLines1 | ZipPostal     | ZipPostalcode1 |

 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2  
  Scenario Outline: TC019- Ability to add supporting information related to criminal/terrorist property -  'Location Type' = 'Description' - Add
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
        When Validate Reporting Details"<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Defence Request Details"DAML"
    And verify new "Criminal/Terrorrist Properties" subsection is present
    And verify "PropertyDescription","PropertyValue","PropertyCurrency"and"LocationType" mandatory fields are present
    And select "Description" in LocationType dropdown and verify enabled fields
    And verify "Description" non mandatoryfield and maximum 2000 characters
    And update "Description" values and verify updated values are reflected
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country | Country1 | AddressLines2 | AddressLines1 | ZipPostalcode | ZipPostalcode1 |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   | Aruba    | AddressLines2 | AddressLines1 | ZipPostal     | ZipPostalcode1 |

 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2
  Scenario Outline: TC020- Ability to add supporting information related tocriminal/terrorist property - 'Location Type' = 'Description' - Edit
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    When ValidateReportingSource "<Bank_Sort_Code>"
        When Validate Reporting Details"<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Defence Request Details"DAML"
    And verify new "Criminal/Terrorrist Properties" subsection is present
    And verify "PropertyDescription","PropertyValue","PropertyCurrency"and"LocationType" mandatory fields are present
    And verify "PropertyDescription" field truncated 20 character
    And select "Description" in LocationType dropdown and verify enabled fields
    And update "<Description>" mandatory fields
    And verify LocationType Field is not Editable
    And update "<Description>" mandatory fields
    And verify delete field is working fine
    And Add 20 new "Criminal/TerrorristProperty"  data and selected "Description" dropdown field
    And Add 21st "Criminal/TerrorristProperty" and verify "<ErrorMessage>"
    And verify delete field is working fine
    Then Select "DATF" and "TerrorismAct2000" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And verify values are cleared
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country | Country1 | AddressLines2 | AddressLines1 | ZipPostalcode | ZipPostalcode1 |
      | Personal     | UT_CUS_008%  | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   | Aruba    | AddressLines2 | AddressLines1 | ZipPostal     | ZipPostalcode1 |

   @LGAML-25351 @LBGAML-19251 @Tc-526583 @Regression @Drop2 @Reg2 
  Scenario Outline: TC021- 'Tax Reference' field to be pulled through to disclosure- Customer/Associated Party- Personal
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When Add TaxDetails
    Then Verify Tax details"<TaxPayerIdNumber>" was Null value
    When Add TaxDetails
    And Verify Tax details"<TaxPayerIdNumber>" was only 100 characters
    And Add Tax details"<TaxPayerIdNumber1>"
    And Verify Tax details"<TaxPayerIdNumber>" was Null value
    And Verify Edit Tax details"<TaxPayerIdNumber3>" was only 100 characters
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<AssociatedPartyName>","<CustomerType>"
    And Delete existing data
    When Add TaxDetails
    Then Verify Tax details"<TaxPayerIdNumber>" was Null value
    When Add TaxDetails
    And Verify Tax details"<TaxPayerIdNumber>" was only 100 characters
    And Add Tax details"<TaxPayerIdNumber1>"
    And Verify Tax details"<TaxPayerIdNumber>" was Null value
    And Verify Edit Tax details"<TaxPayerIdNumber2>" was only 100 characters
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkCustomerToCase "<CustomerName>","<SuccessMessage>"
    And Delete existing data after link
    And Create Disclosure
    Then verify "TaxPayerIdNumber" link is present
    And verify "InformationValue"mandatory and "OtherInfoForInformationType","FurtherInformation"non-Mandatory fields are present
    And Verify Tax details"<TaxPayerIdNumber>" was Null value in disclosure
    And Verify Tax details"<TaxPayerIdNumber>" was only 100 characters in disclosure
    And Update TaxDetails "<TaxPayerIdNumber2>","<TaxPayerIdNumber3>" in disclosure
    And Verify Updated TaxDetails in disclosure is not reflected in Customer Screen"<TaxDetails>"
    And Verify Updated TaxDetails in customer screen is not reflected in Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | TaxPayerIdNumber2 | TaxPayerIdNumber3 | CustomerName | CustomerType | AssociatedPartyName | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | TaxPayerIdNumber1 | TaxPayerIdNumber                                                                                      |
      |           2222222 |           3333333 | UT_CUS_004%  | Personal     | AutomationTest2     |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |           1234567 | 12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901 |
      |           2222222 |           3333333 | UT_CUS_189%  | Non-Personal | automationtest22    |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |           1234567 | 12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901 |

   @LBGAML-25390 @LBGAML-18259 @TMENDURE-21003 @Regression @Drop2 @Reg2
  Scenario Outline: TC022- NCA Control for partyInformation for legalEntity- AssociatedParty
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    And "AddOtherItemStandard"in other standard and select"<OfficialIDCard>","111111"
    And "AddOtherItemStandard"in other standard and select"<PassIDNumber>","222222"
    And "AddOtherItemStandard"in other standard and select"<DVLNumber>","333333"
    And "AddOtherItemStandard"in other standard and select"<NHSN>","444444"
    And "AddOtherItemStandard"in other standard and select"<NIN>","555555"
    When Add DrivingLicense details"123123123"and "<Countryofissue>"
    When Add passport Details"9876543","<CountryOfIssue1>"
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName2>","<CustomerType>"
    And Delete existing data
    And "AddOtherItemStandard"in other standard and select"<OfficialIDCard>","111111"
    And "AddOtherItemStandard"in other standard and select"<PassIDNumber>","222222"
    And "AddOtherItemStandard"in other standard and select"<DVLNumber>","333333"
    And "AddOtherItemStandard"in other standard and select"<NHSN>","444444"
    And "AddOtherItemStandard"in other standard and select"<NIN>","555555"
    When Add DrivingLicense details"6666666"and "<CountryOfIssue1>"
    When Add passport Details"77777777","<Countryofissue>"
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkAssociatedPartyToCase "<CustomerName>","<CustomerType>"
    And Create Disclosure
    And verify above created fields are present or not"<CustomerType>","<Party>"
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Reporting Details"<RequestDefence>"
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CountryOfIssue1 | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName     | CustomerType | CustomerName2    | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party           |
      #| DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | AutomationTest1  | Personal     | Yosuva Arulanthu |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | AssociatedParty |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | automationtest21 | Non-Personal | ABC              |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | AssociatedParty |

   @LBGAML-25390 @LBGAML-18259 @TMENDURE-21003 @Regression @Drop2 @Reg2 
  Scenario Outline: TC023- NCA Control for partyInformation for legalEntity- Customer
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And "AddOtherItemStandard"in other standard and select"<OfficialIDCard>","111111"
    And "AddOtherItemStandard"in other standard and select"<PassIDNumber>","222222"
    And "AddOtherItemStandard"in other standard and select"<DVLNumber>","333333"
    And "AddOtherItemStandard"in other standard and select"<NHSN>","444444"
    And "AddOtherItemStandard"in other standard and select"<NIN>","555555"
    When Add DrivingLicense details"123123123"and "<Countryofissue>"
    When Add passport Details"9876543","<CountryOfIssue1>"
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName2>","<CustomerType>"
    And Delete existing data
    And "AddOtherItemStandard"in other standard and select"<OfficialIDCard>","111111"
    And "AddOtherItemStandard"in other standard and select"<PassIDNumber>","222222"
    And "AddOtherItemStandard"in other standard and select"<DVLNumber>","333333"
    And "AddOtherItemStandard"in other standard and select"<NHSN>","444444"
    And "AddOtherItemStandard"in other standard and select"<NIN>","555555"
    When Add DrivingLicense details"6666666"and "<CountryOfIssue1>"
    When Add passport Details"77777777","<Countryofissue>"
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerName>","<SuccessMessage>"
    And Create Disclosure
    And verify above created fields are present or not"<CustomerType>","<Party>"
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    And Logout
    Examples: 
      | CountryOfIssue1 | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName | CustomerType | CustomerName2 | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_005%  | Personal     | UT_CUS_006%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_200%  | Non-Personal | UT_CUS_201%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

   @LBGAML-25587 @LBGAML-25392 @LBGAML-19879 @LBGAML-23798 @Regression @Drop2 @Reg2 
  Scenario Outline: TC024-New main party manual transactions section_1_Main party manual transaction_3D(ADD)
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And Create Disclosure
    And verify "Step 3D: Main Party Manual Transaction" section
    And verify "+"icon is present and hint message "Add","3D"
    And "Main Party Manual Transaction","Main Party Account Information"and"Other Party Account Information"are displayed in "Add" "3d"
    And "Original Amount","Origination Currency","Transaction Date/Time","Transaction Type","Payment Card Number","Debit/Credit","ISIN","ISIN Exchange","Other Party Subject","Other Party Subject ID","Further Information"are present
    And verify "OriginalAmount" cannot be "" and be "0.001"
    And verify "OriginationCurrency"dropdown cannot be "" in "Add""3D"
    And verify "Transaction Date/Time" field cannot be "" in "Add","3D"
    And verify "TransactionType" dropdown and cannot be "" and verify dropdown values
    And verify "PaymentCardNumber" field and verify error message
    And verify "PaymentcardNumber" field and verify "<SuccessMessage>" in "Add","3D"
    And verify "Debit/Credit"dropdown cannot be "" and verify dropdown values in "Add","3D"
    And verify "ISIN" field and verify error message
    And verify "OtherPartySubject" dropdown and verify error message in "Add","3D"
    And verify "OtherPartySubjectId" Non-Editable field
    And delete main party in "Add","3D"
    And verify "FurtherInformation" field only enter 200 character in "Add","3D"
    And delete main party in "Add","3D"
    And verify updated "FurtherInformation" value reflected in Edit
    And verify "Main Party Account Information" section is present in "Add","3D"
    And verify "MainPartyAccountInformation" section "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference"are present
    And verify "Type" Dropdown field and verify values
    And select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 1>" and update all values
    And select "Type 2 FI Name, Acc. Name and Customer Ref. No." and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 2>" and update all values
    And select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 3>" and update all values
    And select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 4>" and update all values
    And select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 5>" and update all values
    And select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 6>" and update all values
    And select "Type 7 Crypto Wallet Address and Crypto Coin" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 7>" and update all values
    And delete main party in "Add","3D"
    And verify "FinancialInstituionName" field only enter 160 character
    And delete main party in "Add","3D"
    And verify updated "FinancialInstituionName" value reflected in Edit
    And verify "AcccountName" field only enter 160 character
    And delete main party in "Add","3D"
    And verify updated "AcccountName" value reflected in Edit
    And verify "AccountNumber" field only enter 8 character
    And delete main party in "Add","3D"
    And verify updated "AccountNumber" value reflected in Edit
    And verify "Sortcode" field only enter 6 character
    And delete main party in "Add","3D"
    And verify updated "Sortcode" value reflected in Edit
    And verify "BuildiingSocietyRollNumber" field only enter 18 character
    And delete main party in "Add","3D"
    And verify updated "BuildiingSocietyRollNumber" value reflected in Edit
    And verify "IBAN" field only enter 11 character
    And delete main party in "Add","3D"
    And verify updated "IBAN" value reflected in Edit
    And verify "BIC" field only enter 11 character
    And delete main party in "Add","3D"
    And verify updated "BIC" value reflected in Edit
    And verify "OtherAcRef" field only enter 50 character
    And delete main party in "Add","3D"
    And verify updated "OtherAcRef" value reflected in Edit
    And verify "CustomerRefNum" field only enter 50 character
    And delete main party in "Add","3D"
    And verify updated "CustomerRefNum" value reflected in Edit
    And verify "Other Party Account Information" section
    And verify "Other Party Account Information" section "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference"are present
    And verify "Type" Dropdown field and verify values
    And select "Type 1 Acc. No., Sort Code, FI Name (opt.) and Acc. Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 1>" and update all values
    And select "Type 2 Customer Ref. No. Acc. Name (opt.), Acc. No. (opt.), Sort Code (opt.), FI Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 2>" and update all values
    And select "Type 3 Building Soc. Roll No, Acc. Name (opt.), FI Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 3>" and update all values
    And select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 4>" and update all values
    And select "Type 5 Other Acc. Ref., Acc. Name (opt.), FI Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 5>" and update all values
    And select "Type 6 Crypto Wallet, Crypto Coin" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 6>" and update all values
    And delete main party in "Add","3D"
    And verify "FinancialInstituionName1" field only enter 160 character
    And delete main party in "Add","3D"
    And verify "AcccountName1" field only enter 160 character
    And delete main party in "Add","3D"
    And verify "AccountNumber1" field only enter 8 character
    And delete main party in "Add","3D"
    And verify "Sortcode1" field only enter 6 character
    And delete main party in "Add","3D"
    And verify "BuildiingSocietyRollNumber1" field only enter 18 character
    And delete main party in "Add","3D"
    And verify "IBAN1" field only enter 11 character
    And delete main party in "Add","3D"
    And verify "BIC1" field only enter 11 character
    And delete main party in "Add","3D"
    And verify "OtherAcRef1" field only enter 50 character
    And delete main party in "Add","3D"
    And verify "CustomerRefNum1" field only enter 50 character
    And delete main party in "Add","3D"
    And verify "CryptoWalletAddress1" field only enter 100 character
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    And Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
And Logout
    Examples: 
      | CustomerType | CustomerName | CustomerID  | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | ErrorMessage                                                                                                                                                 |  | Type1                                             | Type2                                           | Type3                                                               | Type4                                                                                   | Type5                                                                    | Type6                                                       | Type7                                        |
      | Non-Personal     | Hscripts     | UT_CUS_191_REF | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | WRNDISC041 - The Type combination selected requires certain fields to be provided. Please refer to the Type field description for details of what to provide |  | Type 1 FI Name, Acc. Name, Acc. No. and Sort Code | Type 2 FI Name, Acc. Name and Customer Ref. No. | Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No. | Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.) | Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.) | Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.) | Type 7 Crypto Wallet Address and Crypto Coin |

 @LBGAML-25392 @LBGAML-19879 @Regression @Drop2 @Reg2 
  Scenario Outline: TC025-New main party manual transactions section_1_Main party manual transaction_3D(Edit)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And Create Disclosure
    When Add Values in "MainPartyAccountInformation" section
    And verify Entered values are reflected in edit
    And verify "+"icon is present and hint message "","3D"
    And "Main Party Manual Transaction","Main Party Account Information"and"Other Party Account Information"are displayed in "Edit" "3d"
    And "Original Amount","Origination Currency","Transaction Date/Time","Transaction Type","Payment Card Number","Debit/Credit","ISIN","ISIN Exchange","Other Party Subject","Other Party Subject ID","Further Information"are present
    And verify "OriginalAmount" cannot be "" and be "0.001"
    And verify "OriginationCurrency"dropdown cannot be "" in "Edit""3D"
    And verify "Transaction Date/Time" field cannot be "" in "Edit","3D"
    And verify "TransactionType" dropdown and cannot be "" and verify dropdown values
    And verify "PaymentCardNumber" field and verify error message
    And verify "PaymentcardNumber" field and verify "<SuccessMessage>" in "Edit","3D"
    And verify "Debit/Credit"dropdown cannot be "" and verify dropdown values in "Edit","3D"
    And verify "ISIN" field and verify error message
    And verify "OtherPartySubject" dropdown and verify error message in "Edit","3D"
    And verify "OtherPartySubjectId" Non-Editable field
    And verify "FurtherInformation" field only enter 200 character in "Edit","3D"
    And verify "Main Party Account Information" section is present in "Add","3D"
    And verify "MainPartyAccountInformation" section "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference"are present
    And verify "Type" Dropdown field and verify values
    And select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 1>" and update all values
    And select "Type 2 FI Name, Acc. Name and Customer Ref. No." and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 2>" and update all values
    And select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 3>" and update all values
    And select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 4>" and update all values
    And select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 5>" and update all values
    And select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 6>" and update all values
    And select "Type 7 Crypto Wallet Address and Crypto Coin" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 7>" and update all values
    And delete main party in "Edit","3D"
    And verify "FinancialInstituionName" field only enter 160 character
    And delete main party in "Edit","3D"
    And verify "AcccountName" field only enter 160 character
    And delete main party in "Edit","3D"
    And verify "AccountNumber" field only enter 8 character
    And delete main party in "Edit","3D"
    And verify "Sortcode" field only enter 6 character
    And delete main party in "Edit","3D"
    And verify "BuildiingSocietyRollNumber" field only enter 18 character
    And delete main party in "Edit","3D"
    And verify "IBAN" field only enter 11 character
    And delete main party in "Edit","3D"
    And verify "BIC" field only enter 11 character
    And delete main party in "Edit","3D"
    And verify "OtherAcRef" field only enter 50 character
    And delete main party in "Edit","3D"
    And verify "CustomerRefNum" field only enter 50 character
    And delete main party in "Edit","3D"
    And verify "Other Party Account Information" section
    And verify "Other Party Account Information" section "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference"are present
    And verify "Type" Dropdown field and verify values
    And select "Type 1 Acc. No., Sort Code, FI Name (opt.) and Acc. Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 1>" and update all values
    And select "Type 2 Customer Ref. No. Acc. Name (opt.), Acc. No. (opt.), Sort Code (opt.), FI Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 2>" and update all values
    And select "Type 3 Building Soc. Roll No, Acc. Name (opt.), FI Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 3>" and update all values
    And select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 4>" and update all values
    And select "Type 5 Other Acc. Ref., Acc. Name (opt.), FI Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 5>" and update all values
    And select "Type 6 Crypto Wallet, Crypto Coin" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 6>" and update all values
    And delete main party in "Edit","3D"
    And verify "FinancialInstituionName1" field only enter 160 character
    And delete main party in "Edit","3D"
    And verify "AcccountName1" field only enter 160 character
    And delete main party in "Edit","3C"
    And verify "AccountNumber1" field only enter 8 character
    And delete main party in "Edit","3D"
    And verify "Sortcode1" field only enter 6 character
    And delete main party in "Edit","3D"
    And verify "BuildiingSocietyRollNumber1" field only enter 18 character
    And delete main party in "Edit","3D"
    And verify "IBAN1" field only enter 11 character
    And delete main party in "Edit","3D"
    And verify "BIC1" field only enter 11 character
    And delete main party in "Edit","3D"
    And verify "OtherAcRef1" field only enter 50 character
    And delete main party in "Edit","3D"
    And verify "CustomerRefNum1" field only enter 50 character
    And delete main party in "Edit","3D"
    And verify "CryptoWalletAddress1" field only enter 100 character
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    And Validate Reporting Details"<RequestDefence>"
    And validate Address Details
        And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | CustomerID  | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | ErrorMessage                                                                                                                                                 |
      | Non-Personal     | Hscripts     | UT_CUS_191_REF | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | WRNDISC041 - The Type combination selected requires certain fields to be provided. Please refer to the Type field description for details of what to provide |

  #----------------------------------------------- Drop3------------------------------------------------------------------------------------
  #----------------------------------------------- Drop3------------------------------------------------------------------------------------
  #----------------------->Author Prasanth  BAE
   @LBGAML-25373 @LBGAML-21372 @Regression @Drop3
  Scenario Outline: TC001- Include Other Party Subject ID on Other Party Edit Screen (step 2)-Customer
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Verify Other Party subject id is not present in Main Customer
    And Verify Further information is non mandatory field and its length is 200 "<CustomerType>","<SuccessMessage>","<KnownLEAInterest>","<LEAInterestLocation>"for other customer
    And Verify Entered value in "<FurtherInformation>" is reflected after saving
    And validate Address Details
    And Verify Non-editable Other Party Subject id is populated in other Customer
    And Verify "Note: The Other Party Subject ID is a Disclosure specific unique identifier for the Other Party and should be used in conjunction with the Transactions Other Party Subject fields." is displayed
    And Verify Further information is non mandatory field and its length is 200 "<CustomerType>","<SuccessMessage>"
    And Verify Entered value in "<FurtherInformation>" is reflected after saving
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | FurtherInformation  | Customer | RequestDefence | Party    | LEAInterestLocation | KnownLEAInterest | CustomerName    | CustomerType | Consent | CaseType   | CASE_DESCRIPTION            | CustomerID     | Bank_Sort_Code | SuccessMessage                         |
      | abcdefghijklmnopqrs | Main     |                | Customer |                     | No               | UT_CUS_005_NAME | Personal     |         | Manual SAR | Automation Case Discription | UT_CUS_006_REF |         111111 | CFG-20009 - Workflow action completed. |
      | abcdefghijklmnopqrs | Main     |                | Customer |                     | No               | UT_CUS_190_NAME | Non-Personal |         | Manual SAR | Automation Case Discription | UT_CUS_191_REF |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-21372 @Regression @Drop3 
  Scenario Outline: TC002- Include Other Party Subject ID on Other Party Edit Screen (step 2)-Associate Party
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkAssociatedPartyToCase "<CustomerName2>","<CustomerType>"
    And Delete existing Associated party data after link
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Verify Other Party subject id is not present in Main Customer
    And Verify Further information is non mandatory field and its length is 200 "<CustomerType>","<SuccessMessage>","<KnownLEAInterest>","<LEAInterestLocation>"for other customer
    And Verify Entered value in "<FurtherInformation>" is reflected after saving
    And Verify Non-editable Other Party Subject id is populated in other Customer
    And Verify "Note: The Other Party Subject ID is a Disclosure specific unique identifier for the Other Party and should be used in conjunction with the Transactions Other Party Subject fields." is displayed
    And Verify Further information is non mandatory field and its length is 200 "<CustomerType>","<SuccessMessage>"
    And Verify Entered value in "<FurtherInformation>" is reflected after saving
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerName2    | FurtherInformation  | Customer | RequestDefence | Party    | LEAInterestLocation | KnownLEAInterest | CustomerName     | CustomerType | Consent | CaseType   | Bank_Sort_Code | SuccessMessage                         |
      | AutomationTest2  | abcdefghijklmnopqrs | Main     |                | Customer |                     | No               | AutomationTest1  | Personal     |         | Manual SAR |         111111 | CFG-20009 - Workflow action completed. |
      | automationtest22 | abcdefghijklmnopqrs | Main     |                | Customer |                     | No               | automationtest21 | Corporate    |         | Manual SAR |         111111 | CFG-20009 - Workflow action completed. |

  #--------------------------------- Drop 3 Author MUTHU-----------------------------------------------------------------#
  #----------------------------------------------------------------------------------------------------------#
  #----------------------------------------------------------------------------------------------------------#
  ##Author MUTHU
  @LBGAML-25587 @LBGAML-25392-1 @LBGAML-19877 @TC-531545 @LBGAML-23798 @Regression @Drop3 
  Scenario Outline: TC-03-New main party transactions section 3B
    Given User logs into Netreveal Application PP L2UKUser
    When CreateCaseFromHomePage
    And LinkTransactionsToCaseUsingId "<TransactionID>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"case"
    And LinkTransactionsToCaseUsingId "<TransactionID1>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"case"
    When Create Disclosure
    And verify "Step 3B: Main Party Manual Transaction" section
    And verify "+"icon is present and hint message "","3B"
    And "Main Party Transaction","Main Party Account Information"and"Other Party Account Information"are displayed in "Add" ""
    And "Original Amount","Origination Currency","Transaction Date/Time","Transaction Type","Payment Card Number","Debit/Credit","ISIN","ISIN Exchange","Other Party Subject","Other Party Subject ID","Further Information"are present
    And verify "OriginalAmount" cannot be "" and be "0.001"
    And verify "OriginationCurrency"dropdown cannot be "" in "Add""3B"
    And verify "Transaction Date/Time" field cannot be "" in "Add","3B"
    And verify "TransactionType" dropdown and cannot be "" and verify dropdown values
    And verify "PaymentCardNumber" field and verify error message
    And verify "PaymentcardNumber" field and verify "<SuccessMessage>" in "","3b"
    And verify "Debit/Credit"dropdown cannot be "" and verify dropdown values in "","3b"
    And verify "ISIN" field and verify error message
    And verify "OtherPartySubject" dropdown and verify error message in "","3b"
    And verify "OtherPartySubjectId" Non-Editable field
    And delete main party in "Add","3b"
    And verify "FurtherInformation" field only enter 200 character in "Add","3b"
    And delete main party in "Add","3b"
    And verify updated "FurtherInformation" value reflected in Edit
    And verify "Main Party Account Information" section is present in "Add","3b"
    And verify "MainPartyAccountInformation" section "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference"are present
    And verify "Type" Dropdown field and verify values
    And select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and verify enabled fields
    And clear values in "3b","Main" section
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 1>" and update all values
    And select "Type 2 FI Name, Acc. Name and Customer Ref. No." and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 2>" and update all values
    And select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 3>" and update all values
    And select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 4>" and update all values
    And select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 5>" and update all values
    And select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 6>" and update all values
    And select "Type 7 Crypto Wallet Address and Crypto Coin" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 7>" and update all values
    And verify "FinancialInstituionName" field only enter 160 character
    And delete main party in "Add","3b"
    And verify updated "FinancialInstituionName" value reflected in Edit
    And verify "AcccountName" field only enter 160 character
    And delete main party in "Add","3b"
    And verify updated "AcccountName" value reflected in Edit
    And verify "AccountNumber" field only enter 8 character
    And delete main party in "Add","3b"
    And verify updated "AccountNumber" value reflected in Edit
    And verify "Sortcode" field only enter 6 character
    And delete main party in "Add","3b"
    And verify updated "Sortcode" value reflected in Edit
    And verify "BuildiingSocietyRollNumber" field only enter 18 character
    And delete main party in "Add","3b"
    And verify updated "BuildiingSocietyRollNumber" value reflected in Edit
    And verify "IBAN" field only enter 11 character
    And delete main party in "Add","3b"
    And verify updated "IBAN" value reflected in Edit
    And verify "BIC" field only enter 11 character
    And delete main party in "Add","3b"
    And verify updated "BIC" value reflected in Edit
    And verify "OtherAcRef" field only enter 50 character
    And delete main party in "Add","3b"
    And verify updated "OtherAcRef" value reflected in Edit
    And verify "CustomerRefNum" field only enter 50 character
    And delete main party in "Add","3b"
    And verify updated "CustomerRefNum" value reflected in Edit
    And verify "Other Party Account Information" section
    And verify "Other Party Account Information" section "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference"are present
    And verify "Type" Dropdown field and verify values
    And select "Type 1 Acc. No., Sort Code, FI Name (opt.) and Acc. Name (opt.)" and verify enabled fields
    And clear values in "3b","Main" section
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 1>" and update all values
    And select "Type 2 Customer Ref. No. Acc. Name (opt.), Acc. No. (opt.), Sort Code (opt.), FI Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 2>" and update all values
    And select "Type 3 Building Soc. Roll No, Acc. Name (opt.), FI Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 3>" and update all values
    And select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 4>" and update all values
    And select "Type 5 Other Acc. Ref., Acc. Name (opt.), FI Name (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 5>" and update all values
    And select "Type 6 Crypto Wallet, Crypto Coin" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 6>" and update all values
    And delete main party in "Add","3b"
    And verify "FinancialInstituionName1" field only enter 160 character
    And delete main party in "Add","3b"
    And verify "AcccountName1" field only enter 160 character
    And delete main party in "Add","3b"
    And verify "AccountNumber1" field only enter 8 character
    And delete main party in "Add","3b"
    And verify "Sortcode1" field only enter 6 character
    And delete main party in "Add","3b"
    And verify "BuildiingSocietyRollNumber1" field only enter 18 character
    And delete main party in "Add","3b"
    And verify "IBAN1" field only enter 11 character
    And delete main party in "Add","3b"
    And verify "BIC1" field only enter 11 character
    And delete main party in "Add","3b"
    And verify "OtherAcRef1" field only enter 50 character
    And delete main party in "Add","3b"
    And verify "CustomerRefNum1" field only enter 50 character
    And delete main party in "Add","3b"
    And verify "CryptoWalletAddress1" field only enter 100 character
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    And Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Reason
    And Validate Other Informations
    And Mass validate Subject
And Logout
    Examples: 
     |TransactionID      |TransactionID1     |TransactionID2     |TransactionID3      | CustomerType | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | ErrorMessage                                                                                                                                                 |  | Type1                                             | Type2                                           | Type3                                                               | Type4                                                                                   | Type5                                                                    | Type6                                                       | Type7                                        |
     | CB_100263_0810_16 | CB_100263_0810_17 | CB_100376_1805_02 | CB_100376_1805_03  | Non-Personal | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | WRNDISC041 - The Type combination selected requires certain fields to be provided. Please refer to the Type field description for details of what to provide |  | Type 1 FI Name, Acc. Name, Acc. No. and Sort Code | Type 2 FI Name, Acc. Name and Customer Ref. No. | Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No. | Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.) | Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.) | Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.) | Type 7 Crypto Wallet Address and Crypto Coin |

 @LBGAML-25392 @LBGAML-19878 @TC-53005 @Regression @Drop3 
  Scenario Outline: TC004-New main party manual accounts section_1_Add, Edit and Remove Account Entries(3C)ADD
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create Disclosure
    And verify "Step 3C: Main Party Manual Accounts" section
    And verify "+"icon is present and hint message "Add","3C"
    And "Main Party Manual Account","Main Party Manual Account Information"and"Account Name"are displayed in "Add" "3C"
    And verify "Main Party Manual Account" section is present in "Add","3C"
    And verify "Main Party Manual Account" section "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference"are present
    And verify "Type" Dropdown field and verify values
    And select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and update all values ac "Add","3C"
    And without Entering any value and verify "<ErrorMessage>"
    And select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and update all values ac "Add","3C"
    And delete main party in "Add","3C"
    And select "Type 2 FI Name, Acc. Name and Customer Ref. No." and update all values ac "Add","3C"
    And without Entering any value and verify "<ErrorMessage>"
    And delete main party in "Add","3C"
    And select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and update all values ac "Add","3C"
    And without Entering any value and verify "<ErrorMessage>"
    And delete main party in "Add","3C"
    And select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and update all values ac "Add","3C"
    And without Entering any value and verify "<ErrorMessage>"
    And delete main party in "Add","3C"
    And select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and update all values ac "Add","3C"
    And without Entering any value and verify "<ErrorMessage>"
    And delete main party in "Add","3C"
    And select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and update all values ac "Add","3C"
    And without Entering any value and verify "<ErrorMessage>"
    And delete main party in "Add","3C"
    And select "Type 7 Crypto Wallet Address and Crypto Coin" and update all values ac "Add","3C"
    And without Entering any value and verify "<ErrorMessage>"
    And delete main party in "Add","3C"
    And verify "FinancialInstituionName2" field only enter 160 character ac
    And delete main party in "Add","3C"
    And verify updated "FinancialInstituionName2" value reflected in Edit
    And verify "AcccountName2" field only enter 160 character ac
    And delete main party in "Add","3C"
    And verify updated "AcccountName2" value reflected in Edit
    And verify "AccountNumber2" field only enter 8 character ac
    And delete main party in "Add","3C"
    And verify updated "AccountNumber2" value reflected in Edit
    And verify "Sortcode2" field only enter 6 character ac
    And delete main party in "Add","3C"
    And verify updated "Sortcode2" value reflected in Edit
    And verify "BuildiingSocietyRollNumber2" field only enter 18 character ac
    And delete main party in "Add","3C"
    And verify updated "BuildiingSocietyRollNumber2" value reflected in Edit
    And verify "IBAN2" field only enter 11 character ac
    And delete main party in "Add","3C"
    And verify updated "IBAN2" value reflected in Edit
    And verify "BIC2" field only enter 11 character ac
    And delete main party in "Add","3C"
    And verify updated "BIC2" value reflected in Edit
    And verify "OtherAcRef2" field only enter 50 character ac
    And delete main party in "Add","3C"
    And verify updated "OtherAcRef2" value reflected in Edit
    And verify "CustomerRefNum2" field only enter 50 character ac
    And delete main party in "Add","3C"
    And verify updated "CustomerRefNum2" value reflected in Edit
    And verify "Main Party Manual Account Information" section
    And verify "Main Party Manual Account Information" section "Account Balance","Opened On","Account Currency","Turnover Period","Turnover Suspicion","Balance Date Time","Closed On","Credit Turnover","Debit Turnover","Foreign Payment Sent","Foreign Payment Received",""are present
    And verify "Account Balance" field only and enter "0.001" value
    And delete main party in "Add","3C"
    And verify "Balance Date Time" field and enter futuredate
    And delete main party in "Add","3C"
    And verify "OpenedOn" field
    And delete main party in "Add","3C"
    And verify "ClosedOn" field
    And delete main party in "Add","3C"
    And verify "AccountCurrency" field
    And delete main party in "Add","3C"
    And verify "CreditTurnover" field and enter "110.01" value "3C"
    And delete main party in "Add","3C"
    And verify updated value reflected in "CreditTurnover" "110.01" value "3C"
    And verify "DebitTurnover" field and enter "110.01" value "3C"
    And delete main party in "Add","3C"
    And verify updated value reflected in "DebitTurnover" "110.01" value "3C"
    And verify "TurnoverPeriod" field only enter 30 character "3C"
    And delete main party in "Add","3C"
    And verify "TurnoverSuspicion" field only enter 200 character "3C"
    And delete main party in "Add","3C"
    And verify updated value reflected in "TurnoverSuspicion" "3C"
    And verify "ForeignPaymentSent" dropdown field
    And delete main party in "Add","3C"
    And verify "ForeignPaymentReceived" dropdown field
    And delete main party in "Add","3C"
    And delete all main party in "Add","3C"
    And Enter all values and "Cancel" verify values are not stored
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    And Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Reason
And Logout
    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | ErrorMessage                                                                                                                                                 |  | Type1                                             | Type2                                           | Type3                                                               | Type4                                                                                   | Type5                                                                    | Type6                                                       | Type7                                        |
      | Personal     | UT_CUS_028%  | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | CFG-10059 - There were validation errors, see below. |  | Type 1 FI Name, Acc. Name, Acc. No. and Sort Code | Type 2 FI Name, Acc. Name and Customer Ref. No. | Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No. | Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.) | Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.) | Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.) | Type 7 Crypto Wallet Address and Crypto Coin |

 @LBGAML-25392 @LBGAML-19878 @TC-53005 @Regression @Drop3 
  Scenario Outline: TC005-New main party manual accounts section_1_ Edit (3C)
    Given User logs into Netreveal Application PP L2UKUser
     When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create Disclosure
    When Add "Step3C" fields values
    Then verify "Step 3C: Main Party Manual Accounts" section
    And verify "+"icon is present and hint message "Edit","3C"
    And "Edit Main Party Manual Account","Main Party Manual Account Information"and"Account Name"are displayed in "Edit" "3C"
    And verify "Edit Main Party Manual Account" section is present in "Edit","3C"
    And verify "Edit Main Party Manual Account" section "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference"are present
    And verify "Type" Dropdown field and verify values
    And select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and update all values 
    And clear values in "3c" section
    And without Entering any value and verify "<ErrorMessage>"
    And select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and update all values ac "Add","3C"
    And delete main party in "Edit","3C"
    And select "Type 2 FI Name, Acc. Name and Customer Ref. No." and update all values 
    And without Entering any value and verify "<ErrorMessage>"
    And select "Type 2 FI Name, Acc. Name and Customer Ref. No." and update all values ac "Add","3C"
    And delete main party in "Edit","3C"
    And select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and update all values 
    And without Entering any value and verify "<ErrorMessage>"
    And select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and update all values ac "Add","3C"
    And delete main party in "Edit","3C"
    And select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and update all values 
    And without Entering any value and verify "<ErrorMessage>"
    And select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and update all values ac "Add","3C"
    And delete main party in "Edit","3C"
    And select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and update all values 
    And without Entering any value and verify "<ErrorMessage>"
    And select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and update all values ac "Add","3C"
    And delete main party in "Edit","3C"
    And select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and update all values 
    And without Entering any value and verify "<ErrorMessage>"
    And select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and update all values ac "Add","3C"
    And delete main party in "Edit","3C"
    And select "Type 7 Crypto Wallet Address and Crypto Coin" and update all values 
    And without Entering any value and verify "<ErrorMessage>"
    And select "Type 7 Crypto Wallet Address and Crypto Coin" and update all values ac "Add","3C"
    And delete main party in "Edit","3C"
    And verify "FinancialInstituionName2" field only enter 160 character ac
    And delete main party in "Edit","3C"
    And verify updated "FinancialInstituionName2" value reflected in Edit
    And verify "AcccountName2" field only enter 160 character ac
    And delete main party in "Edit","3C"
    And verify updated "AcccountName2" value reflected in Edit
    And verify "AccountNumber2" field only enter 8 character ac
    And delete main party in "Edit","3C"
    And verify updated "AccountNumber2" value reflected in Edit
    And verify "Sortcode2" field only enter 6 character ac
    And delete main party in "Edit","3C"
    And verify updated "Sortcode2" value reflected in Edit
    And verify "BuildiingSocietyRollNumber2" field only enter 18 character ac
    And delete main party in "Edit","3C"
    And verify updated "BuildiingSocietyRollNumber2" value reflected in Edit
    And verify "IBAN2" field only enter 11 character ac
    And delete main party in "Edit","3C"
    And verify updated "IBAN2" value reflected in Edit
    And verify "BIC2" field only enter 11 character ac
    And delete main party in "Edit","3C"
    And verify updated "BIC2" value reflected in Edit
    And verify "OtherAcRef2" field only enter 50 character ac
    And delete main party in "Edit","3C"
    And verify updated "OtherAcRef2" value reflected in Edit
    And verify "CustomerRefNum2" field only enter 50 character ac
    And delete main party in "Edit","3C"
    And verify updated "CustomerRefNum2" value reflected in Edit
    And verify "Main Party Manual Account Information" section
    And verify "Main Party Manual Account Information" section "Account Balance","Opened On","Account Currency","Turnover Period","Turnover Suspicion","Balance Date Time","Closed On","Credit Turnover","Debit Turnover","Foreign Payment Sent","Foreign Payment Received",""are present
    And verify "Account Balance" field only and enter "0.001" value
    And delete main party in "Edit","3C"
    And verify "Balance Date Time" field and enter futuredate
    And delete main party in "Edit","3C"
    And verify "OpenedOn" field
    And delete main party in "Edit","3C"
    And verify "ClosedOn" field
    And delete main party in "Edit","3C"
    And verify "AccountCurrency" field
    And delete main party in "Edit","3C"
    And verify "CreditTurnover" field and enter "110.01" value "3C"
    And delete main party in "Edit","3C"
    And verify updated value reflected in "CreditTurnover" "110.01" value "3C"
    And verify "DebitTurnover" field and enter "110.01" value "3C"
    And delete main party in "Edit","3C"
    And verify updated value reflected in "DebitTurnover" "110.01" value "3C"
    And verify "TurnoverPeriod" field only enter 30 character "3C"
    And delete main party in "Edit","3C"
    And verify "TurnoverSuspicion" field only enter 200 character "3C"
    And delete main party in "Edit","3C"
    And verify updated value reflected in "TurnoverSuspicion" "3C"
    And verify "ForeignPaymentSent" dropdown field
    And delete main party in "Edit","3C"
    And verify "ForeignPaymentReceived" dropdown field
    And delete main party in "Edit","3C"
    And delete all main party in "Edit","3C"
    And Enter all values and "Cancel" verify values are not stored
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    And Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Reason

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | ErrorMessage                                                                                                                                                 |  | Type1                                             | Type2                                           | Type3                                                               | Type4                                                                                   | Type5                                                                    | Type6                                                       | Type7                                        |
      | Personal     | UT_CUS_029%  | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | WRNDISC041 - The Type combination selected requires certain fields to be provided. Please refer to the Type field description for details of what to provide |  | Type 1 FI Name, Acc. Name, Acc. No. and Sort Code | Type 2 FI Name, Acc. Name and Customer Ref. No. | Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No. | Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.) | Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.) | Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.) | Type 7 Crypto Wallet Address and Crypto Coin |

 @LBGAML-25392-1 @LBGAML-19876 @LBGAML-23080 @TC-532128 @Regression @Drop3 
  Scenario Outline: TC006-New main party accounts section_1_Main Party Account (3A)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkAccountsToCase "ACC-AT-10101002","<SuccessMessage>"
    And LinkAccountsToCase "ACC-AT-10101003","<SuccessMessage>"
    And Create Disclosure
    And verify "Step 3A: Main Party Account" section
    And verify "+"icon is present and hint message "Add","3A"
    And "Main Party Account","Main Party Account Information"and"Account Name"are displayed in "Add" "3A"
    And verify "Main Party Account" section is present in "Add","3A"
    And verify "Main Party Account" section "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference"are present
    And verify "Type" Dropdown field and verify values
    And select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and update all values ac "Add","3A"
    And clear values in "3A" section
    And without Entering any value and verify "<ErrorMessage>"
    And delete main party in "Add","3A"
    And select "Type 2 FI Name, Acc. Name and Customer Ref. No." and update all values ac "Add","3A"
        And clear values in "3A" section
    And without Entering any value and verify "<ErrorMessage>"
    And delete main party in "Add","3A"
    And select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and update all values ac "Add","3A"
        And clear values in "3A" section
    And without Entering any value and verify "<ErrorMessage>"
    And delete main party in "Add","3A"
    And select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and update all values ac "Add","3A"
        And clear values in "3A" section
    And without Entering any value and verify "<ErrorMessage>"
    And delete main party in "Add","3A"
    And select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and update all values ac "Add","3A"
       And clear values in "3A" section
    And without Entering any value and verify "<ErrorMessage>"
    And delete main party in "Add","3A"
    And select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and update all values ac "Add","3A"
       And clear values in "3A" section
    And without Entering any value and verify "<ErrorMessage>"
    And delete main party in "Add","3A"
    And select "Type 7 Crypto Wallet Address and Crypto Coin" and update all values ac "Add","3A"
        And clear values in "3A" section
    And without Entering any value and verify "<ErrorMessage>"
    And delete main party in "Add","3A"
    And verify "FinancialInstituionName2" field only enter 160 character ac
    And delete main party in "Add","3A"
    And verify updated "FinancialInstituionName2" value reflected in Edit
    And verify "AcccountName2" field only enter 160 character ac
    And delete main party in "Add","3A"
    And verify updated "AcccountName2" value reflected in Edit
    And verify "AccountNumber2" field only enter 8 character ac
    And delete main party in "Add","3A"
    And verify updated "AccountNumber2" value reflected in Edit
    And verify "Sortcode2" field only enter 6 character ac
    And delete main party in "Add","3A"
    And verify updated "Sortcode2" value reflected in Edit
    And verify "BuildiingSocietyRollNumber2" field only enter 18 character ac
    And delete main party in "Add","3A"
    And verify updated "BuildiingSocietyRollNumber2" value reflected in Edit
    And verify "IBAN2" field only enter 11 character ac
    And delete main party in "Add","3A"
    And verify updated "IBAN2" value reflected in Edit
    And verify "BIC2" field only enter 11 character ac
    And delete main party in "Add","3A"
    And verify updated "BIC2" value reflected in Edit
    And verify "OtherAcRef2" field only enter 50 character ac
    And delete main party in "Add","3A"
    And verify updated "OtherAcRef2" value reflected in Edit
    And verify "CustomerRefNum2" field only enter 50 character ac
    And delete main party in "Add","3A"
    And verify updated "CustomerRefNum2" value reflected in Edit
    And verify "Main Party Account Information" section
    And verify "Main Party Account Information" section "Account Balance","Opened On","Account Currency","Turnover Period","Turnover Suspicion","Balance Date Time","Closed On","Credit Turnover","Debit Turnover","Foreign Payment Sent","Foreign Payment Received",""are present
    And verify "Account Balance" field only and enter "0.001" value
    And delete main party in "Add","3A"
    And verify "Balance Date Time" field and enter futuredate
    And delete main party in "Add","3A"
    And verify "OpenedOn" field
    And delete main party in "Add","3A"
    And verify "ClosedOn" field
    And delete main party in "Add","3A"
    And verify "AccountCurrency" field
    And delete main party in "Add","3A"
    And verify "CreditTurnover" field and enter "110.001" value "3A"
    And delete main party in "Add","3A"
    And verify "DebitTurnover" field and enter "0.001" value "3A"
    And delete main party in "Add","3A"
    And verify "TurnoverPeriod" field only enter 30 character "3A"
    And delete main party in "Add","3A"
    And verify "TurnoverSuspicion" field only enter 200 character "3A"
    And delete main party in "Add","3A"
    And verify updated value reflected in "TurnoverSuspicion" "3A"
    And verify "ForeignPaymentSent" dropdown field
    And delete main party in "Add","3A"
    And verify "ForeignPaymentReceived" dropdown field
    And delete main party in "Add","3A"
    And delete all main party in "Add","3A"
    And Enter all values and "Cancel" verify values are not stored
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    And Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Reason

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | ErrorMessage                                                                                                                                                 |  | Type1                                             | Type2                                           | Type3                                                               | Type4                                                                                   | Type5                                                                    | Type6                                                       | Type7                                        |
      | Personal     | UT_CUS_018%  | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | WRNDISC041 - The Type combination selected requires certain fields to be provided. Please refer to the Type field description for details of what to provide |  | Type 1 FI Name, Acc. Name, Acc. No. and Sort Code | Type 2 FI Name, Acc. Name and Customer Ref. No. | Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No. | Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.) | Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.) | Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.) | Type 7 Crypto Wallet Address and Crypto Coin |

   @LBGAML-25394 @LBGAML-19244 @TC-531879 @Regression @Drop3 
  Scenario Outline: TC007- RTF to include new section for Defence values_1_DAML
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    Then Select "DAML" and "PoCA2002" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Defence Request Details"DAML"
    And verify new "Criminal/Terrorrist Properties" subsection is present
    And verify "Help"button is present and verify "Hint"
    And verify "Add item" button is present
    And verify "PropertyDescription","PropertyValue","PropertyCurrency"and"LocationType" mandatory fields are present
    And select "Address" in LocationType dropdown and verify enabled fields
    And update "<AddressLines1>","<AddressLines1>","<Country>"and"<ZipPostalcode>"mandatory fields
    And verify updated values reflected in Criminal/Terrorrist Property
    And select "Account" in LocationType dropdown and verify enabled fields
    And update all the values and verify updated values are reflected tree view
    And select "Description" in LocationType dropdown and verify enabled fields
    And update "<Description>" mandatory fields
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    And validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
   And Logout
    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   |

   @LBGAML-25394 @LBGAML-19244 @TC-531879 @Regression @Drop3 
  Scenario Outline: TC008- RTF to include new section for Defence values_2_DATF
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    Then Select "DATF" and "TerrorismAct2000" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Defence Request Details"DATF"
    And verify new "Criminal/Terrorrist Properties" subsection is present
    And verify "Help"button is present and verify "Hint"
    And verify "Add item" button is present
    And verify "PropertyDescription","PropertyValue","PropertyCurrency"and"LocationType" mandatory fields are present
    And select "Address" in LocationType dropdown and verify enabled fields
    And update "<AddressLines1>","<AddressLines1>","<Country>"and"<ZipPostalcode>"mandatory fields
    And verify updated values reflected in Criminal/Terrorrist Property
    And select "Account" in LocationType dropdown and verify enabled fields
    And update all the values and verify updated values are reflected tree view
    And select "Description" in LocationType dropdown and verify enabled fields
    And update "<Description>" mandatory fields
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    And Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
 And Logout
    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   |

   @LBGAML-25394 @LBGAML-19244 @TC-531879 @Regression @Drop3 
  Scenario Outline: TC009- RTF to include new section for Defence values_3_Threshold Variation
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    Then Select "Threshold Variation" and "TerrorismAct2000" in RequestDefence DropDown and verify Defence Request Details hyperlink is present or not
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    And validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
 And Logout
    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   |

  @LBGAML-25394  @LBGAML-21013 @TC-531739  @Drop3-1 @rerun
  Scenario Outline: TC010- Create API RTF Template_4a_18252(Alias - Customer)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data 
    And verify "<CustomerName1">as "Alias" "<CustomerName2>" as "Unknown"
    And NavigateToMyWorkAndMyCasesAndCreateCase
    Then VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkCustomerToCase "<CustomerID>","<CustomerType>"
    And LinkCustomerToCase "<CustomerName1>","<CustomerType1>"
    And LinkCustomerToCase "<CustomerName2>","<CustomerType>"
    And Delete existing data after link
    And Create Disclosure
    Then verify "Related to Main As" field is not present in Disclosure
    And Verify "Alias of the Main Subject" Field is present in Disclosure
    And Verify "Alias of the Main Subject" Field is present and selected as "<yes>" in Disclosure
    And Verify "Alias of the Main Subject" Field is present and selected as "<No>" in Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
        And Validate Subject Details for other customer"<CustomerType>"
        And Validate Subject Details for other customer"<CustomerType>"
    And validate Address Details
    And Validate Other Informations
    And Mass validate Subject
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Then Download the Attached File & verify
    And verify updated values in disclosure is not reflected in Customer Summary
And Logout
    Examples: 
      | CustomerName | CustomerID       | CustomerType | CustomerName2  | CustomerName1  | CustomerType1 | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Test 1       | CUST-CT-10101001 | Non-Personal | UT_CUS_189_REF | UT_CUS_001_REF | Personal      | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

   @LBGAML-25394-1 @LBGAML-21013 @TC-531739  @Drop3 @rerun
  Scenario Outline: TC011- Create API RTF Template_4b_18252(Alias - Associated Party)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<AssociatedPartyName>","<AssociatedPartyType>"
    And verify "<AssociatedPartyName1">as "Alias" "<AssociatedPartyName2>" as "Unknown"
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkAssociatedPartyToCase "<AssociatedPartyName>","<AssociatedPartyType>"
    And LinkAssociatedPartyToCase "<AssociatedPartyName1>","<AssociatedPartyType1>"
    And LinkAssociatedPartyToCase "<AssociatedPartyName2>","<AssociatedPartyType>"
    And Delete existing data after link
    And Create Disclosure
    Then verify "Related to Main As" field is not present in Disclosure
    And Verify "Alias of the Main Subject" Field is present in Disclosure
    And Verify "Alias of the Main Subject" Field is present and selected as "<yes>" in Disclosure
    And Verify "Alias of the Main Subject" Field is present and selected as "<No>" in Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<AssociatedPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
        And Validate Subject Details for other customer"<AssociatedPartyType>"
        And Validate Subject Details for other customer"<AssociatedPartyType1>"
    And validate Address Details
    And Validate Other Informations
    When Validate Reporting Details"<>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Then Download the Attached File & verify
    And verify updated values in disclosure is not reflected in Associatedparty Summary"<AssociatedPartyName1>","<AssociatedPartyName2>"
And Logout
    Examples: 
      | CASE_NAME | AssociatedPartyName | AssociatedPartyName1 | AssociatedPartyName2 | AssociatedPartyType | AssociatedPartyType1 | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Test      | AutomationTest3     | ABC                  | Bob Brown            | Personal            | Corporate            | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

   @LBGAML-25394 @LBGAML-21013 @TC-531739  @Drop3-1 @rerun
  Scenario Outline: TC012 - Create API RTF Template_4c_18252(Alias - Counterparties)
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCounterParties
    And SearchByCounterpartyID "<CounterPartyName>"
    And verify "<CounterPartyName1">as "Alias" "<CounterPartyName2>" as "Unknown"
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkCounterPartyToCase "<CounterPartyName>"
    And LinkCounterPartyToCase "<CounterPartyName1>"
    And LinkCounterPartyToCase "<CounterPartyName2>"
    And Delete existing data after link
    And Create Disclosure
    Then verify "Related to Main As" field is not present in Disclosure
    And Verify "Alias of the Main Subject" Field is present in Disclosure for counterparties
    And Verify "Alias of the Main Subject" Field is present and selected as "<No>" in Disclosure
    And Verify "Alias of the Main Subject" Field is present and selected as "<No>" in Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CounterPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate Subject Details for other customer"<CounterPartyType1>"
        And Validate Subject Details for other customer"<CounterPartyType>"
    And validate Address Details
    And Validate Other Informations
   And Mass validate Subject
    When Validate Reporting Details"<>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Then Download the Attached File & verify
    And verify updated values in disclosure is not reflected in CounterParties Summary
And Logout
    Examples: 
      | CounterPartyName | CounterPartyType |CounterPartyType1| CounterPartyName2  | CounterPartyName1 | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Akamaihd         | Non-Personal     |Personal| Bradley Williamson | Crutop            | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  @LBGAML-19881  @LBGAML-25396 @Regression @Drop3 
  Scenario Outline: TC013 -_Logic to bring in main party accounts and main party transactions to the disclosure_3_New main party accounts section_Calculate turnover details to accounts.
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkAccountsToCase "ACC-AT-10101050","<SuccessMessage>"
    And Create Disclosure
    And verify "Step 3A: Main Party Account" section
    And verify "Step 3A: Main Party Account" section treeview is displayed
    And Verify "Awaiting Turnover Caluculation" field value as "No"
    And Verify "Awaiting Turnover Caluculation" field value as "Yes"
    And verify values are update "Turnover Period","Credit Turnover","Debit Turnover"
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CounterPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Other Informations
    When Validate Reporting Details"<Bank_Sort_Code>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And Get DisclosureID
    When NavigateToGroupWorkAndAllDisclosures
    And Select Disclosure "DisclosuerID"
    And OpenCase
    #And verify AuditLog "Calculate Turnover" action is present

    Examples: 
      | CASE_NAME | CaseType       | ORGANIZATION_UNIT | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Test      | AML-Manual SAR | United Kingdom    | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  @LBGAML-19881  @LBGAML-25396 @Regression @Drop3  @LBGAML-23674 @LBGAML-25396 
  Scenario Outline: TC014 -Logic to bring in main party accounts and main party transactions to the disclosure_1_2 Accounts 2 customer not shared between each other_Disclosure on Main Account Subject
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkAccountsToCase "<AccountId>","<SuccessMessage>"
    And LinkAccountsToCase "<AccountId1>","<SuccessMessage>"
    And Create Disclosure
    And verify "Step 3A: Main Party Account" section
    And verify "Step 3A: Main Party Account" section treeview is displayed

    Examples: 
     |AccountId| AccountId1| CASE_NAME | CaseType       | ORGANIZATION_UNIT | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
     |ACC-AT-10101002|ACC-AT-10101003 | Test      | AML-Manual SAR | United Kingdom    | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  @LBGAML-19881  @LBGAML-25396 @Regression @Drop3 
  Scenario Outline: TC015 -Logic to bring in main party accounts and main party transactions to the disclosure_1_Account 2 customer_Disclosure on Secondary Account Subject
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkCustomerToCase "CUST-CT-10101050","<SuccessMessage>"
    And LinkAccountsToCase "ACC-AT-10101001","<SuccessMessage>"
    And Create Disclosure
    And verify "Step 3A: Main Party Account" section
    And verify "Step 3A: Main Party Account" section treeview is displayed

    Examples: 
      | CASE_NAME | CaseType       | ORGANIZATION_UNIT | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Test      | AML-Manual SAR | United Kingdom    | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  @LBGAML-25394  @LBGAML-19880 @TC-53005 @Regression @Drop3 
  Scenario Outline: TC016-Two new sections within RTF for accounts and transactions reflective of the new fields that need to be in_2_Step3C_Manual Account
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And Create Disclosure
    And verify "Step 3C: Main Party Manual Accounts" section
    And verify "+"icon is present and hint message "Add","3C"
    And "Main Party Manual Account","Main Party Manual Account Information"and"Account Name"are displayed in "Add" "3C"
    And verify "Main Party Manual Account" section is present in "Add","3C"
    And Add 7 data in "3C" section
    And delete "3C" section
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate Subject Details for other customer"<CustomerType>"
    And validate Address Details
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Then Download the Attached File & verify

    Examples: 
      | CustomerType | CustomerName | CASE_NAME | CaseType       | ORGANIZATION_UNIT | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code | CustomerID  |
      | Personal     | UT_CUS_018%  | Test      | AML-Manual SAR | United Kingdom    | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 | UT_CUS_008% |

   @LBGAML-25394 @LBGAML-19880 @Regression @Drop3 
  Scenario Outline: TC017-Two new sections within RTF for accounts and transactions reflective of the new fields that need to be in_1_Step3D_Manual Transaction
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And Create Disclosure
    And verify "Step 3D: Main Party Manual Transaction" section
    And verify "+"icon is present and hint message "Add","3D"
    And Add 7 data in "3D" section
    And delete "3D" section
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate Subject Details for other customer"<CustomerType>"
    And validate Address Details
    And Validate Other Informations
    When Validate Reporting Details"<>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    Then Download the Attached File & verify

    Examples: 
      | CustomerType | CustomerName | CustomerID  | CASE_NAME | CaseType       | ORGANIZATION_UNIT | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Personal     | UT_CUS_019%  | UT_CUS_029% | Test      | AML-Manual SAR | United Kingdom    | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  @LBGAML-19258 @LBGAML-23077 @LBGAML-23065 @LBGAML-25605  @LBGAML-25604 @Regression @Drop3 @Reg2 @test
  Scenario Outline: TC018- Ability to add information to 'Identity' on subject summary screen and pull through to disclosure- Customer- Personal_1
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And verify Nationality field is not present in ""
    And verify Nationality field is present in "Official ID Card"
    And verify "Nationality" field is mandatory field
    And verify "InformationValue" only enter 50 character
    And "AddOtherItemStandard"in other standard and select"<OfficialIDCard>","111111"
    And verify updated value reflected in Edit "Official ID Card"
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName2>","<CustomerType>"
    And Delete existing data
    And "AddOtherItemStandard"in other standard and select"<OfficialIDCard>","111111"
    And verify Nationality field is not present in ""
    And verify Nationality field is present in "Official ID Card"
    And verify "Nationality" field is mandatory field
    And verify "InformationValue" only enter 50 character
    And verify updated value reflected in Edit "Official ID Card"
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And LinkCustomerToCase "<CustomerName2>","<SuccessMessage>"
    And Create Disclosure
    And verify updated value reflected in Disclosure "Official ID Card"
    And verify "Nationality" field was not null
    And verify "Further Information"field acceptes maximum 200 character in OfficialIDCard
    When update "Official ID Card"information values in disclosure
    And verify updated value not reflected in EditOtherInformationItem "Official ID Card"
    And verify EditOtherInformationItem updated value not reflected in disclosure "Official ID Card"
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
   And Logout
    Examples: 
      | CountryOfIssue1 | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName | CustomerType | CustomerName2 | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_013%  | Personal     | UT_CUS_014%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_200%  | Non-Personal | UT_CUS_201%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  @LBGAML-19258 @LBGAML-23065  @LBGAML-25604 @Regression @Drop3 @Reg2 
  Scenario Outline: TC019- Ability to add information to 'Identity' on subject summary screen and pull through to disclosure- Customer- Personal_1
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    And verify Nationality field is not present in ""
    And verify Nationality field is present in "Official ID Card"
    And verify "Nationality" field is mandatory field
    And verify "InformationValue" only enter 50 character
    And "AddOtherItemStandard"in other standard and select"<OfficialIDCard>","111111"
    And verify updated value reflected in Edit "Official ID Card"
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    And "AddOtherItemStandard"in other standard and select"<OfficialIDCard>","111111"
    And verify Nationality field is not present in ""
    And verify Nationality field is present in "Official ID Card"
    And verify "Nationality" field is mandatory field
    And verify "InformationValue" only enter 50 character
    And verify updated value reflected in Edit "Official ID Card"
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And LinkAssociatedPartyToCase "<CustomerName2>","<CustomerType>"
    And Create Disclosure
    And verify updated value reflected in Disclosure "Official ID Card"
    And verify "Nationality" field was not null
    And verify "Further Information"field acceptes maximum 200 character in OfficialIDCard
    When update "Official ID Card"information values in disclosure
    And verify updated value not reflected in EditOtherInformationItem "Official ID Card"
    And verify EditOtherInformationItem updated value not reflected in disclosure "Official ID Card"
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
   And Logout
    Examples: 
      | CountryOfIssue1 | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName     | CustomerType | CustomerName2    | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | AutomationTest1  | Personal     | AutomationTest2  |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | automationtest21 | Corporate    | automationtest22 |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  #----------------------------------------------- Drop4------------------------------------------------------------------------------------
  #----------------------->Author Prasanth  BAE
  @LBGAML-20104 @Drop4
  Scenario: TC001-NCA Workflow and Process Permissions_1_Non Admin Users
    Given User logs into Netreveal Application PP L1UKUser
    Then Verify DisclosuresResendNCAFile is not present in GroupWork->Disclosures
    When Logout
    Given User logs into Netreveal Application PP L2UKUser
    Then Verify DisclosuresResendNCAFile is not present in GroupWork->Disclosures
    When Logout
    Given User logs into Netreveal Application PP Consent L2UKUser
    Then Verify DisclosuresResendNCAFile is not present in GroupWork->Disclosures
    When Logout
    Given User logs into Netreveal Application CBL1User
    Then Verify DisclosuresResendNCAFile is not present in GroupWork->Disclosures
    When Logout
    Given User logs into Netreveal Application CBL2User
    Then Verify DisclosuresResendNCAFile is not present in GroupWork->Disclosures
    When Logout
    Given User logs into Netreveal Application PP TechOpsManagerUKUser
    Then Verify DisclosuresResendNCAFile is not present in GroupWork->Disclosures
    When Logout
    Given User logs into Netreveal Application PP SupervisorUKUser
    Then Verify DisclosuresResendNCAFile is not present in GroupWork->Disclosures
    When Logout
    Given User logs into Netreveal Application PP QACheckUKUser
    Then Verify DisclosuresResendNCAFile is not present in GroupWork->Disclosures
    When Logout
    Given User logs into Netreveal Application PP TeamMangerUKUserName
    Then Verify DisclosuresResendNCAFile is not present in GroupWork->Disclosures

  #----------------------->Author Prasanth  BAE
   @LBGAML-25390 @LBGAML-19253 @Drop4
  Scenario Outline: TC002 - Exclude http(s)://, ftp(s):// or file:// at subject detail screen and when submitting a disclosure for Personal/Non-personal  Customer
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    Then verify error msg for incorrect "<InformationType>" and "<Value>"
    And verify error msg for incorrect "<InformationType>" and "<Value1>"
    And verify error msg for incorrect "<InformationType>" and "<Value2>"
    And verify error msg for incorrect "<InformationType>" and "<Value3>"
    And verify error msg for incorrect "<InformationType>" and "<Value4>"
    And verify error msg for incorrect "<InformationType>" and "<Value5>"
    And verify error msg for incorrect "<InformationType>" and "<Value6>"
    And verify error msg for incorrect "<InformationType>" and "<Value7>"
    And verify error msg for incorrect "<InformationType>" and "<Value8>"
    And verify error msg for incorrect "<InformationType>" and "<Value9>"
    And verify max length of Information value field is 100
    When Add "<InformationType>" and "<Value10>"
    Then Edit "<Value>" & verify error msg
    Then Edit "<Value1>" & verify error msg
    Then Edit "<Value2>" & verify error msg
    Then Edit "<Value3>" & verify error msg
    Then Edit "<Value4>" & verify error msg
    Then Edit "<Value5>" & verify error msg
    Then Edit "<Value6>" & verify error msg
    Then Edit "<Value7>" & verify error msg
    Then Edit "<Value8>" & verify error msg
    Then Edit "<Value9>" & verify error msg
    And link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    Then Verify Website Address link is present under Other Information
    And verify information value is auto populated
    And Edit Information "<Value>" & verify error msg in disclosure
    And Edit Information "<Value1>" & verify error msg in disclosure
    And Edit Information "<Value2>" & verify error msg in disclosure
    And Edit Information "<Value3>" & verify error msg in disclosure
    And Edit Information "<Value4>" & verify error msg in disclosure
    And Edit Information "<Value5>" & verify error msg in disclosure
    And Edit Information "<Value6>" & verify error msg in disclosure
    And Edit Information "<Value7>" & verify error msg in disclosure
    And Edit Information "<Value8>" & verify error msg in disclosure
    And Edit Information "<Value9>" & verify error msg in disclosure
    And Verify max length of information value is 100 in disclosure
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
   And Logout
    Examples: 
      | Value10          | Value9  | Value8  | Value7 | Value6 | Value5  | Value4  | Value3  | Value2  | Value1   | Value    | RequestDefence | KnownLEAInterest | LEAInterestLocation | Consent | CustomerName    | CustomerType | InformationType | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         |
      | www.web987.co.uk | FILE:// | file:// | ftp:// | FTP:// | ftps:// | FTPS:// | http:// | HTTP:// | https:// | HTTPS:// |                | No               |                     |         | UT_CUS_007_NAME | Personal     | Website Address | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. |
      | www.web987.co.uk | FILE:// | file:// | ftp:// | FTP:// | ftps:// | FTPS:// | http:// | HTTP:// | https:// | HTTPS:// |                | No               |                     |         | UT_CUS_195_NAME | Non-Personal | Website Address | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
   @LBGAML-25390 @LBGAML-19253 @Drop4
  Scenario Outline: TC003 - Exclude http(s)://, ftp(s):// or file:// at subject detail screen and when submitting a disclosure for Personal/Corporate Associated Party
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then verify error msg for incorrect "<InformationType>" and "<Value>"
    And verify error msg for incorrect "<InformationType>" and "<Value1>"
    And verify error msg for incorrect "<InformationType>" and "<Value2>"
    And verify error msg for incorrect "<InformationType>" and "<Value3>"
    And verify error msg for incorrect "<InformationType>" and "<Value4>"
    And verify error msg for incorrect "<InformationType>" and "<Value5>"
    And verify error msg for incorrect "<InformationType>" and "<Value6>"
    And verify error msg for incorrect "<InformationType>" and "<Value7>"
    And verify error msg for incorrect "<InformationType>" and "<Value8>"
    And verify error msg for incorrect "<InformationType>" and "<Value9>"
    And verify max length of Information value field is 100
    When Add "<InformationType>" and "<Value10>"
    Then Edit "<Value>" & verify error msg
    Then Edit "<Value1>" & verify error msg
    Then Edit "<Value2>" & verify error msg
    Then Edit "<Value3>" & verify error msg
    Then Edit "<Value4>" & verify error msg
    Then Edit "<Value5>" & verify error msg
    Then Edit "<Value6>" & verify error msg
    Then Edit "<Value7>" & verify error msg
    Then Edit "<Value8>" & verify error msg
    Then Edit "<Value9>" & verify error msg
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    Then Verify Website Address link is present under Other Information
    And verify information value is auto populated
    And Edit Information "<Value>" & verify error msg in disclosure
    And Edit Information "<Value1>" & verify error msg in disclosure
    And Edit Information "<Value2>" & verify error msg in disclosure
    And Edit Information "<Value3>" & verify error msg in disclosure
    And Edit Information "<Value4>" & verify error msg in disclosure
    And Edit Information "<Value5>" & verify error msg in disclosure
    And Edit Information "<Value6>" & verify error msg in disclosure
    And Edit Information "<Value7>" & verify error msg in disclosure
    And Edit Information "<Value8>" & verify error msg in disclosure
    And Edit Information "<Value9>" & verify error msg in disclosure
    And Verify max length of information value is 100 in disclosure
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    And Logout
    Examples: 
      | Value10          | Value9  | Value8  | Value7 | Value6 | Value5  | Value4  | Value3  | Value2  | Value1   | Value    | RequestDefence | KnownLEAInterest | LEAInterestLocation | Consent | CustomerName     | CustomerType | InformationType | CaseType   | Bank_Sort_Code | SuccessMessage                         |
      | www.web987.co.uk | FILE:// | file:// | ftp:// | FTP:// | ftps:// | FTPS:// | http:// | HTTP:// | https:// | HTTPS:// |                | No               |                     |         | AutomationTest3  | Personal     | Website Address | Manual SAR |         111111 | CFG-20009 - Workflow action completed. |
      | www.web987.co.uk | FILE:// | file:// | ftp:// | FTP:// | ftps:// | FTPS:// | http:// | HTTP:// | https:// | HTTPS:// |                | No               |                     |         | automationtest21 | Corporate    | Website Address | Manual SAR |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
   @LBGAML-25390 @LBGAML-21651 @Drop4
  Scenario Outline: TC004-Email addresses to be validated to ensure in correct format-Personal/Non-Personal Customer
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify EmailAddress CurrentAddress EmailType ValidTo Cancel Save & validfrom fields are present
    And verify err msg for invalid "<Email>"
    And verify err msg for invalid "<Email1>"
    And Verify mandatory field in Email address popup
    When Add "<Email2>" Address
    Then Verify "<Email2>" is present in Edit Email Address
    When Edit Email Address"<Email3>"
    Then verify Email is present in tree view "<Email3>"
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    Then Verify Email field is auto populated in other information
    And Verify err msg for invalid "<Email>" in disclosure
    And Verify err msg for invalid "<Email1>" in disclosure
    Then Edit "<Email2>" in disclosure & verify
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
And Logout
    Examples: 
      | Email3               | Email2         | Email1                     | Email    | CustomerName    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | automation@gmail.com | Test@gmail.com | test@bae.com,test1@bae.com | Test.com | UT_CUS_005_NAME | Personal     |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | automation@gmail.com | Test@gmail.com | test@bae.com,test1@bae.com | Test.com | UT_CUS_195_NAME | Non-Personal |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25390  @LBGAML-21651 @Drop4
  Scenario Outline: TC005-Email addresses to be validated to ensure in correct format-Personal/Corporate Associated Parties
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify EmailAddress CurrentAddress EmailType ValidTo Cancel Save & validfrom fields are present
    And verify err msg for invalid "<Email>"
    And verify err msg for invalid "<Email1>"
    And Verify mandatory field in Email address popup
    When Add "<Email2>" Address
    Then Verify "<Email2>" is present in Edit Email Address
    When Edit Email Address"<Email3>"
    Then verify Email is present in tree view "<Email3>"
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    Then Verify Email field is auto populated in other information
    And Verify err msg for invalid "<Email>" in disclosure
    And Verify err msg for invalid "<Email1>" in disclosure
    Then Edit "<Email2>" in disclosure & verify
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
And Logout
    Examples: 
      | Email3               | Email2         | Email1                     | Email    | CustomerName     | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | automation@gmail.com | Test@gmail.com | test@bae.com,test1@bae.com | Test.com | AutomationTest1  | Personal     |                | No               |                     | Manual SAR |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | automation@gmail.com | Test@gmail.com | test@bae.com,test1@bae.com | Test.com | automationtest21 | Corporate    |                | No               |                     | Manual SAR |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  #----------------------->Author Prasanth  BAE
 @LBGAML-25351 @LBGAML-20567 @Drop4
  Scenario Outline: TC006-Email addresses to be validated to ensure in correct format-Personal/Non-Personal Customer
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify NationalInsuranceNumber is mandatory
    And Verify error message for invalid"<NIN>"
    And Verify error message for invalid"<NIN1>"
    And Add "<InformationType>" and "<NIN2>" click cancel & verify value is not saved
    When Add "<InformationType>" and "<NIN2>"
    Then Verify "<NIN2>" is present in NIN tree view
    And Verify "<NIN2>" is present in Edit NIN
    When Update invalid "<NIN>" and verify error msg
    And Update invalid "<NIN1>" and verify error msg
    And Update valid "<NIN3>"
    And Verify "<NIN3>" is present in NIN tree view
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    Then Verify  NIN is auto populated in other information & update"<NIN2>"
    And Verify error msg for invalid NIN"<NIN>" in disclosure
    And Verify error msg for invalid NIN"<NIN1>" in disclosure
    And Verify updated NIN in disclosure is not reflected in Customer page "<NIN4>","<Party>"
    And Verify updated NIN in Customer Summary is not reflected in Disclosure
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | NIN4      | NIN3      | NIN2      | NIN1      | NIN          | CustomerName    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | AA123456T | QQ654321A | QQ123456A | qq123456A | QQ1233244AAA | UT_CUS_006_NAME | Personal     |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25351 @LBGAML-20567 @Drop4
  Scenario Outline: TC007-Email addresses to be validated to ensure in correct format-Personal/Non-Personal Customer
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify NationalInsuranceNumber is mandatory
    And Verify error message for invalid"<NIN>"
    And Verify error message for invalid"<NIN1>"
    And Add "<InformationType>" and "<NIN2>" click cancel & verify value is not saved
    When Add "<InformationType>" and "<NIN2>"
    Then Verify "<NIN2>" is present in NIN tree view
    And Verify "<NIN2>" is present in Edit NIN
    When Update invalid "<NIN>" and verify error msg
    And Update invalid "<NIN1>" and verify error msg
    And Update valid "<NIN3>"
    And Verify "<NIN3>" is present in NIN tree view
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    Then Verify  NIN is auto populated in other information & update"<NIN2>"
    And Verify error msg for invalid NIN"<NIN>" in disclosure
    And Verify error msg for invalid NIN"<NIN1>" in disclosure
    And Verify updated NIN in disclosure is not reflected in Customer page "<NIN4>","<Party>"
    And Verify updated NIN in Customer Summary is not reflected in Disclosure
    When Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | NIN4      | NIN3      | NIN2      | NIN1      | NIN          | CustomerName    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | Consent | SuccessMessage                         | Bank_Sort_Code | Party |
      | AA123456T | QQ654321A | QQ123456A | qq123456A | QQ1233244AAA | AutomationTest2 | Personal     |                | No               |                     | Manual SAR |         | CFG-20009 - Workflow action completed. |         111111 |       |

  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-20463 @Drop4
  Scenario Outline: TC008-NCA Addresses need to have mandatory fields Personal/Non-Personal Customer
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in Address popup
    And Verify AddressLineOne is mandatory
    And Verify AddressLineTwo is mandatory
    And Verify Zip/postal code is mandatory
    And Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>" & cancel
    When Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>"
    Then Verify the address detatils"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>" & "Yes","No" and "Unknown" in Current address ddn
    And In Edit screen Verify mandatory fields
    And In Edit screen Verify AddressLineOne is mandatory
    And In Edit screen Verify AddressLineTwo is mandatory
    And In Edit screen Verify Zip/postal code is mandatory
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create Disclosure
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify values are autopopulated & Error message for mandatory fields
    When Update"<AddressLine1_1>","<AddressLine2_1>","<Zip1>" in disclosure
    Then Verify updated address in disclosure is not reflected in customer Screen"<AddressLine1_2>","<AddressLine2_2>","<Zip2>","<Party>"
    And Verify updated address in customer screen is not reflected in Disclosure
    And Verify address fields are null in Reporting details
    When ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | Zip2   | AddressLine2_2 | AddressLine1_2 | Zip1   | AddressLine2_1 | Zip    | AddressLine2 | CustomerName    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CurrentAddress | AddressLine1 | Type | AddressLine1_1 | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | 100100 | pqrst          |            999 | 654321 | xyz            | 123456 | abcd         | UT_CUS_004_NAME | Personal     |                | No               |                     | No             |          123 | Home |            333 | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | 100100 | pqrst          |            999 | 654321 | xyz            | 123456 | abcd         | UT_CUS_199_NAME | Non-Personal |                | No               |                     | No             |          123 | Home |            333 | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  #----------------------->Author Prasanth  BAE
  @LBGAML-20463 @Drop4
  Scenario Outline: TC009-IP address field to be pulled through to the disclosure for Personal/Non-Personal Customer
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in Address popup
    And Verify AddressLineOne is mandatory
    And Verify AddressLineTwo is mandatory
    And Verify Zip/postal code is mandatory
    And Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>" & cancel
    When Add address details"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>"
    Then Verify the address detatils"<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>"and "<Type>" & "Yes","No" and "Unknown" in Current address ddn
    And In Edit screen Verify mandatory fields
    And In Edit screen Verify AddressLineOne is mandatory
    And In Edit screen Verify AddressLineTwo is mandatory
    And In Edit screen Verify Zip/postal code is mandatory
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create Disclosure
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify values are autopopulated & Error message for mandatory fields
    When Update"<AddressLine1_1>","<AddressLine2_1>","<Zip1>" in disclosure
    Then Verify updated address in disclosure is not reflected in customer Screen"<AddressLine1_2>","<AddressLine2_2>","<Zip2>","<Party>"
    And Verify updated address in customer screen is not reflected in Disclosure
    And Verify address fields are null in Reporting details
    When ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Reporting Details"<RequestDefence>"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | Zip2   | AddressLine2_2 | AddressLine1_2 | Zip1   | AddressLine2_1 | Zip    | AddressLine2 | CustomerName    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CurrentAddress | AddressLine1 | Type | AddressLine1_1 | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | 100100 | pqrst          |            999 | 654321 | xyz            | 123456 | abcd         | UT_CUS_004_NAME | Personal     |                | No               |                     | No             |          123 | Home |            333 | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | 100100 | pqrst          |            999 | 654321 | xyz            | 123456 | abcd         | UT_CUS_199_NAME | Non-Personal |                | No               |                     | No             |          123 | Home |            333 | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  # //Drop 4 Muthu Tickets
  #----------------------->Author Muthu BAE
   @LBGAML-25390 @LBGAML-19883 @Drop4 
  Scenario Outline: TC010-Restrict the number of accounts that can be added to a disclosure to 50_1_L2_Approve
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkAccountsToCase "<AccountNumber>","<SuccessMessage>"
    And LinkAccountsToCase "<AccountNumber1>","<SuccessMessage>"
    And LinkAccountsToCase "<AccountNumber2>","<SuccessMessage>"
    And Delete existing data after link
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Subject Details for other customer"<CustomerType>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reporting Details""
    And Validate Reason
    And Add 50 values in "ManualAccounts"
    Then Verify Error "<Message>" is displayed
    And Delete 2 values in "ManualAccounts","Approve"
    Then Verify Error "<Message>" is displayed
    And Delete 5 values in "ManualAccounts","Approve"
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
   And Logout
    Examples: 
      | AccountNumber   | AccountNumber1  | AccountNumber2  | CustomerName     | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code | Message                                                                                                                                                                                                                              |
      | ACC-AT-10101050 | ACC-AT-10101004 | ACC-AT-10101001 | CUST-CT-10101001 | Non-Personal | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 | There are currently more than the allowable 50 Main Party Accounts linked to this Disclosure. Please review all Main Party Accounts added in Step 3A and Step 3C and ensure only the 50 most relevant to the suspicion are included. |

  #----------------------->Author Muthu BAE
   @LBGAML-25390 @LBGAML-19883  @Drop4 
  Scenario Outline: TC011-Restrict the number of accounts that can be added to a disclosure to 50_2_L1_Send For Approval
    Given User logs into Netreveal Application PP L1UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkAccountsToCase "<Account>","<SuccessMessage>"
    And LinkAccountsToCase "<Account1>","<SuccessMessage>"
    And LinkAccountsToCase "<Account2>","<SuccessMessage>"
    And Delete existing data after link
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Subject Details for other customer"<CustomerType>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reporting Details""
    And Validate Reason
    And Add 50 values in "ManualAccounts"
    Then Verify Error "<Message>" is displayed
    And Delete 3 values in "ManualAccounts","SendForApproval"
    Then Verify Error "<Message>" is displayed
    And Delete 2 values in "ManualAccounts","SendForApproval"
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
     And Logout
    Examples: 
      | Account         | Account1        | Account2        | CustomerName     | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code | Message                                                                                                                                                                                                                              |
      | ACC-AT-10101050 | ACC-AT-10101004 | ACC-AT-10101001 | CUST-CT-10101001 | Non-Personal | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 | There are currently more than the allowable 50 Main Party Accounts linked to this Disclosure. Please review all Main Party Accounts added in Step 3A and Step 3C and ensure only the 50 most relevant to the suspicion are included. |

  #----------------------->Author Muthu BAE
   @LBGAML-25390-0 @LBGAML-19884  @Drop4 
  Scenario Outline: TC012-Restrict the number of transactions that can be added to a disclosure to 50_1_L2_Approve
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When LinkTransactionsToCaseUsingName "<CustomerName>","<SuccessMessage>"
    And Select 52 Transaction In Listview and Link to Current"case"
    And UnlinkCounterparty
    When Create Disclosure
    And EditAdditionalSubject
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate 53 MainPartyTransaction
    And Validate Other Informations
    And Validate Reporting Details""
    And Validate Reason
    Then Verify Error "<Message>" is displayed
    And Delete 5 values in "3BTransaction","Approve"
    And Add 5 values in "ManualTransaction"
    Then Verify Error "<Message>" is displayed
    And Delete 10 values in "3BTransaction","Approve"
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
 And Logout
    Examples: 
      | CustomerName    | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code | Message                                                                                                                                                                                                                                      |
      | UT_CUS_020_NAME | Personal     | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 | There are currently more than the allowable 50 Main Party Transactions linked to this Disclosure. Please review all Main Party Transactions added in Step 3B and Step 3D and ensure only the 50 most relevant to the suspicion are included. |

  #----------------------->Author Muthu BAE
   @LBGAML-25390-0 @LBGAML-19884  @Drop4 
  Scenario Outline: TC013-Restrict the number of transactions that can be added to a disclosure to 50_L1_Send For Approval
    Given User logs into Netreveal Application PP L1UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When LinkTransactionsToCaseUsingName "<CustomerName>","<SuccessMessage>"
    And Select 52 Transaction In Listview and Link to Current"case"
    And UnlinkCounterparty
    When Create Disclosure
    And EditAdditionalSubject
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate 53 MainPartyTransaction
    And Validate Other Informations
    And Validate Reporting Details""
    And Validate Reason
    Then Verify Error "<Message>" is displayed
    And Delete 5 values in "3BTransaction","SendForApproval"
    And Add 5 values in "ManualTransaction"
    Then Verify Error "<Message>" is displayed
    And Delete 10 values in "3BTransaction","SendForApproval"
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
And Logout
    Examples: 
      | CustomerName    | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code | Message                                                                                                                                                                                                                                      |
      | UT_CUS_020_NAME | Personal     | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 | There are currently more than the allowable 50 Main Party Transactions linked to this Disclosure. Please review all Main Party Transactions added in Step 3B and Step 3D and ensure only the 50 most relevant to the suspicion are included. |

  #----------------------->Author Muthu BAE
  @LBGAML-22159  @Drop4
  Scenario Outline: TC014-LBGAML-19881_Logic to bring in main party accounts and main party transactions to the disclosure_3_2 Accounts 2 customer not shared between each other_CB Transactions_Disclosure on Main Account Subject
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When LinkTransactionsToCaseUsingId "<Transaction>","CB"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    When LinkTransactionsToCaseUsingId "<Transaction1>","CB"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    When LinkTransactionsToCaseUsingId "<Transaction2>","CB"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    When Create Disclosure
    And verify "Step3B" validate is displayed
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Subject Details for other customer"Non-Personal"
    And validate Address Details
    And Validate Other Informations
    And Validate Reporting Details""
    And Validate Reason
    And "Main Party Transaction","Main Party Account Information"and"Other Party Account Information"are displayed in "Add" "3B"
    And "Original Amount","Origination Currency","Transaction Date/Time","Transaction Type","Payment Card Number","Debit/Credit","ISIN","ISIN Exchange","Other Party Subject","Other Party Subject ID","Further Information"are present
    And select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 5>" and update all values
    And Validate 2 MainPartyTransaction
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
And Logout
    Examples: 
      | CustomerName | Transaction       | Transaction1      | Transaction2      | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code | ErrorMessage                                         |
      | UT_CUS_018%  | CB_100376_0810_39 | CB_100376_1805_02 | CB_100376_1805_03 | Personal     | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 | CFG-10059 - There were validation errors, see below. |

  #----------------------->Author Muthu BAE
  @LBGAML-22159 @Drop4
  Scenario Outline: TC015-Logic to bring in main party accounts and main party transactions to the disclosure_1_2 Accounts 2 customer not shared between each other_Domestic Transaction_Disclosure on Main Account Subject
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When LinkTransactionsToCaseUsingId "<CBTransaction>","CB"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    #different customer transaction
    When LinkTransactionsToCaseUsingId "<CBTransaction1>","CB"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    When Create Disclosure
    And verify "Step3B" validate is displayed
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Subject Details for other customer"Non-Personal"
    And validate Address Details
    And Validate Other Informations
    And Validate Reporting Details""
    And Validate Reason
    And "Main Party Transaction","Main Party Account Information"and"Other Party Account Information"are displayed in "Add" "3b"
    And "Original Amount","Origination Currency","Transaction Date/Time","Transaction Type","Payment Card Number","Debit/Credit","ISIN","ISIN Exchange","Other Party Subject","Other Party Subject ID","Further Information"are present
    And verify Mass validate functionality for Transactions is not present
    #And verify TransactionType value are same
    And select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and verify enabled fields
    And without Entering any value and verify "<ErrorMessage>"
    And select "<Type 5>" and update all values
    And Validate 2 MainPartyTransaction
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerName | CBTransaction1    | CBTransaction     | ErrorMessage                                         | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | UT_CUS_018%  | CB_100376_1805_02 | CB_100376_0810_39 | CFG-10059 - There were validation errors, see below. | Personal     | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  #----------------------->Author Muthu BAE
  @LBGAML-25373 @LBGAML-19247  @Drop4
  Scenario Outline: TC016-IP address field to be pulled through to the disclosure for Personal Customer
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkCustomerToCase "<CustomerID>","<SuccessMessage>"
    And LinkCustomerToCase "<CustomerID1>","<SuccessMessage>"
    And LinkAssociatedPartyToCase "<AssociatedPartyName>","<CustomerType>"
    And LinkAssociatedPartyToCase "<AssociatedPartyName1>","Non-Personal"
    And LinkCounterPartyToCase "<CounterParty>"
    When Create Disclosure
    And verify "IPv4" field is limited with 50 character
    And verify "IP Date/Time","IPv4 Address","IPv6 Address" fields are present
    When Enter "<value1>"and"<date>" in IPv4 Address field and verify "<ErrorMessage>"
    When Enter "<value2>"and"<Null>" in IPv4 Address field and verify "<ErrorMessage2>"
    When Enter "<value2>"and"<date>" in IPv4 Address field and verify "<SuccessMessage>"
    And verify "IPv6" field is limited with 200 character
    When Enter "<value3>"and"<date>" in IPv6 Address field and verify "<ErrorMessage>"
    When Enter "<value4>"and"<Null>" in IPv6 Address field and verify "<ErrorMessage2>"
    When Enter "<value4>"and"<date>" in IPv6 Address field and verify "<SuccessMessage>"
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Subject Details for other customer"Non-Personal"
    When Validate Subject Details for other customer"Non-Personal"
    And validate Address Details
    And Validate Other Informations
    And Validate Reporting Details""
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerID  | CustomerID1      | AssociatedPartyName | AssociatedPartyName1 | CounterParty | Null | value1   | value2  | value3          | value4                                 | date       | ErrorMessage                                         | ErrorMessage2                                                                                                      | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | UT_CUS_005% | CUST-CT-10101016 | AutomationTest2     | automationtest21     | Rafael Davis |      | 0,0,0,-1 | 0.0.0.0 | 10000:0:0:0:0:0 | 2001:db8:3333:4444:5555:6666:7777:8888 | 10/10/2022 | Address provided does not match the standard format. | IPv4 or IPv6 address is provided, then an IP Date/Time must be provided, otherwise the IP Date/Time must be empty. | Personal     | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  #----------------------->Author Muthu BAE
   @LBGAML-25390 @LBGAML-19250  @Drop4 
  Scenario Outline: TC017-System to adhere to MaxItems limits for disclosures set by NCA-Personal Customer L1
    Given User logs into Netreveal Application PP L1UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And 4"Passport"in AddItem and select"<Country>","<Value>"
    And 11"DrivingLicence"in AddItem and select"<Country>","<Value>"
    And 11"Address"in AddItem and select"<Country>","<Value>"
    And 4"AddOtherItemStandard"in other standard and select"<OfficialIDCard>","<Value>"
    And 6"AddOtherItemStandard"in other standard and select"<NIN>","<Value>"
    And 2"AddOtherItemStandard"in other standard and select"Taxpayer ID number","<Value>"
    And 11"PhoneNumber"in AddItem and select"Personal","<Value>"
    And 11"EmailAddress"in AddItem and select"","<Email>"
    And 11"AddOtherItemStandard"in other standard and select"Website Address","<Value>"
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    #And LinkCustomerToCase "<CustomerName2>","<SuccessMessage>"
    And Create Disclosure
    Then Verify Hint Icon and Values are present
    And verify 11 updated "DrivingLicense" "<CustomerType>"reflected in Disclosure
    And verify 4 updated "Passport" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "Address" "<CustomerType>"reflected in Disclosure
    And verify 2 updated "Tax Reference" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "Phone Number" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "Email Address" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "WebAddress" "<CustomerType>"reflected in Disclosure
    And verify 4 updated "Official ID Card" "<CustomerType>"reflected in Disclosure
    And verify 6 updated "National Insurance Number" "<CustomerType>"reflected in Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Mass validate Subject
    And Validate Other Informations
    And Validate Reason
    And Mass validate Subject
    Then verify Error "<message>"
    And Delete 2"Address" "<CustomerType>"in Disclosure
    Then verify Error "<message1>"
    When Delete 1"DrivingLicence" "<CustomerType>"in Disclosure
    Then verify Error "<message2>"
    And Delete 1"Passport" "<CustomerType>"in Disclosure
    Then verify Error "<message3>"
    And Delete 1"Official ID Card" "<CustomerType>"in Disclosure
    Then verify Error "<message4>"
    And Delete 1"National Insurance Number" "<CustomerType>"in Disclosure
    Then verify Error "<message5>"
    And Delete 1"Tax Reference" "<CustomerType>"in Disclosure
    Then verify Error "<message6>"
    And Delete 1"Phone Number" "<CustomerType>"in Disclosure
    Then verify Error "<message8>"
    And Delete 1"Email Address" "<CustomerType>"in Disclosure
    Then verify Error "<message7>"
    And Delete 1"WebAddress" "<CustomerType>"in Disclosure
    Then verify Error "<SuccessMessage>"
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
   And Logout
    #And SendDisclosureFileToNCA "<SuccessMessage>"
    Examples: 
      | Value  | Email | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName | CustomerType | CustomerName2 | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | message                                                                                                                                       | message1                                                                                                                                              | message2                                                                                                                                      | message3                                                                                                                                              | message4                                                                                                                                       | message5                                                                                                                                          | message6                                                                                                                                           | message7                                                                                                                                          | message8                                                                                                                                            |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_030%  | Personal     | UT_CUS_031%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC050 - Approval failed. Driving License information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC049 - Approval failed. Passport information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC051 - Approval failed. Official ID Card information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC052 - Approval failed. NI Number information items provided in Step 2:Subjects exceed maximum item limit of 5 for at least one Subject. | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_200%  | Non-Personal | UT_CUS_201%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |                                                                                                                                                       |                                                                                                                                               |                                                                                                                                                       |                                                                                                                                                | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |

  #----------------------->Author Muthu BAE
   @LBGAML-25390 @LBGAML-19250  @Drop4 
  Scenario Outline: TC018-System to adhere to MaxItems limits for disclosures set by NCA-Personal Customer L2
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And 11"DrivingLicence"in AddItem and select"<Country>","<Value>"
    And 4"Passport"in AddItem and select"<Country>","<Value>"
    And 11"Address"in AddItem and select"<Country>","<Value>"
    And 11"PhoneNumber"in AddItem and select"Personal","<Value>"
    And 11"EmailAddress"in AddItem and select"","<Email>"
    And 4"AddOtherItemStandard"in other standard and select"<OfficialIDCard>","<Value>"
    And 6"AddOtherItemStandard"in other standard and select"<NIN>","<Value>"
    And 2"AddOtherItemStandard"in other standard and select"Taxpayer ID number","<Value>"
    And 11"AddOtherItemStandard"in other standard and select"Website Address","<Value>"
    When link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    #And LinkCustomerToCase "<CustomerName2>","<SuccessMessage>"
    And Create Disclosure
    Then Verify Hint Icon and Values are present
    And verify 11 updated "DrivingLicense" "<CustomerType>"reflected in Disclosure
    And verify 4 updated "Passport" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "Address" "<CustomerType>"reflected in Disclosure
    And verify 2 updated "Tax Reference" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "Phone Number" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "Email Address" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "WebAddress" "<CustomerType>"reflected in Disclosure
    And verify 4 updated "Official ID Card" "<CustomerType>"reflected in Disclosure
    And verify 6 updated "National Insurance Number" "<CustomerType>"reflected in Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Mass validate Subject
    And Validate Other Informations
    And Validate Reason
    And Mass validate Subject
    Then verify Error "<message>"
    And Delete 2"Address" "<CustomerType>"in Disclosure
    Then verify Error "<message1>"
    When Delete 1"DrivingLicence" "<CustomerType>"in Disclosure
    Then verify Error "<message2>"
    And Delete 1"Passport" "<CustomerType>"in Disclosure
    Then verify Error "<message3>"
    And Delete 1"Official ID Card" "<CustomerType>"in Disclosure
    Then verify Error "<message4>"
    And Delete 1"National Insurance Number" "<CustomerType>"in Disclosure
    Then verify Error "<message5>"
    And Delete 1"Tax Reference" "<CustomerType>"in Disclosure
    Then verify Error "<message6>"
    And Delete 1"Phone Number" "<CustomerType>"in Disclosure
    Then verify Error "<message8>"
    And Delete 1"Email Address" "<CustomerType>"in Disclosure
    Then verify Error "<message7>"
    And Delete 1"WebAddress" "<CustomerType>"in Disclosure
    Then verify Error "<SuccessMessage>"
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
 And Logout
    #And SendDisclosureFileToNCA "<SuccessMessage>"
    Examples: 
      | Value  | Email | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName | CustomerType | CustomerName2 | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | message                                                                                                                                       | message1                                                                                                                                              | message2                                                                                                                                      | message3                                                                                                                                              | message4                                                                                                                                       | message5                                                                                                                                          | message6                                                                                                                                           | message7                                                                                                                                          | message8                                                                                                                                            |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_030%  | Personal     | UT_CUS_031%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC050 - Approval failed. Driving License information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC049 - Approval failed. Passport information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC051 - Approval failed. Official ID Card information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC052 - Approval failed. NI Number information items provided in Step 2:Subjects exceed maximum item limit of 5 for at least one Subject. | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_200%  | Non-Personal | UT_CUS_201%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |                                                                                                                                                       |                                                                                                                                               |                                                                                                                                                       |                                                                                                                                                | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |

  #----------------------->Author Muthu BAE
  @LBGAML-25390  @LBGAML-19250 @Drop4 
  Scenario Outline: TC019-System to adhere to MaxItems limits for disclosures set by NCA-Personal Associated Party l2
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    And 4"Passport"in AddItem and select"<Countryofissue>","<Value>"
    And 11"DrivingLicence"in AddItem and select"<Countryofissue>","<Value>"
    And 12"Address"in AddItem and select"<Countryofissue>","<Value>"
    And 4"AddOtherItemStandard"in other standard and select"<OfficialIDCard>","<Value>"
    And 6"AddOtherItemStandard"in other standard and select"<NIN>","<Value>"
    And 2"AddOtherItemStandard"in other standard and select"Taxpayer ID number","<Value>"
    And 11"PhoneNumber"in AddItem and select"Personal","<Value>"
    And 11"EmailAddress"in AddItem and select"","<Email>"
    And 11"AddOtherItemStandard"in other standard and select"Website Address","<Value>"
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    #And LinkAssociatedPartyToCase "<CustomerName2>","<CustomerType>"
    And Create Disclosure
    Then Verify Hint Icon and Values are present
    And verify 11 updated "DrivingLicense" "<CustomerType>"reflected in Disclosure
    And verify 4 updated "Passport" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "Address" "<CustomerType>"reflected in Disclosure
    And verify 2 updated "Tax Reference" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "Phone Number" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "Email Address" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "WebAddress" "<CustomerType>"reflected in Disclosure
    And verify 4 updated "Official ID Card" "<CustomerType>"reflected in Disclosure
    And verify 6 updated "National Insurance Number" "<CustomerType>"reflected in Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Mass validate Subject
    And Validate Other Informations
    And Validate Reason
    And Mass validate Subject
    Then verify Error "<message>"
    And Delete 3"Address" "<CustomerType>"in Disclosure
    Then verify Error "<message1>"
    When Delete 1"DrivingLicence" "<CustomerType>"in Disclosure
    Then verify Error "<message2>"
    And Delete 1"Passport" "<CustomerType>"in Disclosure
    Then verify Error "<message3>"
    And Delete 1"Official ID Card" "<CustomerType>"in Disclosure
    Then verify Error "<message4>"
    And Delete 1"National Insurance Number" "<CustomerType>"in Disclosure
    Then verify Error "<message5>"
    And Delete 1"Tax Reference" "<CustomerType>"in Disclosure
    Then verify Error "<message6>"
    And Delete 1"Phone Number" "<CustomerType>"in Disclosure
    Then verify Error "<message8>"
    And Delete 1"Email Address" "<CustomerType>"in Disclosure
    Then verify Error "<message7>"
    And Delete 1"WebAddress" "<CustomerType>"in Disclosure
    Then verify Error "<SuccessMessage>"
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
 And Logout
    #And SendDisclosureFileToNCA "<SuccessMessage>"
    Examples: 
      | Value  | Email | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName     | CustomerType | CustomerName2    | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | message                                                                                                                                       | message1                                                                                                                                              | message2                                                                                                                                      | message3                                                                                                                                              | message4                                                                                                                                       | message5                                                                                                                                          | message6                                                                                                                                           | message7                                                                                                                                          | message8                                                                                                                                            |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | AutomationTest1  | Personal     | AutomationTest2  |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC050 - Approval failed. Driving License information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC049 - Approval failed. Passport information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC051 - Approval failed. Official ID Card information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC052 - Approval failed. NI Number information items provided in Step 2:Subjects exceed maximum item limit of 5 for at least one Subject. | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | automationtest21 | Non-Personal | automationtest22 |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |                                                                                                                                                       |                                                                                                                                               |                                                                                                                                                       |                                                                                                                                                | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |

  #----------------------->Author Muthu BAE
   @LBGAML-25390 @LBGAML-19250  @Drop4 
  Scenario Outline: TC020-System to adhere to MaxItems limits for disclosures set by NCA-Personal Associated Party l1
    Given User logs into Netreveal Application PP L1UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    And 11"DrivingLicence"in AddItem and select"<Countryofissue>","<Value>"
    And 4"Passport"in AddItem and select"<Countryofissue>","<Value>"
    And 12"Address"in AddItem and select"<Countryofissue>","<Value>"
    And 11"PhoneNumber"in AddItem and select"Personal","<Value>"
    And 11"EmailAddress"in AddItem and select"","<Email>"
    And 4"AddOtherItemStandard"in other standard and select"<OfficialIDCard>","<Value>"
    And 6"AddOtherItemStandard"in other standard and select"<NIN>","<Value>"
    And 2"AddOtherItemStandard"in other standard and select"Taxpayer ID number","<Value>"
    And 11"AddOtherItemStandard"in other standard and select"Website Address","<Value>"
    When LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    #And LinkAssociatedPartyToCase "<CustomerName2>","<CustomerType>"
    And Create Disclosure
    Then Verify Hint Icon and Values are present
    And verify 11 updated "DrivingLicense" "<CustomerType>"reflected in Disclosure
    And verify 4 updated "Passport" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "Address" "<CustomerType>"reflected in Disclosure
    And verify 2 updated "Tax Reference" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "Phone Number" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "Email Address" "<CustomerType>"reflected in Disclosure
    And verify 11 updated "WebAddress" "<CustomerType>"reflected in Disclosure
    And verify 4 updated "Official ID Card" "<CustomerType>"reflected in Disclosure
    And verify 6 updated "National Insurance Number" "<CustomerType>"reflected in Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Mass validate Subject
    And Validate Other Informations
    And Validate Reason
    And Mass validate Subject
    Then verify Error "<message>"
    And Delete 3"Address" "<CustomerType>"in Disclosure
    Then verify Error "<message1>"
    When Delete 1"DrivingLicence" "<CustomerType>"in Disclosure
    Then verify Error "<message2>"
    And Delete 1"Passport" "<CustomerType>"in Disclosure
    Then verify Error "<message3>"
    And Delete 1"Official ID Card" "<CustomerType>"in Disclosure
    Then verify Error "<message4>"
    And Delete 1"National Insurance Number" "<CustomerType>"in Disclosure
    Then verify Error "<message5>"
    And Delete 1"Tax Reference" "<CustomerType>"in Disclosure
    Then verify Error "<message6>"
    And Delete 1"Phone Number" "<CustomerType>"in Disclosure
    Then verify Error "<message8>"
    And Delete 1"Email Address" "<CustomerType>"in Disclosure
    Then verify Error "<message7>"
    And Delete 1"WebAddress" "<CustomerType>"in Disclosure
    Then verify Error "<SuccessMessage>"
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
 And Logout
    #And SendDisclosureFileToNCA "<SuccessMessage>"
    Examples: 
      | Value  | Email | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName     | CustomerType | CustomerName2    | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | message                                                                                                                                       | message1                                                                                                                                              | message2                                                                                                                                      | message3                                                                                                                                              | message4                                                                                                                                       | message5                                                                                                                                          | message6                                                                                                                                           | message7                                                                                                                                          | message8                                                                                                                                            |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | AutomationTest1  | Personal     | AutomationTest2  |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC050 - Approval failed. Driving License information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC049 - Approval failed. Passport information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC051 - Approval failed. Official ID Card information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC052 - Approval failed. NI Number information items provided in Step 2:Subjects exceed maximum item limit of 5 for at least one Subject. | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | automationtest21 | Non-Personal | automationtest22 |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |                                                                                                                                                       |                                                                                                                                               |                                                                                                                                                       |                                                                                                                                                | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |

  #----------------------->Author Muthu BAE
   @LBGAML-25390 @LBGAML-20711 @Drop4 
  Scenario Outline: TC021-Legal Entity ukVATNumber Pattern Requirement-Non-Personal - Associated Party_IFS
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And Create1CorporateAssociatedParty "<AssociatedPartyCompanyName>","<AssociatedPartyTaxNumber>","<VATNumber>","<AssociatedPartyPrimaryActvity>"
    Then verify "<errormessage>"
    And Create1CorporateAssociatedParty "<AssociatedPartyCompanyName>","<AssociatedPartyTaxNumber>","<VATNumber2>","<AssociatedPartyPrimaryActvity>"
    Then verify "<SuccessMessage>"
    And SearchAssociatedParty "<CustomerName2>","<CustomerType>"
    When Enter "<VATNumber>" in VAT Number and verify "<errormessage>"
    When Enter "<VATNumber2>" in VAT Number and verify "<SuccessMessage>"
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    When Enter "<VATNumber>" in VAT Number and verify "<errormessage>"
    When Enter "<VATNumber2>" in VAT Number and verify "<SuccessMessage>"
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkAssociatedPartyToCase "<CustomerName2>","<CustomerType>"
    And LinkAssociatedPartyToCase "<CustomerName2>","<CustomerType>"
    And Create Disclosure
    When Enter "<VATNumber>" in VAT Number and verify "<errormessage>" in Discloure for "Main"
    When Enter "<VATNumber2>" in VAT Number and verify "<SuccessMessage>" in Discloure for "Main"
    When Enter "<VATNumber>" in VAT Number and verify "<errormessage>" in Discloure for "Other"
    When Enter "<VATNumber2>" in VAT Number and verify "<SuccessMessage>" in Discloure for "Other"
    And ValidateReportingSource "<Bank_Sort_Code>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    And Logout
    Examples: 
      | AssociatedPartyCompanyName | AssociatedPartyTaxNumber | VATNumber | VATNumber2   | AssociatedPartyPrimaryActvity | CustomerName | CustomerType | CustomerName2 | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | errormessage                                                                                                                                                                                                                                           |
      | VATNUMBER                  | AB123123                 |      1720 | 690006300352 | AB123123                      | VATNUMBER%   | Non-Personal | Test Corp1%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRN5606 - The VAT Number must be either: The standard format is 9 or 12 numeric, with an optional GB prefix OR be prefixed with GD and be followed by 3 numbers between 000 and 499  OR be prefixed with HA followed by 3 numeric between 500 and 999. |

  ###----------------------------Drop-5----------------------------------------------##
  #Author by Muthu
  #Below scenario need to add database also 
   @LBGAML-25390 @LBGAML-21149  @Drop5
  Scenario Outline: If more than one link between one customer and a Main Customer, Create Disclosure errors when both subjects are linked to the Case
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And verify source data by checking the Related As field cannot be edited
    And verify link "<CustomerName1>" and "<ErrorMessage1>" is displayed
    And verify link "<CustomerName3>" and "<SuccessMessage>" is displayed
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName1>","<CustomerType>"
    And Delete existing data
    And verify link "<CustomerName>" and "<ErrorMessage1>" is displayed
    And verify link "<CustomerName3>" and "<SuccessMessage>" is displayed
    And Logout
    Examples: 
      | CustomerName | CustomerName1 | SuccessMessage                         | CustomerName3   | CustomerID       | CustomerID1      | ErrorMessage                                         | ErrorMessage1                                                                        |
      | Test 224     | Test 249      | CFG-20009 - Workflow action completed. | UT_CUS_007_NAME | CUST-CT-10101224 | CUST-CT-10101249 | Address provided does not match the standard format. | WRN5599 - This Customer is already linked via source data and cannot be linked again |

  #-----------------------------------------------Sprint-104------------------------------------------------------------
  #----------------------->Author Prasanth  BAE
  @LBGAML-23118  @LBGAML-25587 @Regression @drop5
  Scenario Outline: TC001-NCA Data Validation Removals/Additions - Functional Changes_Disclosure Narrative
    Given User logs into Netreveal Application"l2investigatoruk","Password1"
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    And Delete existing data
    And link a New Case"<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Reporting Details"<RequestDefence>"
    Then Verify error msg for Non acceptable spl character in case Narrative"Lorem\t ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec qu"
    And Verify error msg for Non acceptable spl character in case Narrative"Lorem\n ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec qu"
    And Verify error msg for Non acceptable spl character in case Narrative"Lorem\f ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec qu"
    And Verify error msg for Non acceptable spl character in case Narrative"Lorem\r ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec qu"
    And Verify error msg for Non acceptable spl character in case Narrative"Lorem | ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec qu"
    And Verify error msg for Non acceptable spl character in case Narrative"Lorem \ ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec qu"
    And Verify error msg for Non acceptable spl character in case Narrative"Lorem \ ipsum dolor sit"
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerName    | CustomerType | CaseType   | Consent | CASE_DESCRIPTION            | RequestDefence | KnownLEAInterest | LEAInterestLocation | Bank_Sort_Code | SuccessMessage                         |  |
      | UT_CUS_019_NAME | Personal     | Manual SAR |         | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  |
      | UT_CUS_199_NAME | Non-Personal | Manual SAR |         | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  |

  @LBGAML-21355 @TC-536579 @drop5
  Scenario Outline: Creating case from Associated party summary screen doesn't lead to Case details screen
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And Delete existing data
    And LinkAssociatedPartyToNewCase "<CaseType>","<Consent>"
    And Create Disclosure
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      | A%           | Personal     |         111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-23344 @TC-537718 @TC-537718  @LBGAML-25396 @drop5
  Scenario Outline: CR - IBAN mapping is not correct when it comes to CB_transactions_CB Transactions_Disclosure on Main Subject as Originator
    Given User logs into Netreveal Application CBL2User
    When CreateCaseFromHomePage
    And LinkTransactionsToCaseUsingId "<TransactionID>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And LinkTransactionsToCaseUsingId "<TransactionID1>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And LinkTransactionsToCaseUsingId "<TransactionID2>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And LinkTransactionsToCaseUsingId "<TransactionID3>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And select "<MainSubject>" and create disclosure
    And verify "Step3B" validate is displayed
    And Type dropdown field is not populated any value in transaction
    And IBAN field is not populated with any value
    And otherAccountReference field is populated with Originator IBAN/Account RefNumber
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType1>"
    When Validate Subject Details for other customer"<CustomerType1>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | MainSubject     | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         | CustomerType1 | TransactionID     | TransactionID1    | TransactionID2    | TransactionID3    |
      | UT_CUS_018_NAME | A%           | Personal     |         111111 | CFG-20009 - Workflow action completed. | Non-Personal  | CB_100263_0810_16 | CB_100263_0810_17 | CB_100376_1805_02 | CB_100376_1805_03 |

  @LBGAML-23344 @TC-537718 @TC-537718 @LBGAML-20155  @LBGAML-25396 @drop5
  Scenario Outline: CR - IBAN mapping is not correct when it comes to CB_transactions_CB Transactions_Disclosure on Main Subject as Beneficiary
    Given User logs into Netreveal Application CBL2User
    When CreateCaseFromHomePage
    And LinkTransactionsToCaseUsingId "<TransactionID>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And LinkTransactionsToCaseUsingId "<TransactionID1>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And LinkTransactionsToCaseUsingId "<TransactionID2>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And LinkTransactionsToCaseUsingId "<TransactionID3>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And select "<MainSubject>" and create disclosure
    And verify "Step3B" validate is displayed
    And Type dropdown field is not populated any value in transaction
    And IBAN field is not populated with any value
    And otherAccountReference field is populated with Originator IBAN/Account RefNumber
    And delete main party in "Add","3A"
    And delete main party in "Add","3A"
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType1>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | MainSubject     | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         | CustomerType1 | TransactionID     | TransactionID1    | TransactionID2    | TransactionID3    |
      | UT_CUS_191_NAME | A%           | Personal     |         111111 | CFG-20009 - Workflow action completed. | Non-Personal  | CB_100263_0810_16 | CB_100263_0810_17 | CB_100376_1805_02 | CB_100376_1805_03 |

  @LBGAML-23299 @TMENDURE-32697 @TC-537600  @LBGAML-25396 @drop5
  Scenario Outline: Disclosure screen CB_transactions Main party account and other party account showing same IBAN details
    Given User logs into Netreveal Application CBL2User
    When CreateCaseFromHomePage
    And LinkTransactionsToCaseUsingId "<TransactionID>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And LinkTransactionsToCaseUsingId "<TransactionID1>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And select "<MainSubject>" and create disclosure
    And verify "Step3B" validate is displayed
    And Type dropdown field is not populated any value in transaction
    And IBAN field is not populated with any value
    And otherAccountReference field is populated with Originator IBAN/Account RefNumber
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType1>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    And Logout

    Examples: 
      | MainSubject     | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         | CustomerType1 | TransactionID | TransactionID1 |
      | Maile Whitfield | A%           | Personal     |         111111 | CFG-20009 - Workflow action completed. | Non-Personal  | 22470_100245  | 22470_100250   |

  @LBGAML-23299 @TMENDURE-32697 @TC-537600  @LBGAML-25396 @drop5
  Scenario Outline: Disclosure screen CB_transactions Main party account and other party account showing same IBAN details
    Given User logs into Netreveal Application CBL2User
    When CreateCaseFromHomePage
    And LinkTransactionsToCaseUsingId "<TransactionID>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And LinkTransactionsToCaseUsingId "<TransactionID1>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And select "<MainSubject>" and create disclosure
    And verify "Step3B" validate is displayed
    And Type dropdown field is not populated any value in transaction
    And IBAN field is not populated with any value
    And otherAccountReference field is populated with Originator IBAN/Account RefNumber
    And ValidateReportingSource "<Bank_Sort_Code>"
    And Validate Subject Details"<CustomerType1>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Subject Details for other customer"<CustomerType>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"
    And Logout

    Examples: 
      | MainSubject      | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         | CustomerType1 | TransactionID | TransactionID1 |
      | Jessamine Maddox | A%           | Personal     |         111111 | CFG-20009 - Workflow action completed. | Non-Personal  | 22470_100245  | 22470_100250   |
  
  @LBGAML-24122 @TMENDURE-34512 @Regression @Sprint-117
  Scenario Outline: Linked Status Reported and closed_1_Auto
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<CaseType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And UpdateFMBookEntity
    And ToBeInvestigated
    And LinkToNewCase
    And LinkAssociatedPartyToCase "<CustomerName>","<CustomerType>"
    And Create Disclosure
    And ValidateReportingSource "<ReportingSortCode>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And validate Address Details
    And Validate Reporting Details""
    When Validate Defence Request Details""
    And Add 1 new "Criminal/TerrorristProperty"  data and selected "Account" dropdown field
    When Validate Reason
    And Validate Other Informations
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
	And Verify Disclosure Status"Approved"
    And SendDisclosureFileToNCA "<SuccessMessage>"
	And Verify Disclosure Status"<DisclosureStatus>"
	And Logout
	Given User logs into Netreveal Application lbgdev User
	 When NavigateToGroupWorkAndAllDisclosures
    And SearchDisclosureByDisclosureID ""
    And Update "<SARID>"
	And Verify Disclosure Status"Reported and Closed"
	And Verify Alert status "Linked"
   
    Examples: 
      | Consent | DisclosureStatus           | SARID  | CustomerType | CustomerName | CaseType               | AlertTypeOrSubType1         | AlertId | ReportingSortCode | SuccessMessage                           | RequestDefence |
      |         | Portal Submission Required | 112233 | Personal     | Test         | AML - Financial Markets | AML - Correspondent Banking |         |            111111 | CFG-20009 - Workflow action completed.  | DAML           |
      
      #Sprint feature added below

  #-------------------------------------------Sprint 104---------------------------------------------------------------------
  #---------------Author Prasanth BAE
  @LBGAML-20296 @LBGAML-20296 @drop6
  Scenario Outline: Close as non suspicious - key action is missing
    Given User logs into Netreveal Application"l2investigatorfmuk","Password1"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Verify CloseAs_Non_Suspicious Key action is present"<Reason>","<>"

    Examples: 
      | SuccessMessage                         | Reason           | Alert_Description                                               | AlertTypeOrSubType      | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | CFG-20009 - Workflow action completed. | Already Reported | 001_FLM_Alert_Link Customer to New Alert-Testing Alert Creation | AML - Financial Markets | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  #---------------Author Muthu BAE
   @LBGAML-25583 @LBGAML-20152 @drop6
  Scenario Outline: 003_Investigator L1_Alert_Link Associated Party to New Alert
    Given User logs into Netreveal Application"<UserName>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","Consent"
    And LinkAssociatedPartyToCase "<CustomerName1>","<CustomerType>"
    And LinkAssociatedPartyToCase "<CustomerName2>","<CustomerType>"
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    Then Search Alert by Alert ID "<AlertId>"
    And Logout 
    Examples: 
      | UserName           | Password  | AlertId | CustomerType1 | CustomerType | CustomerName1 | CustomerName2 | Alert_Description                                | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssociatedPartyFirstName | AssociatedPartyFirstName1 | AssociatedPartyLastName | SuccessMessage                         |
      | Teamleaderconsents | Password1 |         | Non-Personal  | Personal     | A%            | T%            | 003_FLM_Alert_Link Associated Party to New Alert | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | T%                       | ABC                       |                         | CFG-20009 - Workflow action completed. |

  #---------------Author Muthu BAE
  @LBGAML-25583  @LBGAML-20152 @drop6
  Scenario Outline: 003_Investigator L1_Alert_Link Associated Party to New Alert
    Given User logs into Netreveal Application"<UserName>"
    When NavigateToBackOfficeAndSubjectsAndAssociatedParties
    And SearchAssociatedParty "<CustomerName>","<CustomerType>"
    And QuickCreateAlertFromHomePage
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    Then Search Alert by Alert ID "<AlertId>"
And Logout 
    Examples: 
      | UserName           | Password  | AlertId | CustomerType1 | CustomerType | CustomerName | CustomerName2 | Alert_Description                                | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssociatedPartyFirstName | AssociatedPartyFirstName1 | AssociatedPartyLastName | SuccessMessage                         |
      | Teamleaderconsents | Password1 |         | Non-Personal  | Personal     | A%           | T%            | 003_FLM_Alert_Link Associated Party to New Alert | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | T%                       | ABC                       |                         | CFG-20009 - Workflow action completed. |

  #---------------Author Muthu BAE
  @LBGAML-10796 @drop6
  Scenario Outline: [INTERNAL] - Case Action "Update Consent" can override INITIAL_CONSENT_TIMESTAMP of linked alert
    Given User logs into Netreveal Application"<UserName>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","Consent"
    Given User logs into Netreveal Application"<UserName1>","<Password>"
    When NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    Then Search Alert by Alert ID "<AlertId>"
    #And Create case "<TypeSubType>" and "<Consent>"
    And KeyActionUpdateConsent "<SuccessMessage>"

    Examples: 
      | UserName1          | UserName      | Password  | AlertId | CustomerType1 | CustomerType | CustomerName | CustomerName2 | Alert_Description                                | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssociatedPartyFirstName | AssociatedPartyFirstName1 | AssociatedPartyLastName | SuccessMessage                         |
      | teamleaderconsents | l2invconsents | Password1 |         | Non-Personal  | Personal     | A%           | T%            | 003_FLM_Alert_Link Associated Party to New Alert | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | T%                       | ABC                       |                         | CFG-20009 - Workflow action completed. |

  #-------------------------------------------Sprint 104---------------------------------------------------------------------
  #---------------Author Muthu BAE
  @LBGAML-23397 @TMENDURE-32988  @LBGAML-25396 @drop6
  Scenario Outline: If either of the party in CB transactions is subcustomer and other party is counterparty then in disclosure screen otherparty customer reference is not displaying_3_SubCustomer (B) and Counterparty (O) where Beneficiary is Main
    Given User logs into Netreveal Application CBL2User
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And LinkTransactionsToCaseUsingId "<TransactionID>","CBTransaction"
    And Select 1 Transaction  In Listview and Link Alert
    When ToBeInvestigated
    And LinkToNewCase
    When Create Disclosure
    And verify "Step3B" validate is displayed
    And verify CustomerReferenceNumber populated with origination and otherRefNumber
    And Logout

    Examples: 
      | TransactionID     | AlertId | Alert_Description                                | AlertTypeOrSubType          | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | SuccessMessage                         |  |
      |            100004 |         | 003_FLM_Alert_Link Associated Party to New Alert | AML - Correspondent Banking | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |  |
      |            100003 |         | 003_FLM_Alert_Link Associated Party to New Alert | AML - Correspondent Banking | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |  |
      | CB001200901290022 |         | 003_FLM_Alert_Link Associated Party to New Alert | AML - Correspondent Banking | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |  |
      | CB_100263_0810_17 |         | 003_FLM_Alert_Link Associated Party to New Alert | AML - Correspondent Banking | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |  |
      | 22470_100239      |         | 003_FLM_Alert_Link Associated Party to New Alert | AML - Correspondent Banking | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |  |
      | CB_100376_0810_39 |         | 003_FLM_Alert_Link Associated Party to New Alert | AML - Correspondent Banking | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |  |
      | CB001200901290022 |         | 003_FLM_Alert_Link Associated Party to New Alert | AML - Correspondent Banking | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |  |
      | CB_100263_1805_01 |         | 003_FLM_Alert_Link Associated Party to New Alert | AML - Correspondent Banking | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CFG-20009 - Workflow action completed. |  |

  #----------------------->Author Muthu BAE
  @LBGAML-23401 @drop6
  Scenario Outline: NCA-Mass validation is successful even though an invalid VAT number present in disclosure screen for Associated party
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToMyWorkAndMyCasesAndCreateCase
    And VerifyMandatoryFieldsAndCreateCase "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And LinkAssociatedPartyToCase "<CustomerName>","<CustomerType>"
    And Create Disclosure
    Then Mass validate Subject
    And verify "<ErrorMessage>" is present
    When Enter "<VATNumber>" in VAT Number and verify "<errormessage>" in Discloure for "Main"
    When Enter "<VATNumber2>" in VAT Number and verify "<SuccessMessage>" in Discloure for "Main"
    And ValidateReportingSource "<Bank_Sort_Code>"
    When Validate Reporting Details"<RequestDefence>"
    And validate Address Details
    And Validate Other Informations
    And Validate Reason
    And ApproveDisclosureAndValidateStatus "<SuccessMessage>"
    And SendDisclosureFileToNCA "<SuccessMessage>"

    Examples: 
      | VATNumber2 | ErrorMessage                                                                                                                                                                                                                                           | AssociatedPartyPrimaryActvity | CustomerName | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | errormessage                                                                                                                                                                                                                                           |
      |  123123123 | WRN5606 - The VAT Number must be either: The standard format is 9 or 12 numeric, with an optional GB prefix OR be prefixed with GD and be followed by 3 numbers between 000 and 499  OR be prefixed with HA followed by 3 numeric between 500 and 999. | AB123123                      | VVAT         | Non-Personal |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRN5606 - The VAT Number must be either: The standard format is 9 or 12 numeric, with an optional GB prefix OR be prefixed with GD and be followed by 3 numbers between 000 and 499  OR be prefixed with HA followed by 3 numeric between 500 and 999. |

  #----------------------->Author Muthu BAE
  @LBGAML-16267 @check @drop6
  Scenario Outline: CB Transaction tab > in search for CB transaction section > Duplicate values seen in few dropddown fields
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>","<CustomerType>"
    Then verify TransactionType dropdown values
    And verify OroginalCurrency dropdown values
    And verify TransactionChannel dropdown values
    And Logout

    Examples: 
      | CustomerName | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |  |
      | c%           | Personal     |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |  |

  #----------------------->Author Muthu BAE
  @LBGAML-20360 @TMENDURE-20360 @check @drop6
  Scenario Outline: Jed-CB-12 months CB_transaction dashboard not showing correct value in debit/credit pie chart
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndTransactions
    And SearchTransactionByTransactionID "<TransactionID>"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    When NavigateToBackOfficeAndSubjectsAndCounterParties
    And SearchByCounterpartyID "<CounterPartyName>"
    Then verify 12Month Dashboard and Unknown value not present in cr/dr chart
    And Logout

    Examples: 
      | CounterPartyName | CustomerType | TransactionID |
      |                  | Personal     |        100003 |

  #----------------------->Author Muthu BAE
  @LBGAML-20360 @TMENDURE-20360 @check @drop6
  Scenario Outline: Jed-CB-12 months CB_transaction dashboard not showing correct value in debit/credit pie chart_Customer
    Given User logs into Netreveal Application PP L2UKUser
    When NavigateToBackOfficeAndTransactions
    And SearchTransactionByTransactionID "<TransactionID>"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    When NavigateToBackOfficeAndSubjectsAndCustomers
    And Search Customer by"<CustomerName>",""
    Then verify 12Month Dashboard and Unknown value not present in cr/dr chart

    Examples: 
      | CustomerName | CustomerType | TransactionID     |
      |              | Personal     | CB_100263_0810_17 |

  #----------------------->Author Muthu BAE
  @LBGAML-18747 @drop6
  Scenario Outline: CP screens, 'Associated Respondent Name' is null_3_Counterparty
    Given User logs into Netreveal Application CBL2User
    When NavigateToBackOfficeAndSubjectsAndCounterParties
    And SearchByCounterpartyID "<CounterPartyName>"
    And Assoiated Respondent name has been populated with value
    Then verify associate Respondent popup is displayed
    And Logout

    Examples: 
      | CounterPartyName | CustomerType |
      | CUST-CP-10101085 | Personal     |

  #----------------------->Author Muthu BAE
  @LBGAML-18747 @drop6
  Scenario Outline: CP screens, 'Associated Respondent Name' is null_3_Counterparty
    Given User logs into Netreveal Application CBL2User
    When CreateCaseFromHomePage
    And LinkCounterPartyToCase "<CounterPartyName>"
    And Assoiated Respondent name has been populated with value
    Then verify associate Respondent popup is displayed
    And Logout

    Examples: 
      | CounterPartyName | CustomerType |
      | Akamaihd         | Personal     |

  #----------------------->Author Muthu BAE
  @LBGAML-18747 @drop6
  Scenario Outline: CP screens, 'Associated Respondent Name' is null_3_Counterparty
    Given User logs into Netreveal Application CBL2User
    When QuickCreateAlertFromHomePage
    And LinkCounterPartyToCase "<CounterPartyName>"
    And Assoiated Respondent name has been populated with value
    Then verify associate Respondent popup is displayed
    And Logout

    Examples: 
      | CounterPartyName | CustomerType | TransactionID     |
      | Akamaihd         | Personal     | CB_100263_0810_17 |

  #---------------Author Muthu BAE
  @NGTM-21517 @drop6 
  Scenario Outline: Counterparty unlinked from alert is not linking to alert if user is trying to link it_1
    Given User logs into Netreveal Application"<UserName>"
    When NavigateToBackOfficeAndSubjectsAndCounterParties
    And SearchByCounterpartyID "<CounterPartyName>"
    And QuickCreateAlertFromHomePage
    And UnlinkCounterparty
    And LinkCounterPartyToCase "<CounterPartyName>"

    Examples: 
      | UserName          | AlertId | CustomerType1 | CustomerType | CustomerName | CustomerName2 | Alert_Description                                | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssociatedPartyFirstName | AssociatedPartyFirstName1 | AssociatedPartyLastName | SuccessMessage                         |
      | l2investigatoruk |          | Non-Personal  | Personal     | A%           | T%            | 003_FLM_Alert_Link Associated Party to New Alert | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | T%                       | ABC                       |                         | CFG-20009 - Workflow action completed. |

  #------------------------------------------------------- Sprint 105---------------------------------------------------------------------------------
  #---------------Author Prasanth BAE
  @LBGAML-16683 @TMENDURE-18986
  Scenario Outline: CB L1 and L2 user able to do assign to me action on CB consent alert
    Given User logs into Netreveal Application"<UserName>"
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Update consent "<Reason>"
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    And Search Alert by Alert ID "<>"
    Then Click assign to me and verify "<Message>"
    And Logout

    # Then Verify CloseAs_Non_Suspicious Key action is present"<Reason>","<>"
    Examples: 
      | Message                                                                                                  | UserName           | PassWord  | CustomerID     | SuccessMessage                         | Reason  | Alert_Description                                          | AlertTypeOrSubType          | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | WRN5708 - You do not have permission to perform this action as one of the selected entities is a consent | l1investigatoruk   | Password1 | UT_CUS_010_REF | CFG-20009 - Workflow action completed. | Consent | CB_Alert_Link Customer to New Alert-Testing Alert Creation | AML - Correspondent Banking | United Kingdom |            111111 |     |          |              |             |            |              |          |        |
      | CFG-20009 - Workflow action completed.                                                                   | l1cbplusl1consents | Password1 | UT_CUS_010_REF | CFG-20009 - Workflow action completed. | Consent | CB_Alert_Link Customer to New Alert-Testing Alert Creation | AML - Correspondent Banking | United Kingdom |            111111 |     |          |              |             |            |              |          |        |

  #----------------------->Author Muthu BAE
  @LBGAML-21469
  Scenario Outline: Counterparty name is not displayed in alert description when Counterparty is updated as Main subject_1_Customer
    Given User logs into Netreveal Application CBL2User
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And LinkCounterPartyToCase "<CounterPartyName>"
    And MakeCounterpartyAsMain
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<CounterPartyName>"

    Examples: 
      | CounterPartyName | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Muthu BAE
  @LBGAML-21469 @LBGAML-23411
  Scenario Outline: Counterparty name is not displayed in alert description when Counterparty is updated as Main subject_1_Customer
    Given User logs into Netreveal Application CBL2User
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    Then CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And LinkCounterPartyToCase "<CounterPartyName>"
    And MakeCounterpartyAsMain
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<CounterPartyName>"

    Examples: 
      | AlertId | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |  | CounterPartyName | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      |         | 01/03/2021     |                          |                         | CFG-20009 - Workflow action completed. |  | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Muthu BAE
  @LBGAML-23345 @LBGAML-23658  @LBGAML-25604  
  Scenario Outline: CR - Disclosure step 2 Name fields are not auto populating if the counterparty is personal
    Given User logs into Netreveal Application CBL2User
    When QuickCreateCaseFromHomePage
    And LinkCounterPartyToCase "<CounterPartyName>"
    And LinkCounterPartyToCase "<CounterPartyName1>"
    When Create Disclosure
    Then verify Forename2 is not populated  in personal subject
    And verify Forename1 and surname is matching with "<CounterPartyName>"
    And Enter "<EightyoneCharacter>" in Surname and verify "<SuccessMessage>"
    And Enter "<null>" in Surname and verify "<errormessage>"
    And Enter "<TwentyCharacer>" in Surname and verify "<SuccessMessage>"
    And Enter "<EightyoneCharacter" in Forename1 and verify "<SuccessMessage>"
    And Enter "<null>" in Forename1 and verify "<errormessage>"
    And Enter "<EightyCharacer" in Forename1 and verify "<SuccessMessage>"
    And Validate Subject Details"<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate Subject Details for other customer"<CustomerType>"
    And Logout

    Examples: 
      | TwentyCharacer       | SuccessMessage                         | null | CounterPartyName | CounterPartyName1 | CustomerType | TransactionID     | EightyCharacer                                                                   | EightyoneCharacter                                                                |
      | 12345678901234567890 | CFG-20009 - Workflow action completed. |      | Alexandra Tucker | Myra Dotson       | Personal     | CB_100263_0810_17 | 12345678901234567890123456789012345678901234567890123456789012345678901234567890 | 123456789012345678901234567890123456789012345678901234567890123456789012345678901 |

  #----------------------->Author Prasanth BAE
  @LBGAML-20761 @LBGAML-24413
  Scenario Outline: Matching Alerts section is showing wrong Main Subject when changed from Customer to Counterparty_1
    Given User logs into Netreveal Application CBL2User
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And LinkCounterPartyToCase "<CounterPartyName>"
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<CounterPartyName1>"
    And LinkCounterPartyToCase "<CounterPartyName>"
    And MakeCounterpartyAsMain
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<CounterPartyName>"

    Examples: 
      | CounterPartyName | CounterPartyName1 | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | Afterbuy         | Test 1            |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @LBGAML-14357
  Scenario Outline: Main customer name in My open AML alerts tab is not a hyperlink Customer
    Given User logs into Netreveal Application PP SupervisorUKUser
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Click Assign KeyAction "<UserName>","<user>"
    Given User logs into Netreveal Application PP L2UKUser
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<CounterPartyName>"
    And Logout

    Examples: 
      | UserName           | user                                 | CounterPartyName | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | L2 Investigator UK | GG_NetReveal_UK_Investigator-Level-2 | Test 1           |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @LBGAML-14357
  Scenario Outline: Main customer name in My open AML alerts tab is not a hyperlink Customer
    Given User logs into Netreveal Application PP SupervisorUKUser
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link associated party to Alert "<AssociatePartyName>","","<SuccessMessage>"
    And Click Assign KeyAction "<UserName>","<user>"
    Given User logs into Netreveal Application PP L2UKUser
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<MainCustomer>"
    And Logout

    Examples: 
      | UserName           | user                                 | AssociatePartyName | MainCustomer | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID | SuccessMessage                         |
      | L2 Investigator UK | GG_NetReveal_UK_Investigator-Level-2 | ABC                | TestAuto AP1 |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | ABC        | CFG-20009 - Workflow action completed. |

  @LBGAML-14357
  Scenario Outline: Main customer name in My open AML alerts tab is not a hyperlink Customer
    Given User logs into Netreveal Application PP SupervisorUKUser
    When NavigateToMyWorkAndMyAlertsAndCreateAlert
    And CreateAlertAndVerify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And LinkCounterPartyToCase "<CounterPartyName>"
    And Click Assign KeyAction "<UserName>","<user>"
    Given User logs into Netreveal Application PP L2UKUser
    And NavigateToGroupWorkAndAllAlertsAndSearchAllAlerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<CounterPartyName>"
    And Logout

    Examples: 
      | UserName           | user                                 | CounterPartyName | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | L2 Investigator UK | GG_NetReveal_UK_Investigator-Level-2 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

   