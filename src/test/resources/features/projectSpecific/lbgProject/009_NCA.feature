Feature: Validate the navigations of Netreveal application

  #----------------------->Author Prasanth  BAE
  @LBGAML-25376 @LBGAML-19163 @Regression @Drop1
  Scenario Outline: TC001-Ability for NetReveal to provide a number of associated workflow statuses once disclosure submitted-1
    Given User logs into NetReveal PP L2UKUser
    When Navigate to group work -> all disclosures
    Then Verify disclosures status field "NCA Rejected","Pending Submission","Submitted","Technical Status Request Failure","Technical Submission Failure" and "Reported and Closed"
    And Search disclosures "<CaseId>","<Status>" and verify disclosure status
    And Logout
    Examples: 
      | CaseId | Status    |
      | C%     | Submitted |

  @LBGAML-25376 @LBGAML-19163 @Regression @Drop1
  Scenario Outline: TC002-Ability for NetReveal to provide a number of associated workflow statuses once disclosure submitted-2
    Given User logs into NetReveal LbgDevUser
    When Navigate to workflow configurator -> workflows
    And Filter elements by element code "<ElementCode>"
    Then Verify status codes "S_DISC_API_117","S_DISC_API_119","S_DISC_API_120","S_DISC_API_121" are available

    Examples: 
      | ElementCode  |
      | S_DISC_API_% |

  #----------------------->Author Prasanth  BAE
   @LBGAML-25608 @LBGAML-25371 @LBGAML-17217 @LBGAML-22977 @LBGAML-23024 @TMENDURE-19758 @Regression @Drop1 
  Scenario Outline: TC003-Limit reason for suspicion rationale to 8000 characters for Non-Consent case
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    Then Verify narrative limit is not changed in case detail screen "<SuccessMessage>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    Then Verify error message without selecting any glossary code
    And Verify error message for non-acceptable special character in case narrative "Glossary Codes: XXF1XXWikipedia is a multilingual free online encyclopedia written � and maintained by a community of volunteers through open collaboration and a wiki-based editing system. Its editors are known as WikipediansWikipedia is a multilingual free online encyclopedia written and maintained by a community of volunteers through open collaboration and a wiki-based editing system. Its editors are known as Wikipedians."
    And Save without case narrative and verify error message
    And Verify error message in reason validation for more than 8000 and minimum 200 characters in narrative field
    And Verify maximum glossary code limit 5
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Examples: 
      | CustomerName    | CustomerType | CaseType   | Consent | CASE_DESCRIPTION            | RequestDefence | KnownLEAInterest | LEAInterestLocation | Bank_Sort_Code | SuccessMessage                         | 
      | UT_CUS_005_NAME | Personal     | Manual SAR |         | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. | 
      | UT_CUS_189_NAME | Non-Personal | Manual SAR |         | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  

  #----------------------->Author Prasanth  BAE
   @LBGAML-25608 @LBGAML-25371 @LBGAML-17217 @LBGAML-22977 @LBGAML-23024 @TMENDURE-19758 @Regression @Drop1  
  Scenario Outline: TC003-Limit reason for suspicion rationale to 8000 characters for Associated Party (Non-Consent case)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    Then Verify narrative limit is not changed in case detail screen "<SuccessMessage>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    Then Verify error message without selecting any glossary code
    And Verify error message for non-acceptable special character in case narrative "Glossary Codes: XXF1XXWikipedia is a multilingual free online encyclopedia written � and maintained by a community of volunteers through open collaboration and a wiki-based editing system. Its editors are known as WikipediansWikipedia is a multilingual free online encyclopedia written and maintained by a community of volunteers through open collaboration and a wiki-based editing system. Its editors are known as Wikipedians."
    And Save without case narrative and verify error message
    And Verify error message in reason validation for more than 8000 and minimum 200 characters in narrative field
    And Verify maximum glossary code limit 5
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Examples: 
      | CustomerName     | CustomerType | CaseType   | Consent | RequestDefence | KnownLEAInterest | LEAInterestLocation | Bank_Sort_Code | SuccessMessage                         |  |
      | AutomationTest1  | Personal     | Manual SAR |         |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  |
      | automationtest21 | Corporate    | Manual SAR |         |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  |

  #----------------------->Author Prasanth  BAE
   @LBGAML-25608 @LBGAML-25371 @LBGAML-17217 @LBGAML-22977 @LBGAML-23024 @TMENDURE-19758 @Regression @Drop1
  Scenario Outline: TC004-Limit reason for suspicion rationale to 8000 characters for Consent case
    Given User logs into NetReveal PP Consent L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    Then Verify narrative limit is not changed in case detail screen "<SuccessMessage>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    Then Verify error message without selecting any glossary code
    And Verify error message for non-acceptable special character in case narrative "Glossary Codes: XXF1XXWikipedia is a multilingual free online encyclopedia written � and maintained by a community of volunteers through open collaboration and a wiki-based editing system. Its editors are known as WikipediansWikipedia is a multilingual free online encyclopedia written and maintained by a community of volunteers through open collaboration and a wiki-based editing system. Its editors are known as Wikipedians."
    And Save without case narrative and verify error message
    And Verify error message in reason validation for more than 8000 and minimum 200 characters in narrative field
    And Verify maximum glossary code limit 5
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerName    | CustomerType | CaseType   | Consent | CASE_DESCRIPTION            | RequestDefence | KnownLEAInterest | LEAInterestLocation | Bank_Sort_Code | SuccessMessage                         |  |
      | UT_CUS_002_NAME | Personal     | Manual SAR | Consent | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  |
      | UT_CUS_190_NAME | Non-Personal | Manual SAR | Consent | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  |

  #----------------------->Author Prasanth  BAE
  @LBGAML-18263 @TMENDURE-20989 @Regression @Drop1
  Scenario Outline: TC005-Character limit for associated party email address to be reduced in disclosure for Non-Consent Case
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory field in Email address popup
    And Verify "<Email>" address field is not accepting more than 254 characters
    And Verify email is present in tree view "<Email>"
    When Edit email address "<Email1>"
    Then Verify email is present in tree view "<Email1>"
    When Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Validate email field is not accepting more than 254 characters in other information "<Email>"
    And Verify updated email in disclosure is not reflected in associated party information record "<Email2>"
    And Verify updated email in customer summary is not reflected in disclosure
    When Mass validate subject
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Download attached file and verify

    Examples: 
      | CustomerName | CustomerType | CaseType                  | Consent | KnownLEAInterest | LEAInterestLocation | Email2           | Email1                           | Email                                                                                                                                                                                                                                                          | SuccessMessage                         | Bank_Sort_Code |
      | TestAuto AP1 | Personal     | AML - Suspicious Activity |         | No               |                     | abcxyz@gmail.com | prasanth.mathialagan@mphasis.com | nbifimfcwnlqsdlsrvlbuepveewlcklkjxncdrfmtkxcvolbpzjvgowzwnhtihphtwwqstojghqhbzjxyizxzwmtfheewkrpekbnhihhppymvobpgdvgzoxlramrsczwftxapasugmhmimfajgsowuprhlekrvwvsdigzqrhusqcahjkhefbjbvbcbevjbubjbvjabjkbajkcjabvkjsabjkvbkajbvjkabjkbabsjajkdjjkbca@gmail.com | CFG-20009 - Workflow action completed. |         111111 |
      | Test Corp1   | Corporate    | AML - Suspicious Activity |         | No               |                     | abcxyz@gmail.com | prasanth.mathialagan@mphasis.com | nbifimfcwnlqsdlsrvlbuepveewlcklkjxncdrfmtkxcvolbpzjvgowzwnhtihphtwwqstojghqhbzjxyizxzwmtfheewkrpekbnhihhppymvobpgdvgzoxlramrsczwftxapasugmhmimfajgsowuprhlekrvwvsdigzqrhusqcahjkhefbjbvbcbevjbubjbvjabjkbajkcjabvkjsabjkvbkajbvjkabjkbabsjajkdjjkbca@gmail.com | CFG-20009 - Workflow action completed. |         111111 |

  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-18245 @LBGAML-23982 @TMENDURE-20989 @Regression @Drop1
  Scenario Outline: TC006-Character limit for Customer email address to be reduced in disclosure_Customer Details Screen Changes for Non-Consent Case
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory field in Email address popup
    And Verify "<Email>" address field is not accepting more than 254 characters
    And Verify email is present in tree view "<Email>"
    When Edit email address "<Email1>"
    Then Verify email is present in tree view "<Email1>"
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    Then Validate email field is not accepting more than 254 characters in other information "<Email>"
    And Verify updated email in disclosure is not reflected in customer associated information record "<Email2>"
    And Verify updated email in customer summary is not reflected in disclosure
    When Mass validate subject
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Examples: 
      | CustomerName    | CustomerType | CaseType   | Consent | CASE_DESCRIPTION            | RequestDefence | KnownLEAInterest | LEAInterestLocation | Bank_Sort_Code | SuccessMessage                         | Email2           | Email1                           | Email                                                                                                                                                                                                                                                          |
      | UT_CUS_190_NAME | Non-Personal | Manual SAR |         | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. | abcxyz@gmail.com | prasanth.mathialagan@mphasis.com | nbifimfcwnlqsdlsrvlbuepveewlcklkjxncdrfmtkxcvolbpzjvgowzwnhtihphtwwqstojghqhbzjxyizxzwmtfheewkrpekbnhihhppymvobpgdvgzoxlramrsczwftxapasugmhmimfajgsowuprhlekrvwvsdigzqrhusqcahjkhefbjbvbcbevjbubjbvjabjkbajkcjabvkjsabjkvbkajbvjkabjkbabsjajkdjjkbca@gmail.com |
      | UT_CUS_003_NAME | Personal     | Manual SAR |         | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. | abcxyz@gmail.com | prasanth.mathialagan@mphasis.com | nbifimfcwnlqsdlsrvlbuepveewlcklkjxncdrfmtkxcvolbpzjvgowzwnhtihphtwwqstojghqhbzjxyizxzwmtfheewkrpekbnhihhppymvobpgdvgzoxlramrsczwftxapasugmhmimfajgsowuprhlekrvwvsdigzqrhusqcahjkhefbjbvbcbevjbubjbvjabjkbajkcjabvkjsabjkvbkajbvjkabjkbabsjajkdjjkbca@gmail.com |

  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-17212 @LBGAML-23953 @LBGAML-25605 @TMENDURE-19753 @Regression @Drop1 
  Scenario Outline: TC007-Current Address to be changed to dropdown for Main Party (Non-Consent Case)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in address popup
    Then Verify "Yes","No" and "Unknown" values present in current address dropdown
    When Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>" and "<Type>"
    Then Verify address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>","<Type>" and values "Yes","No" and "Unknown" present in current address dropdown
    And Verify "<Type>" is not present in tree view
    When Add address details "<CurrentAddress1>","<AddressLine1_1>","<AddressLine2>","<Zip>" and "<Type1>"
    Then Verify address details "<CurrentAddress1>","<AddressLine1_1>","<AddressLine2>","<Zip>","<Type1>" and values "Yes","No" and "Unknown" present in current address dropdown
    And Verify "<Type1>" is not present in tree view
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>" and "<Type>" for other customer
    Then Verify address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>","<Type>" and values "Yes","No" and "Unknown" present in current address dropdown
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify "Yes","No" and "Unknown" are present and update "<CurrentAddress2>" in disclosure "<AddressLine1>","<AddressLine1_1>"
    When Validate subject details for other customer "<CustomerType>"
    Then Verify "Yes","No" and "Unknown" are present and update "<CurrentAddress2>" for other customer
    And Verify updated current address in disclosure is not reflected in customer screen "<CurrentAddress>","<Party>"
    And Verify updated current address in customer screen is not reflected in disclosure
    When Validate reporting details "<RequestDefence>"
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Examples: 
      | Zip    | AddressLine2 | CustomerName    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CurrentAddress2 | CurrentAddress | AddressLine1 | Type | CurrentAddress1 | AddressLine1_1 | Type1      | CaseType   | CASE_DESCRIPTION            | Consent | CustomerID     | SuccessMessage                         | Bank_Sort_Code | Party    |
      | 123456 | abcd         | UT_CUS_004_NAME | Personal     |                | No               |                     | Unknown         | No             |          123 | Home | Yes             |            333 | Registered | Manual SAR | Automation Case Discription |         | UT_CUS_005_REF | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | 123456 | abcd         | UT_CUS_189_NAME | Non-Personal |                | No               |                     | Unknown         | No             |          123 | Home | Yes             |            333 | Registered | Manual SAR | Automation Case Discription |         | UT_CUS_190_REF | CFG-20009 - Workflow action completed. |         111111 | Customer |

  #----------------------->Author Prasanth  BAE
  @LBGAML-17213 @TMENDURE-19754 @Regression @Drop1 
  Scenario Outline: TC008-Current Address to be changed to dropdown for Associated Party (Non-Consent Case)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in address popup
    Then Verify "Yes","No" and "Unknown" values present in current address dropdown
    When Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>" and "<Type>"
    Then Verify address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>","<Type>" and values "Yes","No" and "Unknown" present in current address dropdown
    And Verify "<AddressType>" is not present in tree view
    When Add address details "<CurrentAddress1>","<AddressLine1_1>","<AddressLine2>","<Zip>" and "<Type1>"
    Then Verify address details "<CurrentAddress1>","<AddressLine1_1>","<AddressLine2>","<Zip>","<Type1>" and values "Yes","No" and "Unknown" present in current address dropdown
    And Verify "<Type1>" is not present in tree view
    When Link associated party to new case "<CaseType>","<Consent>"
    And Link associated party to case "<CustomerName2>","<CustomerType>"
    And Delete existing associated party data after link
    And Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>" and "<Type>" for other party
    Then Verify address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>","<Type>" and values "Yes","No" and "Unknown" present in current address dropdown
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify "Yes","No" and "Unknown" are present and update "<CurrentAddress2>" in disclosure "<AddressLine1>","<AddressLine1_1>"
    When Validate subject details for other customer "<CustomerType>"
    Then Verify "Yes","No" and "Unknown" are present and update "<CurrentAddress2>" for other customer
    And Verify updated current address in disclosure is not reflected in customer screen "<CurrentAddress>","<Party>"
    And Verify updated current address in customer screen is not reflected in disclosure
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
  And Logout
    Examples: `
      | Zip    | AddressLine2 | CustomerName     | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CurrentAddress2 | CurrentAddress | AddressLine1 | Type | CurrentAddress1 | AddressLine1_1 | Type1      | CaseType   | Consent | CustomerName2    | SuccessMessage                         | Bank_Sort_Code | Party |
      | 123456 | abcd         | AutomationTest2  | Personal     |                | No               |                     | No              | Unknown        |          123 | Home | Yes             |            111 | Registered | Manual SAR |         | AutomationTest3  | CFG-20009 - Workflow action completed. |         111111 |       |
      | 123456 | abcd         | AutomationTest23 | Corporate    |                | No               |                     | No              | Unknown        |          123 | Home | Yes             |            111 | Registered | Manual SAR |         | AutomationTest29 | CFG-20009 - Workflow action completed. |         111111 |       |

  #----------------------->Author Muthu  BAE
  @LGAML-25351 @LBGAML-17214 @TMENDURE-19755 @Regression @Drop1  
  Scenario Outline: TC009-Telephone Type to be Mandatory for_Personal/Non Personal Customers(Non-Consent Case)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in phone number popup
    And Verify "Fixed" and "Mobile" values present in number type dropdown in phone number popup
    When Add phone number details "<Number>","<PersonalBusiness>","<NumberType>"
    Then Verify phone number details "<Number>","<PersonalBusiness>","<NumberType>" fields and "Fixed","Mobile" number type dropdown values present in edit screen
    And Verify number type "<NumberType>" is not present in phone tree view
    When Add phone number details "<Number1>","<PersonalBusiness>","<NumberType>"
    Then Verify phone number details "<Number1>","<PersonalBusiness>","<NumberType>" fields and "Fixed","Mobile" number type dropdown values present in edit screen
    And Verify number type "<NumberType>" is not present in phone tree view
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Add phone number details "<Number1>","<PersonalBusiness>" and "<NumberType1>" for other customer
    Then Verify phone number details "<Number1>","<PersonalBusiness>","<NumberType1>" fields and "Fixed","Mobile" number type dropdown values present in edit screen
    And Verify number type "<NumberType1>" is not present in phone tree view
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate subject details for other customer "<CustomerType>"
    Then Verify "Fixed" and "Mobile" values are present and update "<NumberType1>" in disclosure "<Number>","<Number1>"
    And Verify "Fixed" and "Mobile" values are present and update "<NumberType1>" in disclosure for other customer
    And Verify updated values in disclosure are not reflected in customer associated information record "<NumberType>","<Party>"
    And Verify updated mobile in customer summary is not reflected in disclosure
    When Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Examples: 
      | Party    | Consent | CustomerName    | CustomerID     | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | PersonalBusiness | Number    | Number1   | NumberType | NumberType1 | CaseType         | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Customer |         | UT_CUS_030_NAME | UT_CUS_031_REF | Personal     |                | No               |                     | Personal         | 987654321 | 123456789 | Fixed      | Mobile      | AML - Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |
      | Customer |         | UT_CUS_198_NAME | UT_CUS_199_REF | Non-Personal |                | No               |                     | Personal         | 987654321 | 123456789 | Fixed      | Mobile      | AML - Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  #----------------------->Author Muthu  BAE
  @LBGAML-17215 @TMENDURE-19755 @Regression @Drop1
  Scenario Outline: TC010-Telephone Type to be Mandatory for_Personal/Non Personal Associated Party(Non-Consent Case)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in phone number popup
    And Verify "Fixed" and "Mobile" values present in number type dropdown in phone number popup
    When Add phone number details "<Number>","<PersonalBusiness>","<NumberType>"
    Then Verify phone number details "<Number>","<PersonalBusiness>","<NumberType>" fields and "Fixed","Mobile" number type dropdown values present in edit screen
    And Verify number type "<NumberType>" is not present in phone tree view
    When Add phone number details "<Number1>","<PersonalBusiness>","<NumberType>"
    Then Verify phone number details "<Number1>","<PersonalBusiness>","<NumberType>" fields and "Fixed","Mobile" number type dropdown values present in edit screen
    And Verify number type "<NumberType>" is not present in phone tree view
    When Link associated party to new case "<CaseType>","<Consent>"
    And Link associated party to case "<CustomerName2>","<CustomerType>"
    And Delete existing associated party data after link
    And Add phone number details "<Number1>","<PersonalBusiness>" and "<NumberType>" for other party
    Then Verify phone number details "<Number1>","<PersonalBusiness>","<NumberType>" fields and "Fixed","Mobile" number type dropdown values present in edit screen
    And Verify number type "<NumberType>" is not present in phone tree view
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate subject details for other customer "<CustomerType>"
    Then Verify "Fixed" and "Mobile" values are present and update "<NumberType1>" in disclosure "<Number>","<Number1>"
    And Verify "Fixed" and "Mobile" values are present and update "<NumberType>" in disclosure for other customer
    And Verify updated values in disclosure are not reflected in customer associated information record "<NumberType>","<Party>"
    And Verify updated mobile in customer summary is not reflected in disclosure
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | Party | Consent | CustomerName     | CustomerName2    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | PersonalBusiness | Number    | Number1   | NumberType | NumberType1 | CaseType         | SuccessMessage                         | Bank_Sort_Code |
      |       |         | AutomationTest1  | AutomationTest2  | Personal     |                | No               |                     | Personal         | 987654321 | 123456789 | Fixed      | Mobile      | AML - Manual SAR | CFG-20009 - Workflow action completed. |         111111 |
      |       |         | automationtest21 | automationtest22 | Corporate    |                | No               |                     | Personal         | 987654321 | 123456789 | Fixed      | Mobile      | AML - Manual SAR | CFG-20009 - Workflow action completed. |         111111 |

  #----------------------->Author Muthu  BAE
  @LBGAML-25373-1 @LBGAML-17206 @TMENDURE-19492 @Regression @Drop1 
  Scenario Outline: TC011 - Transgender option for Customer-1(AML - Manual SAR)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Get gender value of both customers
    And Create disclosure
    Then Verify "","Female","Male"and"Transgender" gender values in dropdown and update for main customer "<Gender>"
    And Verify "","Female","Male"and"Transgender" gender values in dropdown and update for other customer "<Gender>"
    And Verify updated gender in disclosure is not reflected in customer summary
    And Validate address details
    And Validate other information
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    Then Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CaseType   | CASE_DESCRIPTION            | CustomerName   | CustomerID  | CustomerType | Gender      | Bank_Sort_Code | SuccessMessage                         | CASE_NAME            | CASE_DESCRIPTION            | ORGANIZATION_UNIT | TypeSubType      | SuccessMessage                         | Name           | Groups                      |
      | Manual SAR | Automation Case Discription | UT_CUS_075%    | UT_CUS_076% | Personal     | Transgender |         111111 | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Manual SAR | CFG-20009 - Workflow action completed. | Team Leader UK | GG_NetReveal_UK_Team_Leader |
      | Manual SAR | Automation Case Discription | Stephanie Toms | UT_CUS_085% | Personal     | Transgender |         111111 | CFG-20009 - Workflow action completed. | Automation Case Name | Automation Case Discription | United Kingdom    | AML - Manual SAR | CFG-20009 - Workflow action completed. | Team Leader UK | GG_NetReveal_UK_Team_Leader |

  #---------------------->  Author Muthu BAE
  @LBGAML-17207 @TMENDURE-19493 @Regression @Drop1 
  Scenario Outline: TC012 - Transgender option for AssociatedParty-1(AML - Manual SAR )
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<AssociatedPartyName>","<AssociatedPartyType>"
    And Delete existing data
    When Link associated party to new case "<CaseType>","<Consent>"
    And Link associated party to case "<AssociatedPartyName2>","<AssociatedPartyType>"
    And Delete existing associated party data after link
    And Get gender value for associated parties
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    Then Verify "","Female","Male"and"Transgender" gender values in dropdown and update for main customer "<Gender>"
    And Verify "","Female","Male"and"Transgender" gender values in dropdown and update for other customer "<Gender>"
    And Verify updated gender in disclosure is not reflected in associated party summary and update "<Gender1>"
    And Verify updated gender in summary screen is not reflected in disclosure
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | Gender1 | Consent | AssociatedPartyName | AssociatedPartyName2 | AssociatedPartyType | Gender      | Bank_Sort_Code | SuccessMessage                         | CaseType         | SuccessMessage                         |
      | Male    |         | Muthu               | Rani                 | Personal            | Transgender |         111111 | CFG-20009 - Workflow action completed. | AML - Manual SAR | CFG-20009 - Workflow action completed. |
      | Male    |         | Unknown             | Null                 | Personal            | Transgender |         111111 | CFG-20009 - Workflow action completed. | AML - Manual SAR | CFG-20009 - Workflow action completed. |

  #------------------------------------Drop1 set2------------------------------------------------------------
  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-18199 @TMENDURE-20981 @Regression @Drop1Set2
  Scenario Outline: TC013-Nationality Field mandatory on Customer summary (Passport)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer "<CustomerID>","<CustomerType>"
    And Delete existing data
    Then Verify other identification is read only
    And Verify number field is mandatory in add passport popup
    And Select "United Kingdom" in country of issue and verify number field is nine digits long
    When Add passport details "<Number>","<CountryOfIssue>" and verify
    Then Verify passport number "<Number>" is displayed in tree view
    And Edit passport details "<Number1>","<CountryOfIssue1>" and verify error message
    And Edit passport details "<Number2>","<CountryOfIssue1>" and verify
    And Verify passport number "<Number2>" is displayed in tree view

    Examples: 
      | Number1     | CustomerID | CustomerType | Number   | CountryOfIssue | Number2   | CountryOfIssue1 |
      | 22345678910 |  110716558 | Non-Personal | 12345678 | India          | 123456789 | United Kingdom  |
      | 22345678910 |  114131021 | Personal     | 12345678 | India          | 123456789 | United Kingdom  |
  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-18199 @TMENDURE-20981 @Regression @Drop1Set2
  Scenario Outline: TC014-Nationality Field mandatory on Customer and Associated party summary (Passport)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<AssociatedPartyName>","<AssociatedPartyType>"
    And Delete existing data
    Then Verify number field is mandatory in add passport popup
    And Select "United Kingdom" in country of issue and verify number field is nine digits long
    When Add passport details "<Number>","<CountryOfIssue>" and verify
    Then Verify passport number "<Number>" is displayed in tree view
    And Edit passport details "<Number1>","<CountryOfIssue1>" and verify error message
    And Edit passport details "<Number2>","<CountryOfIssue1>" and verify
    And Verify passport number "<Number2>" is displayed in tree view

    Examples: 
      | Number1     | AssociatedPartyName | AssociatedPartyType | Number   | CountryOfIssue | Number2   | CountryOfIssue1 |
      | 12345678910 | AutomationTest1     | Personal            | 12345678 | India          | 123456789 | United Kingdom  |
      | 12345678910 | automationtest21    | Corporate           | 12345678 | India          | 123456789 | United Kingdom  |

  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-17210 @TMENDURE-19496 @Drop1
  Scenario Outline: TC015 - Additions/Removals to Customer Address Type for personal/Non-Personal customers & Disclosure(Non-Consent Case)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in address popup
    And Verify "Accommodation","Home","Other","Registered","Trading" and "Unknown" values present in address type
    When Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>" and "<AddressType>"
    And Edit address details "<CurrentAddress_1>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>","<AddressType_1>" and "<AddressLine1>"
    Then Verify address details "<CurrentAddress_1>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>","<AddressType_1>" and address type dropdown
    And Verify "<AddressType_1>" is not present in tree view
    When Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>" and "<AddressType>"
    And Edit address details "<CurrentAddress_1>","<AddressLine1_2>","<AddressLine2_1>","<Zip_1>","<AddressType_2>" and "<AddressLine1>"
    Then Verify address details "<CurrentAddress_1>","<AddressLine1_2>","<AddressLine2_1>","<Zip_1>","<AddressType_2>" and address type dropdown
    And Verify "<AddressType_2>" is not present in tree view
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>" and "<AddressType_1>" for other customer
    And Edit address details "<CurrentAddress_2>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>","<AddressType>" and "<AddressLine1>"
    Then Verify address details "<CurrentAddress_2>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>","<AddressType>" and address type dropdown
    And Verify "<AddressType_1>" is not present in tree view
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate subject details for other customer "<CustomerType>"
    Then Verify "Accommodation","Home","Other","Registered","Trading","Unknown" values present and update "<AddressType_3>"
    And Verify "Accommodation","Home","Other","Registered","Trading","Unknown" values present and update "<AddressType1_3>" for other customer
    And Verify updated address type in disclosure is not reflected in customer screen "<AddressType>","<Party>"
    And Verify updated address type in customer screen is not reflected in disclosure
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    

    Examples: 
    | Zip_1  | Zip    | AddressLine2_1 | AddressLine2 | RequestDefence | Party    | LEAInterestLocation | KnownLEAInterest | CustomerName    | CustomerType | Consent | CurrentAddress | CurrentAddress_2 | AddressLine1 | AddressLine1_2 | AddressType_3 | AddressType | CurrentAddress_1 | AddressLine1_1 | AddressType_1 | AddressType_2 | CaseType   | CASE_DESCRIPTION            | CustomerID     | Bank_Sort_Code | SuccessMessage                         |
    | 654321 | 123456 | xyz            | abcd         |                | Customer |                     | No               | UT_CUS_005_NAME | Personal     |         | Yes            | Unknown          |          123 |            111 | Unknown       | Home        | No               |            321 | Registered    | Registered    | Manual SAR | Automation Case Discription | UT_CUS_006_REF |         111111 | CFG-20009 - Workflow action completed. |
    | 654321 | 123456 | xyz            | abcd         |                | Customer |                     | No               | UT_CUS_194_NAME | Non-Personal |         | Yes            | Unknown          |          123 |            111 | Unknown       | Home        | No               |            321 | Registered    | Registered    | Manual SAR | Automation Case Discription | UT_CUS_192_REF |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-17210 @TMENDURE-19496
  Scenario Outline: TC016 - Additions/Removals to Customer Address Type for personal/Non-Personal customers
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify user is unable to enter more than 100 characters in address line and state fields "<CurrentAddress>","<AddressType>"
    And Verify user is unable to enter more than 20 characters in zip / postal code field "<CurrentAddress>","<AddressType>"
    And Verify valid from and valid to date error message "<CurrentAddress>","<AddressType>"
    And Validate copy button functionality in edit address popup screen "<CurrentAddress>","<AddressType>"

    Examples: 
      | CustomerName    | CustomerType | CurrentAddress | AddressType |
      | UT_CUS_005_NAME | Personal     | Yes            | Home        |

  #----------------------->Author Prasanth  BAE
  @LBGAML-17211 @TMENDURE-19497 @Drop1
  Scenario Outline: TC017 - Additions/Removals to Associated Parties Address Type for personal/Corporate & Disclosure(Non-Consent Case)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in address popup
    And Verify "Accommodation","Home","Other","Registered","Trading" and "Unknown" values present in address type
    When Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>" and "<AddressType>"
    And Edit address details "<CurrentAddress_1>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>","<AddressType_1>" and "<AddressLine1>"
    Then Verify address details "<CurrentAddress_1>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>","<AddressType_1>" and address type dropdown
    And Verify "<AddressType_1>" is not present in tree view
    When Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>" and "<AddressType>"
    And Edit address details "<CurrentAddress_1>","<AddressLine1_2>","<AddressLine2_1>","<Zip_1>","<AddressType_2>" and "<AddressLine1>"
    Then Verify address details "<CurrentAddress_1>","<AddressLine1_2>","<AddressLine2_1>","<Zip_1>","<AddressType_2>" and address type dropdown
    And Verify "<AddressType_2>" is not present in tree view
    When Link associated party to new case "<CaseType>","<Consent>"
    And Link associated party to case "<CustomerName2>","<CustomerType>"
    And Delete existing associated party data after link
    And Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>" and "<AddressType_1>" for other party
    And Edit address details "<CurrentAddress_2>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>","<AddressType>" and "<AddressLine1>"
    Then Verify address details "<CurrentAddress_2>","<AddressLine1_1>","<AddressLine2_1>","<Zip_1>","<AddressType>" and address type dropdown
    And Verify "<AddressType_1>" is not present in tree view
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate subject details for other customer "<CustomerType>"
    Then Verify "Accommodation","Home","Other","Registered","Trading","Unknown" values present and update "<AddressType>"
    And Verify "Accommodation","Home","Other","Registered","Trading","Unknown" values present and update "<AddressType1>" for other customer
    And Verify updated address type in disclosure is not reflected in customer screen "<AddressType_3>","<Party>"
    And Verify updated address type in customer screen is not reflected in disclosure
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | Zip_1  | Zip    | AddressLine2_1 | AddressLine2 | RequestDefence | Party | LEAInterestLocation | KnownLEAInterest | CustomerName     | CustomerType | Consent | CurrentAddress | CurrentAddress_2 | AddressLine1 | AddressLine1_2 | AddressType_3 | AddressType | CurrentAddress_1 | AddressLine1_1 | AddressType_1 | AddressType_2 | CaseType   | CustomerName2    | Bank_Sort_Code | SuccessMessage                         |
      | 654321 | 123456 | xyz            | abcd         |                |       |                     | No               | AutomationTest1  | Personal     |         | Yes            | Unknown          |          123 |            111 | Unknown       | Home        | No               |            321 | Registered    | Registered    | Manual SAR | AutomationTest2  |         111111 | CFG-20009 - Workflow action completed. |
      | 654321 | 123456 | xyz            | abcd         |                |       |                     | No               | automationtest21 | Corporate    |         | Yes            | Unknown          |          123 |            111 | Unknown       | Home        | No               |            321 | Registered    | Registered    | Manual SAR | automationtest22 |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-19252 @Regression @Drop1
  Scenario Outline: TC018 - Limit information brought to disclosure related to Utility Account, Vehicles, Passes and NHS information for Cusutomers personal\Non-personal
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify "Car Registration","National Health Service Number" and "Pass ID Number" values present in information type dropdown in other item (standard) popup
    When Add information type "<InformationType>" and value "<Value>"
    And Add information type "<InformationType1>" and value "<Value>"
    And Add information type "<InformationType2>" and value "<Value>"
    Then Verify "Utility Bill/Bank Statement" is present in ID type dropdown under other identification "<CustomerType>"
    When Add ID type "<IdType>", ID number "<IdNumber>" and ID details "<IdDetail>" in other identification for customer type "<CustomerType>"
    And Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    Then Verify information type values "Car Registration","National Health Service Number" and "Pass ID Number" are present in information type dropdown for other customer
    When Add information type "<InformationType>" and value "<Value>"
    And Add information type "<InformationType1>" and value "<Value>"
    And Add information type "<InformationType2>" and value "<Value>"
    Then Verify "Utility Bill/Bank Statement" is present in ID type dropdown under other identification "<CustomerType>"
    When Add ID type "<IdType>", ID number "<IdNumber>" and ID details "<IdDetail>" in other identification for customer type "<CustomerType>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate subject details for other customer "<CustomerType>"
    Then Verify car registration, NHS number, Pass ID, utility bill / bank statement links are not present
    And Verify car registration, NHS number, Pass ID, utility bill / bank statement links are not present for other customer
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | RequestDefence | KnownLEAInterest | LEAInterestLocation | Consent | CustomerName    | CustomerType | InformationType  | InformationType1               | InformationType2 | Value  | IdType                      | IdNumber | IdDetail | CaseType   | CASE_DESCRIPTION            | CustomerID     | Bank_Sort_Code | SuccessMessage                         |
      |                | No               |                     |         | UT_CUS_007_NAME | Personal     | Car Registration | National Health Service Number | Pass ID Number   | 123456 | Utility Bill/Bank Statement |      123 |      123 | Manual SAR | Automation Case Discription | UT_CUS_008_REF |         111111 | CFG-20009 - Workflow action completed. |
      |                | No               |                     |         | UT_CUS_192_NAME | Non-Personal | Car Registration | National Health Service Number | Pass ID Number   | 123456 | Utility Bill/Bank Statement |      123 |      123 | Manual SAR | Automation Case Discription | UT_CUS_193_REF |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-19252 @Drop1 @Regression
  Scenario Outline: TC019-Limit information brought to disclosure related to Utility Account, Vehicles, Passes and NHS information for Cusutomers personal\Non-personal
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify "Car Registration","National Health Service Number" and "Pass ID Number" values present in information type dropdown in other item (standard) popup
    When Add information type "<InformationType>" and value "<Value>"
    And Add information type "<InformationType1>" and value "<Value>"
    And Add information type "<InformationType2>" and value "<Value>"
    Then Verify "Utility Bill/Bank Statement" is present in ID type dropdown under other identification "<CustomerType>"
    When Add ID type "<IdType>", ID number "<IdNumber>" and ID details "<IdDetail>" in other identification for customer type "<CustomerType>"
    When Link associated party to new case "<CaseType>","<Consent>"
    And Link associated party to case "<CustomerName2>","<CustomerType>"
    And Delete existing associated party data after link
    Then Verify information type values "Car Registration","National Health Service Number" and "Pass ID Number" are present in information type dropdown for other party
    When Add information type "<InformationType>" and value "<Value>"
    And Add information type "<InformationType1>" and value "<Value>"
    And Add information type "<InformationType2>" and value "<Value>"
    Then Verify "Utility Bill/Bank Statement" is present in ID type dropdown under other identification "<CustomerType>"
    When Add ID type "<IdType>", ID number "<IdNumber>" and ID details "<IdDetail>" in other identification for customer type "<CustomerType>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate subject details for other customer "<CustomerType>"
    Then Verify car registration, NHS number, Pass ID, utility bill / bank statement links are not present
    And Verify car registration, NHS number, Pass ID, utility bill / bank statement links are not present for other customer
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | RequestDefence | KnownLEAInterest | LEAInterestLocation | Consent | CustomerName     | CustomerType | InformationType  | InformationType1               | InformationType2 | Value  | IdType                      | IdNumber | IdDetail | CaseType   | CustomerName2    | Bank_Sort_Code | SuccessMessage                         |
      |                | No               |                     |         | AutomationTest1  | Personal     | Car Registration | National Health Service Number | Pass ID Number   | 123456 | Utility Bill/Bank Statement |      123 |      123 | Manual SAR | AutomationTest2  |         111111 | CFG-20009 - Workflow action completed. |
      |                | No               |                     |         | automationtest21 | Corporate    | Car Registration | National Health Service Number | Pass ID Number   | 123456 | Utility Bill/Bank Statement |      123 |      123 | Manual SAR | automationtest22 |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25371 @LBGAML-19243 @Regression @Drop1Set2 
  Scenario Outline: TC020-Ability to add information relating to 'funds to fraud ledger, 'UK Nexus Activity', and 'Funds to Overseas'
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    Then Verify defence request details hyperlink is not present
    And Verify "","DAML","DATF","Threshold Variation" values are present in request defence dropdown
    And Select "DAML" in request defence dropdown and verify defence request details hyperlink is present or not
    And Verify mandatory fields in defence request details
    When Validate defence request details "DAML"
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    Then Select "DATF" in request defence dropdown and verify defence request details hyperlink is present or not
    And Verify mandatory fields in defence request details
    When Validate defence request details "DATF"
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    Then Select "Threshold Variation" in request defence dropdown and verify defence request details hyperlink is present or not
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Examples: 
      | CustomerName    | CustomerType | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         | RequestDefence |
      | UT_CUS_009_NAME | Personal     | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. |                |
      | UT_CUS_189_NAME | Non-Personal | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. |                |

  #----------------------->Author Prasanth  BAE
 @LBGAML-25371 @LBGAML-19243 @Regression @Drop1Set2
  Scenario Outline: TC021-Ability to add information relating to 'funds to fraud ledger, 'UK Nexus Activity', and 'Funds to Overseas'
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    Then Verify defence request details hyperlink is not present
    And Verify "","DAML","DATF","Threshold Variation" values are present in request defence dropdown
    And Select "DAML" in request defence dropdown and verify defence request details hyperlink is present or not
    And Verify mandatory fields in defence request details
    When Validate defence request details "DAML"
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    Then Select "DATF" in request defence dropdown and verify defence request details hyperlink is present or not
    And Verify mandatory fields in defence request details
    When Validate defence request details "DATF"
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    Then Select "Threshold Variation" in request defence dropdown and verify defence request details hyperlink is present or not
    When Validate reporting details "<RequestDefence1>"
    And Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
   
    Examples: 
      | RequestDefence1     | Consent | CustomerName     | CustomerType | CaseType   | Bank_Sort_Code | SuccessMessage                         | RequestDefence |
      | Threshold Variation |         | AutomationTest1  | Personal     | Manual SAR |         111111 | CFG-20009 - Workflow action completed. |                |
      | Threshold Variation |         | automationtest21 | Corporate    | Manual SAR |         111111 | CFG-20009 - Workflow action completed. |                |

  #----------------------->Author Prasanth  BAE
 @LBGAML-25373 @LBGAML-18250 @TMENDURE-20994 @Regression @Drop1Set2 
  Scenario Outline: TC022-LEA Interest Related fields for Main Party in disclosures for Personal/Non-Personal customers
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    Then Verify known LEA interest and LEA interest location is present in main subject
    And Verify known LEA interest is set to no and LEA interest location is null
    And Verify "","GBNI","Overseas" values are present in LEA interest location dropdown
    And Verify error message when LEA interest location dropdown is set to null "<CustomerType>"
    When Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Verify known LEA interest and LEA interest location is not present in other subject
    And Validate subject details for other customer "<CustomerType>"
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerName    | CustomerType | CustomerID     | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         | KnownLEAInterest | LEAInterestLocation | RequestDefence |
      | UT_CUS_010_NAME | Personal     | UT_CUS_011_REF | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | Yes              | Overseas            |                |
      | UT_CUS_194_NAME | Non-Personal | UT_CUS_195_REF | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | Yes              | Overseas            |                |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-18250 @TMENDURE-20994 @Regression @Drop1Set2  
  Scenario Outline: TC023-LEA Interest Related fields for Main Party in disclosures for Personal/Corporate Associated Parties
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Link associated party to case "<AName>","<CustomerType>"
    And Delete existing associated party data after link
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    Then Verify known LEA interest and LEA interest location is present in main subject
    And Verify known LEA interest is set to no and LEA interest location is null
    And Verify "","GBNI","Overseas" values are present in LEA interest location dropdown
    And Verify error message when LEA interest location dropdown is set to null "<CustomerType>"
    When Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Verify known LEA interest and LEA interest location is not present in other subject
    And Validate subject details for other customer "<CustomerType>"
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerName     | CustomerType | AName             | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         | KnownLEAInterest | LEAInterestLocation | RequestDefence |
      #| AutomationTest2  | Personal     | AutomationTest3   | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | Yes              | Overseas            |                |
      | automationtest22 | Corporate    | automationtest211 | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | Yes              | Overseas            |                |

  #----------------------->Author Prasanth  BAE
 @LBGAML-25371-1 @LBGAML-19241 @Regression @Drop1
  Scenario Outline: TC024-Ability to add supporting information related to future specified activity_Scenario Personal/Non-Personal customers
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    Then Select "<DestinationType>" and verify corresponding fields are enabled
    And Verify mandatory fields "<DestinationType>"
    And Validate maximum length for field "<DestinationType>"
    Then Select "<DestinationType1>" and verify corresponding fields are enabled
    And Verify mandatory fields "<DestinationType1>"
    And Validate maximum length for field "<DestinationType1>"
    And Verify error message for account number, sort code, IBAN, BIC fields
    Then Select "<DestinationType2>" and verify corresponding fields are enabled
    And Verify mandatory fields "<DestinationType2>"
    And Validate maximum length for field "<DestinationType2>"
    When Validate reporting details "<RequestDefence1>"
    Then Select "<DestinationType>" and verify corresponding fields are enabled
    And Verify mandatory fields "<DestinationType>"
    And Validate maximum length for field "<DestinationType>"
    Then Select "<DestinationType1>" and verify corresponding fields are enabled
    And Verify mandatory fields "<DestinationType1>"
    And Validate maximum length for field "<DestinationType1>"
    And Verify error message for account number, sort code, IBAN, BIC fields
    Then Select "<DestinationType2>" and verify corresponding fields are enabled
    And Verify mandatory fields "<DestinationType2>"
    And Validate maximum length for field "<DestinationType2>"
    And Validate reporting details "<RequestDefence2>"
    When Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Examples: 
      | RequestDefence2     | DestinationType2 | DestinationType1 | CustomerName    | CustomerType | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         | KnownLEAInterest | LEAInterestLocation | RequestDefence | RequestDefence1 | DestinationType |
      | Threshold Variation | Description      | Account          | UT_CUS_012_NAME | Personal     | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | No               |                     | DAML           | DATF            | Address         |
      | Threshold Variation | Description      | Account          | UT_CUS_195_NAME | Non-Personal | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | No               |                     | DAML           | DATF            | Address         |

  #----------------------->Author Prasanth  BAE
 @LBGAML-25371 @LBGAML-19241 @Regression @Drop1
  Scenario Outline: TC025-Ability to add supporting information related to future specified activity_Scenario Personal/Corporate Parties
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate reporting details "<RequestDefence>"
    Then Select "<DestinationType>" and verify corresponding fields are enabled
    And Verify mandatory fields "<DestinationType>"
    And Validate maximum length for field "<DestinationType>"
    Then Select "<DestinationType1>" and verify corresponding fields are enabled
    And Verify mandatory fields "<DestinationType1>"
    And Validate maximum length for field "<DestinationType1>"
    And Verify error message for account number, sort code, IBAN, BIC fields
    Then Select "<DestinationType2>" and verify corresponding fields are enabled
    And Verify mandatory fields "<DestinationType2>"
    And Validate maximum length for field "<DestinationType2>"
    When Validate reporting details "<RequestDefence1>"
    Then Select "<DestinationType>" and verify corresponding fields are enabled
    And Verify mandatory fields "<DestinationType>"
    And Validate maximum length for field "<DestinationType>"
    Then Select "<DestinationType1>" and verify corresponding fields are enabled
    And Verify mandatory fields "<DestinationType1>"
    And Validate maximum length for field "<DestinationType1>"
    And Verify error message for account number, sort code, IBAN, BIC fields
    Then Select "<DestinationType2>" and verify corresponding fields are enabled
    And Verify mandatory fields "<DestinationType2>"
    And Validate maximum length for field "<DestinationType2>"
    And Validate reporting details "<RequestDefence2>"
    When Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | RequestDefence2     | DestinationType2 | DestinationType1 | CustomerName     | CustomerType | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         | KnownLEAInterest | LEAInterestLocation | RequestDefence | RequestDefence1 | DestinationType |
      | Threshold Variation | Description      | Account          | AutomationTest1  | Personal     | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | No               |                     | DAML           | DATF            | Address         |
      | Threshold Variation | Description      | Account          | automationtest21 | Corporate    | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. | No               |                     | DAML           | DATF            | Address         |

  #---------------------->  Author Muthu BAE
  @LBGAML-19220 @TC-524889 @LBGAML-25377 @Regression @Drop1 @manual
  Scenario Outline: TC026 - Ability to initiate submission process in manual workflow (Customer)
    Given User logs into NetReveal "<UserName>"
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    When Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    When Validate reporting details "<RequestDefence>"
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Verify "Submit Disclosure" is present and after submit "Pending Submission" action is present
    And Verify case audit log details "<UserName>"
    And Logout
    Given User logs into NetReveal LbgDevUser
    And Navigate to group work -> all disclosures
    When Search disclosure
    Then Verify case audit log details "<UserName>"
   And Logout
    Examples: 
      | Password  | UserName         | CASE_DESCRIPTION            | CaseType         | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      | Password1 | teamleaderuk     | Automation Case Discription | AML - Manual SAR | UT_CUS_200%  | Non-Personal |         111111 | CFG-20009 - Workflow action completed. |
      | Password1 | techopsuk        | Automation Case Discription | AML - Manual SAR | UT_CUS_031%  | Personal     |         111111 | CFG-20009 - Workflow action completed. |
      | Password1 | l2investigatoruk | Automation Case Discription | AML - Manual SAR | UT_CUS_201%  | Non-Personal |         111111 | CFG-20009 - Workflow action completed. |

  #---------------------->  Author Muthu BAE
  @LBGAML-19220 @TC-524889 @LBGAML-25377 @Regression @Drop1
  Scenario Outline: TC027 - Ability to initiate submission process in manual workflow (Associated Party)
    Given User logs into NetReveal "<UserName>"
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    When Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate reporting details "<RequestDefence>"
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Verify "Submit Disclosure" is present and after submit "Pending Submission" action is present
    And Verify case audit log details "<UserName>"
    And Logout
    Given User logs into NetReveal LbgDevUser
    And Navigate to group work -> all disclosures
    When Search disclosure
    Then Verify case audit log details "<UserName>"

    Examples: 
      | Password  | UserName         | CaseType         | CustomerName     | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      | Password1 | teamleaderuk     | AML - Manual SAR | AutomationTest1  | Personal     |         111111 | CFG-20009 - Workflow action completed. |
      | Password1 | techopsuk        | AML - Manual SAR | AutomationTest1  | Personal     |         111111 | CFG-20009 - Workflow action completed. |
      | Password1 | l2investigatoruk | AML - Manual SAR | automationtest21 | Corporate    |         111111 | CFG-20009 - Workflow action completed. |

  #---------------------->  Author Muthu BAE
 @LBGAML-25371 @LBGAML-19240 @TC-526373 @Regression @Drop1  
  Scenario Outline: TC028 - Ability to pick between defence requested and threshold variation for Personal/Non Personal Customers
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    Then Verify "consent Required" field is not present
    And Verify "Request Defence or Threshold Variation" field is present
    And Verify "","DAML","DATF","Threshold Variation" values are present in request defence dropdown
    And Select "DAML" in request defence dropdown and verify defence request details hyperlink is present or not
    And Without any value select and verify error message displayed
    And Verify "Acquiring","Arranging" and "Conceal" present
    And Validate defence request details "DAML"
    And Select "DATF" in request defence dropdown and verify defence request details hyperlink is present or not
    And Without any value select and verify error message displayed
    And Verify "Arranging","Concerned","Funding","Insuring" and "Possession" present
    And Validate defence request details "DATF"
    And Select "Threshold Variation" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate reporting details "<RequestDefence>"
    And Select "" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate reporting details "<RequestDefence1>"
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | RequestDefence1 | RequestDefence      | CASE_DESCRIPTION            | CaseType         | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      |                 | Threshold Variation | Automation Case Discription | AML - Manual SAR | UT_CUS_031%  | Personal     |         111111 | CFG-20009 - Workflow action completed. |
      #|                 | Threshold Variation | Automation Case Discription | AML - Manual SAR | UT_CUS_200%  | Non-Personal |         111111 | CFG-20009 - Workflow action completed. |

  #---------------------->  Author Muthu BAE
 @LBGAML-25371 @LBGAML-19240 @TC-526373 @Regression @Drop1 
  Scenario Outline: TC029 - Ability to pick between defence requested and threshold variation for Personal/Corporate Associated Parties
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify "consent Required" field is not present
    And Verify "Request Defence or Threshold Variation" field is present
    And Verify "","DAML","DATF","Threshold Variation" values are present in request defence dropdown
    And Select "DAML" in request defence dropdown and verify defence request details hyperlink is present or not
    And Without any value select and verify error message displayed
    And Verify "Acquiring","Arranging" and "Conceal" present
    And Validate defence request details "DAML"
    And Select "DATF" in request defence dropdown and verify defence request details hyperlink is present or not
    And Without any value select and verify error message displayed
    And Verify "Arranging","Concerned","Funding","Insuring" and "Possession" present
    And Validate defence request details "DATF"
    And Select "Threshold Variation" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate reporting details "<RequestDefence>"
    And Select "" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate reporting details "<RequestDefence1>"
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | RequestDefence1 | RequestDefence      | CaseType         | CustomerName     | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      |                 | Threshold Variation | AML - Manual SAR | AutomationTest1  | Personal     |         111111 | CFG-20009 - Workflow action completed. |
      |                 | Threshold Variation | AML - Manual SAR | automationtest21 | Corporate    |         111111 | CFG-20009 - Workflow action completed. |

  #---------------------->  Author Muthu BAE
  @LBGAML-25371 @LBGAML-19239 @TC-524874 @Regression @Drop1
  Scenario Outline: TC030 - Ability to pick between defence requested and threshold variation Personal/Non Personal Customers
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    Then Verify "consent Required" field is not present
    And Verify "Request Defence or Threshold Variation" field is present
    And Verify "","DAML","DATF","Threshold Variation" values are present in request defence dropdown
    And Select "DAML" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate defence request details "DAML"
    And Select "DATF" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate defence request details "DATF"
    And Select "Threshold Variation" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate reporting details "<RequestDefence>"
    And Select "" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate reporting details "<RequestDefence1>"
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Download attached file and verify

    Examples: 
      | RequestDefence1 | RequestDefence      | CASE_DESCRIPTION            | CaseType         | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      |                 | Threshold Variation | Automation Case Discription | AML - Manual SAR | UT_CUS_200%  | Non-Personal |         111111 | CFG-20009 - Workflow action completed. |
      |                 | Threshold Variation | Automation Case Discription | AML - Manual SAR | UT_CUS_018%  | Personal     |         111111 | CFG-20009 - Workflow action completed. |

  #---------------------->  Author Muthu BAE
  @LBGAML-25371 @LBGAML-19239 @TC-524874 @Regression @Drop1
  Scenario Outline: TC031 - Ability to pick between defence requested and threshold variation Personal/Corporate Associated Parties
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify "consent Required" field is not present
    And Verify "Request Defence or Threshold Variation" field is present
    And Verify "","DAML","DATF","Threshold Variation" values are present in request defence dropdown
    And Select "DAML" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate defence request details "DAML"
    And Select "DATF" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate defence request details "DATF"
    And Select "Threshold Variation" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate reporting details "<RequestDefence>"
    And Select "" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate reporting details "<RequestDefence1>"
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Download attached file and verify

    Examples: 
      | RequestDefence1 | RequestDefence      | CASE_DESCRIPTION            | CaseType         | CustomerName     | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      |                 | Threshold Variation | Automation Case Discription | AML - Manual SAR | AutomationTest2  | Personal     |         111111 | CFG-20009 - Workflow action completed. |
      |                 | Threshold Variation | Automation Case Discription | AML - Manual SAR | automationtest21 | Corporate    |         111111 | CFG-20009 - Workflow action completed. |

  #---------------------->  Author Muthu BAE
  @LBGAML-25373 @LBGAML-18252 @TMENDURE-20996 @Drop1
  Scenario Outline: TC032 - NCA - IsAlias Field for otherParty_1_Personal/Non Personal Customers
    Given User logs into NetReveal PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link customer to case "<CustomerName>","<CustomerType>"
    And Link customer to case "<CustomerName1>","<CustomerType1>"
    And Link customer to case "<CustomerName2>","<CustomerType>"
    And Delete existing data after link
    And Create disclosure
    Then Verify "Related to Main As" field is not present in disclosure
    And Verify "Alias of the Main Subject" field is present in disclosure
    And Verify "Alias of the Main Subject" field is present and selected as "<yes>" in disclosure
    And Verify "Alias of the Main Subject" field is present and selected as "<No>" in disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate subject details for other customer "<CustomerType1>"
    And Validate subject details for other customer "<CustomerType>"
    And Validate address details
    And Validate other information
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Download attached file and verify
    And Verify updated values in disclosure are not reflected in customer summary

    Examples: 
      | CustomerName     | CustomerType | CustomerName2 | CustomerName1 | CustomerType1 | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | CUST-CT-10101001 | Non-Personal | UT_CUS_189%   | UT_CUS_001%   | Personal      | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  #---------------------->  Author Muthu BAE
  @LBGAML-25373 @LBGAML-18252 @TMENDURE-20996  @Drop1
  Scenario Outline: TC033 - NCA - IsAlias Field for otherParty_2_Associated Party - Main Subject
    and Associated Party Personal/NonPersonal - Other Subject

    Given User logs into NetReveal PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link associated party to case "<AssociatedPartyName>","<AssociatedPartyType>"
    And Link associated party to case "<AssociatedPartyName1>","<AssociatedPartyType1>"
    And Link associated party to case "<AssociatedPartyName2>","<AssociatedPartyType>"
    And Delete existing data after link
    And Create disclosure
    Then Verify "Related to Main As" field is not present in disclosure
    And Verify "Alias of the Main Subject" field is present in disclosure
    And Verify "Alias of the Main Subject" field is present and selected as "<yes>" in disclosure
    And Verify "Alias of the Main Subject" field is present and selected as "<No>" in disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<AssociatedPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate other information
    When Validate reporting details "<>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Download attached file and verify
    And Verify updated values in disclosure are not reflected in associated party summary "<AssociatedPartyName1>","<AssociatedPartyName2>"

    Examples: 
      | CASE_NAME | AssociatedPartyName | AssociatedPartyName1 | AssociatedPartyName2 | AssociatedPartyType | AssociatedPartyType1 | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Test      | AutomationTest3     | ABC                  | Bob Brown            | Personal            | Corporate            | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  #---------------------->  Author Muthu BAE
  @LBGAML-25373 @LBGAML-18252 @TMENDURE-20996  @Drop1
  Scenario Outline: TC034 - NCA - IsAlias Field for otherParty_3_CounterParty - Main Subject And CounterParty Personal/NonPersonal - Other Subject    Given User logs into NetReveal PP L2UKUser
    Given User logs into NetReveal PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link counterparty to case "<CounterPartyName>"
    And Link counterparty to case "<CounterPartyName1>"
    And Link counterparty to case "<CounterPartyName2>"
    And Delete existing data after link
    And Create disclosure
    Then Verify "Related to Main As" field is not present in disclosure
    And Verify "Alias of the Main Subject" field is present in disclosure for counterparties
    And Verify "Alias of the Main Subject" field is present and selected as "<No>" in disclosure
    And Verify "Alias of the Main Subject" field is present and selected as "<No>" in disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CounterPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate other information
    When Validate reporting details "<>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Download attached file and verify
    And Verify updated values in disclosure are not reflected in counterparty summary

    Examples: 
      | CounterPartyName | CounterPartyType | CounterPartyName2  | CounterPartyName1 | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Akamaihd         | Non-Personal     | Bradley Williamson | Crutop            | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  #---------------------->  Author Muthu BAE
  @LBGAML-25373 @LBGAML-18252 @TMENDURE-20996  @Drop1
  Scenario Outline: TC035 - NCA - IsAlias Field for otherParty_4_Associated Party - Main Subject And Customer - Other Subject
    Given User logs into NetReveal PP L2UKUser
    When Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link associated party to case "<AssociatedPartyName>","<AssociatedPartyType>"
    And Link customer to case "<CustomerName>","<CustomerType>"
    And Link customer to case "<CustomerName1>","<CustomerType1>"
    And Delete existing data after link
    And Create disclosure
    Then Verify "Related to Main As" field is not present in disclosure
    And Verify "Alias of the Main Subject" field is present in disclosure for counterparties
    And Verify "Alias of the Main Subject" field is present and selected as "<No>" in disclosure
    And Verify "Alias of the Main Subject" field is present and selected as "<No>" in disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<AssociatedPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate other information
    When Validate reporting details "<>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Download attached file and verify
    And Verify updated values in disclosure are not reflected in counterparty summary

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
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    When Validate reporting source "<Bank_Sort_Code>"
    Then Verify previous disclosure ID is not present
    And Verify related reports subsection is collapsed by default
    And Verify all related report fields are present
    And Select "012123" in related report and verify error message
    And Select "12345" in related report and verify error message
    And Select "1234567890123" in related report and verify error message
    And Select "123123" in related report and verify "<SuccessMessage>"
    And Select "12345678901" in related report and verify "<SuccessMessage>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CASE_DESCRIPTION            | SuccessMessage                         | CaseType         | CustomerName | CustomerType | Bank_Sort_Code |
      | Automation Case Discription | CFG-20009 - Workflow action completed. | AML - Manual SAR | UT_CUS_200%  | Non-Personal |         111111 |
      | Automation Case Discription | CFG-20009 - Workflow action completed. | AML - Manual SAR | UT_CUS_032%  | Personal     |         111111 |

   @LBGAML-25608 @LBGAML-25371 @LBGAML-18257 @TMENDURE-21001 @Regression @Drop1
  Scenario Outline: TC037 - NCA - SAR ID New Mandatory Field for Personal/Corporate AssociatedParties
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<AssociatedPartyName>","<AssociatedPartyType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    When Validate reporting source "<Bank_Sort_Code>"
    Then Verify previous disclosure ID is not present
    And Verify all related report fields are present
    And Select "012123" in related report and verify error message
    And Select "12345" in related report and verify error message
    And Select "1234567890123" in related report and verify error message
    And Select "123123" in related report and verify "<SuccessMessage>"
    And Select "12345678901" in related report and verify "<SuccessMessage>"
    And Validate subject details "<AssociatedPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Download attached file and verify

    Examples: 
      | CaseType         | AssociatedPartyName | AssociatedPartyType | Bank_Sort_Code | SuccessMessage                         |
      | AML - Manual SAR | automationtest21    | Corporate           |         111111 | CFG-20009 - Workflow action completed. |
      | AML - Manual SAR | AutomationTest1     | Personal            |         111111 | CFG-20009 - Workflow action completed. |

  # Author by Chandra
  @LBGAML-18248 @TMENDURE-20992 @Regression @Drop1
  Scenario Outline: TC038 - PEP Related Fields for Personal Associated Parties-Disclosure_Screen_Changes
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<AssociatedPartyName>","<AssociatedPartyType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Link associated party to case "<AssociatedPartyName1>","<AssociatedPartyType>"
    And Delete existing associated party data after link
    When Update PEP and PEP type values of associated party
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    Then Verify Is PEP and PEP UK or Overseas fields are displayed for "MainSubject"
    And Verify "","Overseas" and "UK" values are present in dropdown
    And Verify the default values for Is PEP and PEP UK or Overseas dropdowns
    And Verify "<Error>" when Is PEP is selected as "Yes" and PEP UK or Overseas dropdown as "" for "MainSubject"
    And Verify "<error>" when Is PEP is selected as "No" and PEP UK or Overseas dropdown as "<PEPType>" for "MainSubject"
    And Verify "<error>" when Is PEP is selected as "No" and PEP UK or Overseas dropdown as "<PEPType1>" for "MainSubject"
    And Verify "<SuccessMessage>" when Is PEP is selected as "Yes" and PEP UK or Overseas dropdown as "<PEPType1>" for "MainSubject"
    And Verify "<SuccessMessage>" when Is PEP is selected as "Yes" and PEP UK or Overseas dropdown as "<PEPType>" for "MainSubject"
    And Verify Is PEP and PEP UK or Overseas fields are displayed for "OtherSubject"
    And Verify "","Overseas" and "UK" values are present in dropdown
    And Verify the default values for Is PEP and PEP UK or Overseas dropdowns for other subject
    And Verify "<Error>" when Is PEP is selected as "Yes" and PEP UK or Overseas dropdown as "" for "OtherSubject"
    And Verify "<error>" when Is PEP is selected as "No" and PEP UK or Overseas dropdown as "<PEPType>" for "OtherSubject"
    And Verify "<error>" when Is PEP is selected as "No" and PEP UK or Overseas dropdown as "<PEPType1>" for "OtherSubject"
    And Verify "<SuccessMessage>" when Is PEP is selected as "Yes" and PEP UK or Overseas dropdown as "<PEPType1>" for "OtherSubject"
    And Verify "<SuccessMessage>" when Is PEP is selected as "Yes" and PEP UK or Overseas dropdown as "<PEPType>" for "OtherSubject"
    And Validate reporting details "<>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
And Logout
    Examples: 
      |error|Error| AssociatedPartyType | AssociatedPartyName | AssociatedPartyName1 | SuccessMessage                         | Bank_Sort_Code |PEPType|PEPType1|
      |If a subject's 'Is PEP' value is marked as 'No' then a 'PEP UK or Overseas' value must not be specified|If a subject's 'Is PEP' value is marked as 'Yes' then a 'PEP UK Or Overseas' value must also be specified| Personal            | AutomationTest1     | AutomationTest3      | CFG-20009 - Workflow action completed. |         111111 |Overseas|UK|

  # Author by Chandra
  @LBGAML-18248 @TMENDURE-20992
  Scenario Outline: TC039 - PEP Related Fields for Personal Associated Parties_CDD/KYC Screen Changes
    Given User logs into NetReveal PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<AssociatedPartyName>","<AssociatedPartyType>"
    Then Verify "PEP" and "PEP Type" fields are present
    And Verify "","Overseas" and "Domestic" values are present in dropdown
    And Verify Is PEP is selected as "No" and verify PEP Type field is null
    And Select "Yes" as PEP and "" as PEP type and verify error message
    And Select "Yes" as PEP and "<PEPType>" as PEP Type
    And Verify PEP Type selected value is same as in edit popup

    Examples: 
      | AssociatedPartyType | AssociatedPartyName | Bank_Sort_Code | PEPType  |
      | Personal            | AutomationTest3     |         111111 | Domestic |

  #------------------------ Author Chandra BAE
  @LBGAML-25373 @LBGAML-17306 @TMENDURE-19760 @Regression @Drop1
  Scenario Outline: TC040-PEP Related Fields for Personal Customers_Disclosure Screen Changes.
    Given User logs into NetReveal PP L2UKUser
    When Create case from home page
    And Link customer to case "<CustomerID>","<CustomerType>"
    And Link customer to case "<CustomerID1>","<CustomerType>"
    And Note PEP and PEP type values
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    Then Verify Is PEP and PEP UK or Overseas fields are displayed for "MainSubject"
    And Verify "","Overseas" and "UK" values are present in dropdown
    And Verify the default values for Is PEP and PEP UK or Overseas dropdowns
    And Verify error message when Is PEP is selected as "Yes" and PEP UK or Overseas dropdown as "" for "MainSubject"
    And Verify error message when Is PEP is selected as "No" and PEP UK or Overseas dropdown as "Overseas" for "MainSubject"
    And Verify error message when Is PEP is selected as "No" and PEP UK or Overseas dropdown as "UK" for "MainSubject"
    And Verify "<successMessage>" when Is PEP is selected as "Yes" and PEP UK or Overseas dropdown as "UK" for "MainSubject"
    And Verify "<successMessage>" when Is PEP is selected as "Yes" and PEP UK or Overseas dropdown as "Overseas" for "MainSubject"
    And Verify Is PEP and PEP UK or Overseas fields are displayed for "OtherSubject"
    And Verify "","Overseas" and "UK" values are present in dropdown
    And Verify the default values for Is PEP and PEP UK or Overseas dropdowns for other subject
    And Verify error message when Is PEP is selected as "Yes" and PEP UK or Overseas dropdown as "" for "OtherSubject"
    And Verify error message when Is PEP is selected as "No" and PEP UK or Overseas dropdown as "Overseas" for "OtherSubject"
    And Verify error message when Is PEP is selected as "No" and PEP UK or Overseas dropdown as "UK" for "OtherSubject"
    And Verify "<successMessage>" when Is PEP is selected as "Yes" and PEP UK or Overseas dropdown as "Uk" for "OtherSubject"
    And Verify "<successMessage>" when Is PEP is selected as "Yes" and PEP UK or Overseas dropdown as "Overseas" for "OtherSubject"
    And Validate reporting details "<>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<successMessage>"

    Examples: 
      | CustomerID | CustomerType | CustomerID1 | Bank_Sort_Code | successMessage                         |
      |    2000073 | Personal     |     2000074 |         111111 | CFG-20009 - Workflow action completed. |

  #-------------------------------------NCA DROP-2---------------------------------------------------------------------
  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-17202 @TMENDURE-19487 @Regression @Drop2
  Scenario Outline: TC001- Nationality Field Mandatory for Passport for Customer - Personal
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Add passport details "<Number>","<CountryOfIssue>"
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Add passport details "<Number1>","<CountryOfIssue1>" and verify for other customer
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    Then Verify passport information is displayed under other information on tree view for main customers
    And Verify label "Edit Other Information Item - Passport" is present
    And Verify country of issue / nationality field is present with populated value "<Customer>"
    And Verify passport number is 9 digit when country of issue / nationality field equals "United Kingdom"
    And Verify further information is max 200 characters long and information value is 30 characters long when country of issue / nationality field is other than "United Kingdom" for "<Customer>","<SuccessMessage>"
    When Update "<Number1>","<CountryOfIssue1>" in disclosure for "<Customer>"
    And Validate subject details for other customer "<CustomerType>"
    And Verify passport information is displayed under other information on tree view for other customer
    And Verify label "Edit Other Information Item - Passport" is present
    And Verify country of issue / nationality field is present with populated value "<Customer1>"
    And Verify passport number is 9 digit when country of issue / nationality field equals "United Kingdom"
    And Verify further information is max 200 characters long and information value is 30 characters long when country of issue / nationality field is other than "United Kingdom" for "<Customer>","<SuccessMessage>"
    When Update "<Number>","<CountryOfIssue>" in disclosure for "<Customer1>"
    Then Verify updated country of issue in disclosure is not reflected in customer screen "<Number2>","<CountryOfIssue2>","<Party>"
    And Verify updated country of issue in customer screen is not reflected in disclosure
    When Validate reporting details "<RequestDefence>"
    And Validate reason
        And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
And Logout
    Examples: 
      | Party    | Customer | Number   | CountryOfIssue | Number1 | CountryOfIssue1 | Number2 | CountryOfIssue2 | RequestDefence | Party    | LEAInterestLocation | KnownLEAInterest | CustomerName    | CustomerType | Consent | CaseType   | CASE_DESCRIPTION            | CustomerID     | Bank_Sort_Code | SuccessMessage                         |
      | Customer | Main     | 12345678 | AU             |  123456 | BD              |  100100 | AF              |                | Customer |                     | No               | UT_CUS_005_NAME | Personal     |         | Manual SAR | Automation Case Discription | UT_CUS_006_REF |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-17202 @TMENDURE-19487 @Regression @Drop2
  Scenario Outline: TC002-Nationality Field Mandatory for Passport for IFS Customer - Personal
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate other information other than passport details
    And Verify error message on mass validate subject
    Then Verify passport information is displayed under other information on tree view for main customers
    And Verify label "Edit Other Information Item - Passport" is present
    And Verify country of issue / nationality field is empty for IFS customer
    And Verify passport number is 9 digit when country of issue / nationality field equals "United Kingdom"
    When Update "<Number>","<CountryOfIssue>" in disclosure for "<Customer>"
    And Verify further information is max 200 characters long and information value is 30 characters long when country of issue / nationality field is other than "United Kingdom" for "<Customer>","<SuccessMessage>"
    When Update "<Number>","<CountryOfIssue>" in disclosure for "<Customer>"
    Then Verify updated country of issue in disclosure is not reflected in customer screen
    When Mass validate subject
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Examples: 
      | Party    | Customer | Number   | CountryOfIssue | RequestDefence | LEAInterestLocation | KnownLEAInterest | CustomerName | CustomerType | Consent | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         |
      | Customer | Main     | 12345678 | AU             |                |                     | No               | Eve Lynch    | Personal     |         | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-17203 @Regression @Drop2
  Scenario Outline: TC003- Nationality Field Mandatory for Passport for Associated Party - Personal
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Add passport details "<Number>","<CountryOfIssue>"
    When Link associated party to new case "<CaseType>","<Consent>"
    And Link associated party to case "<CustomerName2>","<CustomerType>"
    And Delete existing associated party data after link
    And Add passport details "<Number1>","<CountryOfIssue1>" and verify for other party
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    Then Verify passport information is displayed under other information on tree view for main customers
    And Verify label "Edit Other Information Item - Passport" is present
    And Verify country of issue / nationality field is present with populated value "<Customer>"
    And Verify passport number is 9 digit when country of issue / nationality field equals "United Kingdom"
    And Verify further information is max 200 characters long and information value is 30 characters long when country of issue / nationality field is other than "United Kingdom" for "<Customer>","<SuccessMessage>"
    When Update "<Number1>","<CountryOfIssue1>" in disclosure for "<Customer>"
    And Validate subject details for other customer "<CustomerType>"
    And Verify passport information is displayed under other information on tree view for other customer
    And Verify label "Edit Other Information Item - Passport" is present
    And Verify country of issue / nationality field is present with populated value "<Customer1>"
    And Verify passport number is 9 digit when country of issue / nationality field equals "United Kingdom"
    And Verify further information is max 200 characters long and information value is 30 characters long when country of issue / nationality field is other than "United Kingdom" for "<Customer>","<SuccessMessage>"
    When Update "<Number>","<CountryOfIssue>" in disclosure for "<Customer1>"
    Then Verify updated country of issue in disclosure is not reflected in customer screen "<Number2>","<CountryOfIssue2>","<Party>"
    And Verify updated country of issue in customer screen is not reflected in disclosure
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | Party | Customer | Number   | CountryOfIssue | Number1 | CountryOfIssue1 | Number2 | CountryOfIssue2 | RequestDefence | LEAInterestLocation | KnownLEAInterest | CustomerName    | CustomerType | Consent | CaseType   | CustomerName2   | Bank_Sort_Code | SuccessMessage                         |
      |       | Main     | 12345678 | AU             |  123456 | BD              |  100100 | AF              |                |                     | No               | AutomationTest1 | Personal     |         | Manual SAR | AutomationTest2 |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
   @LBGAML-25390-0 @LBGAML-19882
  Scenario Outline: TC004-Restrict the number of other parties that can be added to a disclosure to 50_1_l2uk
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search "<CustomerId>","<CustomerType>" and select 52 from that list
    And Create case for selected customer "<CaseType>","<Consent>"
    And Create disclosure
    Then Verify count of other parties equals "51" and color equals "#FF0000"
    When Validate reporting source "<Bank_Sort_Code>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Mass validate subject
    Then Verify error message for exceeding other parties limit
    When Remove 2 other parties from disclosure
    Then Verify count of other parties equals "49" and color equals "#4A4D4E"
    And Add other party to disclosure
    Then Verify count of other parties equals "50" and color equals "#4A4D4E"
    When Mass validate subject
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerId | CustomerType | CaseType         | Consent | Bank_Sort_Code | SuccessMessage                         |
      | 1%         | Non-Personal | AML - Manual SAR |         |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
   @LBGAML-25390-0 @LBGAML-19882
  Scenario Outline: TC005-Restrict the number of other parties that can be added to a disclosure to 50_2_l1uk
    Given User logs into NetReveal PP L1UKUser
    When Navigate to back office -> subjects -> customers
    And Search "<CustomerId>","<CustomerType>" and select 52 from that list
    And Create case for selected customer "<CaseType>","<Consent>"
    And Create disclosure
    Then Verify count of other parties equals "51" and color equals "#FF0000"
    When Validate reporting source "<Bank_Sort_Code>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Mass validate subject
    Then Verify error message for exceeding other parties limit
    When Remove 2 other parties from disclosure
    Then Verify count of other parties equals "49" and color equals "#4A4D4E"
    And Add other party to disclosure
    Then Verify count of other parties equals "50" and color equals "#4A4D4E"
    When Mass validate subject
    And Approve disclosure and validate status "<SuccessMessage>"
    And Logout
    And User logs into NetReveal PP L2UKUser
    And Navigate to group work -> all disclosures
    And Search disclosure
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerId | CustomerType | CaseType         | Consent | Bank_Sort_Code | SuccessMessage                         |
      | 1%         | Non-Personal | AML - Manual SAR |         |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25390-0 @LBGAML-19882
  Scenario Outline: TC006-Restrict the number of other parties that can be added to a disclosure to 50_3_l1uk
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search "<CustomerId>","<CustomerType>" and select 40 from that list
    And Create case for selected customer "<CaseType>","<Consent>"
    And Navigate to back office -> subjects -> associated parties
    And Link 12 associated parties current case "<CustomerName1>","<CustomerType1>"
    And Create disclosure
    Then Verify count of other parties equals "51" and color equals "#FF0000"
    When Validate reporting source "<Bank_Sort_Code>"
    When Mass validate subject
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    Then Verify error message for exceeding other parties limit
    When Remove 2 other parties from disclosure
    Then Verify count of other parties equals "49" and color equals "#4A4D4E"
    And Add other party to disclosure
    Then Verify count of other parties equals "50" and color equals "#4A4D4E"
    When Mass validate subject
    And Approve disclosure and validate status "<SuccessMessage>"
    And Logout
    And User logs into NetReveal PP L2UKUser
    And Navigate to group work -> all disclosures
    And Search disclosure
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerType1 | CustomerName1 | CustomerId | CustomerType | CaseType         | Consent | Bank_Sort_Code | SuccessMessage                         |
      | Corporate     | T%            | 1%         | Non-Personal | AML - Manual SAR |         |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-20465 @Regression @Drop2
  Scenario Outline: TC007-Ability to include up to 3 nationalities in Edit Personal Subject, and disclose them for Personal Customer-1
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    And Make note of existing nationality value
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify Nationality, Nationality 2, Nationality 3 dropdown fields are present in step 2 of disclosure "Main"
    And Verify dropdowns contain various country values along with null and no duplicate values
    When Update "<Nationality>","<Nationality2>","<Nationality3>" dropdown values in disclosure "Main"
    And Validate address details
    And Validate subject details for other customer "<CustomerType>"
    Then Verify Nationality, Nationality 2, Nationality 3 dropdown fields are present in step 2 of disclosure ""
    And Verify dropdowns contain various country values along with null and no duplicate values
    When Update "<Nationality>","<Nationality2>","<Nationality3>" dropdown values in disclosure ""
    Then Verify updated dropdown in disclosure is not reflected in customer screen "<Party>"
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | Nationality3 | Nationality2 | Nationality | Bank_Sort_Code | Party    | Customer | LEAInterestLocation | KnownLEAInterest | CustomerName    | CustomerType | Consent | CaseType   | CASE_DESCRIPTION            | CustomerID     | Bank_Sort_Code | SuccessMessage                         |
      | Denmark      | Bahamas      | Algeria     |         111111 | Customer | Main     |                     | No               | UT_CUS_015_NAME | Personal     |         | Manual SAR | Automation Case Discription | UT_CUS_016_REF |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-20465 @Regression @Drop2
  Scenario Outline: TC008-Ability to include up to 3 nationalities in Edit Personal Subject, and disclose them for Personal Associated Parties-2
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link associated party to new case "<CaseType>","<Consent>"
    And Link associated party to case "<CustomerName2>","<CustomerType>"
    And Delete existing associated party data after link
    And Make note of "<Nationality>" value for parties
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify Nationality, Nationality 2, Nationality 3 dropdown fields are present in step 2 of disclosure "Main"
    And Verify dropdowns contain various country values along with null and no duplicate values
    When Update "<Nationality1>","<Nationality2>","<Nationality3>" dropdown values in disclosure "Main"
    And Validate subject details for other customer "<CustomerType>"
    Then Verify Nationality, Nationality 2, Nationality 3 dropdown fields are present in step 2 of disclosure ""
    And Verify dropdowns contain various country values along with null and no duplicate values
    When Update "<Nationality1>","<Nationality2>","<Nationality3>" dropdown values in disclosure ""
    Then Verify updated dropdown in disclosure is not reflected in customer screen "<Nationality2>","<Nationality3>"
    And Verify updated nationality in customer screen is not reflected in disclosure
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | Nationality | Nationality3 | Nationality2 | Nationality1 | Bank_Sort_Code | Party | Customer | LEAInterestLocation | KnownLEAInterest | CustomerName    | CustomerType | Consent | CaseType   | CASE_DESCRIPTION            | CustomerName2   | Bank_Sort_Code | SuccessMessage                         |
      | Algeria     | Denmark      | Bahamas      | Antarctica   |         111111 |       | Main     |                     | No               | AutomationTest2 | Personal     |         | Manual SAR | Automation Case Discription | AutomationTest3 |         111111 | CFG-20009 - Workflow action completed. |

  ###Author Muthu BAE ###
  @LBGAML-25373 @LBGAML-17200 @TMENDURE-19485 @Regression @Drop2 @Reg2
  Scenario Outline: TC009-Telephone Type to be Mandatory for_Personal/Non Personal Customers(Non-Consent Case)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in driving license popup
    When Add driving license details "<Number>" and "<Countryofissue>"
    Then Verify driving license details "<Number1>" and "<Countryofissue1>","Main"
    And Verify country of issue "<Countryofissue1>" is not present in driving licence tree view
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<AssociatedName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in driving license popup
    When Add driving license details "<Number1>" and "<Countryofissue1>"
    Then Verify driving license details "<Number>" and "<Countryofissue>",""
    And Verify country of issue "<Countryofissue>" is not present in driving licence tree view
    When Link associated party to new case "<CaseType>","<Consent>"
    And Link customer to case "<CustomerName>","<SuccessMessage>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify driving license information is displayed under other information on tree view for main customers
    And Verify label "Edit Other Information Item - Driving Licence" is present
    And Verify driving license updated value reflected in disclosure for "Main"
    And Verify duplicate values are not present in "<Country of issue>"
    And Verify "Further Information" field accepts maximum 200 characters "Main"
    And Update driving license details "<Number>"and "<Countryofissue>" for "Main"
    And Validate subject details for other customer "<CustomerType>"
    Then Verify driving license information is displayed under other information on tree view for associated party
    And Verify label "Edit Other Information Item - Driving Licence" is present
    And Verify driving license updated value reflected in disclosure for ""
    And Verify duplicate values are not present in "<Country of issue>"
    And Verify "Further Information" field accepts maximum 200 characters ""
    And Update driving license details "<Number1>"and "<Countryofissue1>" for ""
    And Verify updated values in disclosure are not reflected in customer associated information record "<Number2>","<Countryofissue2>" ,"<Party>"
    And Verify updated driving license in customer summary is not reflected in disclosure
    When Validate subject details for other customer "<CustomerType>"
    When Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | Party    | AssociatedName  | Consent | CustomerName | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | Number    | Number1   | Number2  | Countryofissue | Countryofissue1 | Countryofissue1 | CaseType         | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Customer | AutomationTest2 |         | UT_CUS_007%  | Personal     |                | No               |                     | 987654321 | 123456789 | 33333333 | AU             | BM              | KE              | AML - Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

 @LBGAML-25371-2 @LBGAML-20244 @Regression @Drop2 @Reg2 
  Scenario Outline: TC-010 NCA Prohibited act values provided in the report must be
    correct for the legislation the report is submitted under -Customer_1
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Select "DATF" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Verify "<Errormessage>" is present
    And Select "DAML" and "TerrorismAct2000" in request defence dropdown and verify defence request details hyperlink is present or not
    And Verify "<Errormessage>" is present
    And Select "DATF" and "TerrorismAct2000" in request defence dropdown and verify defence request details hyperlink is present or not
    And Select "DAML" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Select "Threshold Variation" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate other information
    When Validate address details
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
   
    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence |Errormessage |
      | Personal     | UT_CUS_012%  | CFG-20009 - Workflow action completed. |         111111 |                |Error 1      |

 @LBGAML-25371-2 @LBGAML-20244 @Regression @Drop2 @Reg2 
  Scenario Outline: Tc-011 NCA Prohibited act values provided in the report must be
    correct for the legislation the report is submitted under -Customer_1
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<AssociatedPartyName>","<AssociatedPartyType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<AssociatedPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Select "DATF" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Verify "<Errormessage>" is present
    And Select "DAML" and "TerrorismAct2000" in request defence dropdown and verify defence request details hyperlink is present or not
    And Verify "<Errormessage>" is present
    And Select "DATF" and "TerrorismAct2000" in request defence dropdown and verify defence request details hyperlink is present or not
    And Select "DAML" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Select "Threshold Variation" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
   
    Examples: 
      | AssociatedPartyType | AssociatedPartyName | SuccessMessage                         | Bank_Sort_Code | RequestDefence |Errormessage|
      | Personal            | AutomationTest2     | CFG-20009 - Workflow action completed. |         111111 |                |Error 1      |

 @LBGAML-25371 @LBGAML-18256 @TMENDURE-21000 @Regression @Drop2 @Reg2
  Scenario Outline: Tc-012 New Summary Reason For Suspicion Textbox_1
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    Then Verify summary reason dropdown field is present
    And Verify summary reason dropdown field is mandatory field
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | Party    | Consent | CustomerName | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType         | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Customer |         | UT_CUS_009%  | Personal     |                | No               |                     | AML - Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

 @LBGAML-25371 @LBGAML-18256 @TMENDURE-21000 @Regression @Drop2 @Reg2
  Scenario: TC-013 NCA - New Summary Reason For Suspicion Textbox_2_Admin User
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to administration -> maintenance -> lookup list
    And Verify disclosure summary element is present

  ##Author Muthu
 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2
  Scenario Outline: TC-014 Ability to add supporting information related to criminal/terrorist property - Disclosure Changes _1
    Disclosure Changes _1
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<AssociatedPartyName>","<AssociatedPartyType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    When Validate reporting details "<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate defence request details "DAML"
    And Verify new "Criminal/Terrorist Properties" subsection is present
    And Verify "Help" button is present and verify "Hint"
    And Verify "Add item" button is present
    And Verify "PropertyDescription","PropertyValue","PropertyCurrency" and "LocationType" mandatory fields are present
    And Verify "PropertyDescription" mandatory field and maximum of 2000 characters
    And Verify "PropertyValue" mandatory field and number value only
    And Verify "PropertyCurrency" cannot be ""
    And Verify "Address","Account" and "Description" values are present in "LocationType" dropdown
    And Validate subject details "<AssociatedPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | AssociatedPartyType | AssociatedPartyName | SuccessMessage                         | Bank_Sort_Code | RequestDefence |
      | Personal            | AutomationTest2     | CFG-20009 - Workflow action completed. |         111111 |                |

 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2
  Scenario Outline: TC-015 Ability to add supporting information related to criminal/terrorist property - 'Location Type' = 'Address' - Add
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    When Validate reporting details "<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate defence request details "DAML"
    And Verify new "Criminal/Terrorist Properties" subsection is present
    And Verify "Help" button is present and verify "Hint"
    And Verify "Add item" button is present
    And Verify "PropertyDescription","PropertyValue","PropertyCurrency" and "LocationType" mandatory fields are present
    And Select "Address" in location type dropdown and verify enabled fields
    And Verify "AddressLine1","AddressLine2","<Country>" and "Zip/PostalCode" mandatory fields
    And Verify "AddressLines3" and "city/Town/Country" non-mandatory fields
    And Verify "AddressLines1" mandatory field and maximum 50 characters
    And Verify "AddressLines2" mandatory field and maximum 50 characters
    And Verify "AddressLines3" mandatory field and maximum 50 characters
    And Verify "City/Town/Country" mandatory field and maximum 50 characters
    And Verify "Country" mandatory field and maximum 50 characters
    And Verify "Zip/Postalcode" mandatory field and maximum 20 characters
    And Update all mandatory fields for address
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   |

 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2 
  Scenario Outline: TC-016 Ability to add supporting information related to criminal/terrorist property - 'Location Type' = 'Address' - Edit
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    When Validate reporting source "<Bank_Sort_Code>"
    When Validate reporting details "<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate defence request details "DAML"
    And Verify new "Criminal/Terrorist Properties" subsection is present
    And Verify "PropertyDescription","PropertyValue","PropertyCurrency" and "LocationType" mandatory fields are present
    And Verify "PropertyDescription" field truncated 20 characters
    And Select "Address" in location type dropdown and verify enabled fields
    And Update "<AddressLines1>","<AddressLines1>","<Country>" and "<ZipPostalcode>" mandatory fields
    And Verify address updated values reflected in criminal / terrorist property
    And Verify location type field is not editable
    And Verify non-mandatory field as non-mandatory
    And Update "<AddressLines1>","<AddressLines2>","<Country>" and "<ZipPostalcode>" mandatory fields
    And Verify delete field is working as expected
    And Add 20 new "Criminal/TerroristProperty" data and select "Address" dropdown field
    And Verify another "Criminal/TerroristProperty" entry over the 21 limit is not added
    And Verify delete field is working as expected
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country | Country1 | AddressLines2 | AddressLines1 | ZipPostalcode | ZipPostalcode1 |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   | Aruba    | AddressLines2 | AddressLines1 | ZipPostal     | ZipPostalcode1 |

 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2 
  Scenario Outline: TC-017 Ability to add supporting information related to criminal/terrorist property - 'Location Type' = 'Account' - Add
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
        When Validate reporting details "<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate defence request details "DAML"
    And Verify new "Criminal/Terrorist Properties" subsection is present
    And Verify "PropertyDescription","PropertyValue","PropertyCurrency" and "LocationType" mandatory fields are present
    And Select "Account" in location type dropdown and verify enabled fields
    And Without selecting any value verify "errorMessage" for account
    And Verify "AccountNumber" non-mandatory field and maximum of 8 digit number
    And Verify "SortCode" non-mandatory field and maximum of 6 digit number
    And Verify "BIC" non-mandatory field value between 8-11 characters
    And Verify "IBAN" non-mandatory field and maximum of 34 characters
    And Verify "FinancialInstitutionName" non-mandatory field and maximum of 160 characters
    And Verify "AccountName" non-mandatory field and maximum of 160 characters
    And Verify "BuildingSocietyRollNumber" non-mandatory field and maximum of 18 characters
    And Verify "OtherAccRef" non-mandatory field and maximum of 50 characters
    And Verify "CustRefNum" non-mandatory field and maximum of 50 characters
    And Verify "CryptoAssetLocation" non-mandatory field and maximum of 2000 characters
    And Update all values and verify updated values are reflected
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country | Country1 | AddressLines2 | AddressLines1 | ZipPostalcode | ZipPostalcode1 |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   | Aruba    | AddressLines2 | AddressLines1 | ZipPostal     | ZipPostalcode1 |

 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2 
  Scenario Outline: TC018- Ability to add supporting information related to criminal/terrorist property - 'Location Type' = 'Account' - Edit
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
        When Validate reporting details "<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate defence request details "DAML"
    And Verify new "Criminal/Terrorist Properties" subsection is present
    And Verify "PropertyDescription","PropertyValue","PropertyCurrency" and "LocationType" mandatory fields are present
    And Verify "PropertyDescription" field truncated 20 characters
    And Select "Account" in location type dropdown and verify enabled fields
    And Update all values and verify updated values are reflected tree view
    And Verify "Account" updated values reflected in criminal / terrorist property
    And Verify location type field is not editable
    And Update all mandatory fields for account
    And Verify delete field is working as expected
    And Add 20 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    And Verify delete field is working as expected
    Then Select "DATF" and "TerrorismAct2000" in request defence dropdown and verify defence request details hyperlink is present or not
    And Verify values are cleared
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country | Country1 | AddressLines2 | AddressLines1 | ZipPostalcode | ZipPostalcode1 |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   | Aruba    | AddressLines2 | AddressLines1 | ZipPostal     | ZipPostalcode1 |

 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2  
  Scenario Outline: TC019- Ability to add supporting information related to criminal/terrorist property -  'Location Type' = 'Description' - Add
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
        When Validate reporting details "<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate defence request details "DAML"
    And Verify new "Criminal/Terrorist Properties" subsection is present
    And Verify "PropertyDescription","PropertyValue","PropertyCurrency" and "LocationType" mandatory fields are present
    And Select "Description" in location type dropdown and verify enabled fields
    And Verify "Description" non-mandatory field and maximum of 2000 characters
    And Update "Description" values and verify updated values are reflected
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country | Country1 | AddressLines2 | AddressLines1 | ZipPostalcode | ZipPostalcode1 |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   | Aruba    | AddressLines2 | AddressLines1 | ZipPostal     | ZipPostalcode1 |

 @LBGAML-25371 @LBGAML-19242 @Regression @Drop2 @Reg2
  Scenario Outline: TC020- Ability to add supporting information related tocriminal/terrorist property - 'Location Type' = 'Description' - Edit
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    When Validate reporting source "<Bank_Sort_Code>"
        When Validate reporting details "<RequestDefence>"
    Then Select "DAML" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate defence request details "DAML"
    And Verify new "Criminal/Terrorist Properties" subsection is present
    And Verify "PropertyDescription","PropertyValue","PropertyCurrency" and "LocationType" mandatory fields are present
    And Verify "PropertyDescription" field truncated 20 characters
    And Select "Description" in location type dropdown and verify enabled fields
    And Update all mandatory fields for description
    And Verify location type field is not editable
    And Update all mandatory fields for description
    And Verify delete field is working as expected
    And Add 20 new "Criminal/TerroristProperty" data and select "Description" dropdown field
    And Add 21st "Criminal/TerroristProperty" and verify "<ErrorMessage>"
    And Verify delete field is working as expected
    Then Select "DATF" and "TerrorismAct2000" in request defence dropdown and verify defence request details hyperlink is present or not
    And Verify values are cleared
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country | Country1 | AddressLines2 | AddressLines1 | ZipPostalcode | ZipPostalcode1 |
      | Personal     | UT_CUS_008%  | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   | Aruba    | AddressLines2 | AddressLines1 | ZipPostal     | ZipPostalcode1 |

   @LGAML-25351 @LBGAML-19251 @Tc-526583 @Regression @Drop2 @Reg2 
  Scenario Outline: TC021- 'Tax Reference' field to be pulled through to disclosure- Customer/Associated Party- Personal
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Add tax details
    Then Verify tax details "<TaxPayerIdNumber>" null value
    When Add tax details
    And Verify tax details "<TaxPayerIdNumber>" value is 100 characters long
    And Add tax details "<TaxPayerIdNumber1>"
    And Verify tax details "<TaxPayerIdNumber>" null value
    And Verify edit tax details "<TaxPayerIdNumber3>" value is 100 characters long
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<AssociatedPartyName>","<CustomerType>"
    And Delete existing data
    When Add tax details
    Then Verify tax details "<TaxPayerIdNumber>" null value
    When Add tax details
    And Verify tax details "<TaxPayerIdNumber>" value is 100 characters long
    And Add tax details "<TaxPayerIdNumber1>"
    And Verify tax details "<TaxPayerIdNumber>" null value
    And Verify edit tax details "<TaxPayerIdNumber2>" value is 100 characters long
    And Link associated party to new case "<CaseType>","<Consent>"
    And Link customer to case "<CustomerName>","<SuccessMessage>"
    And Delete existing data after link
    And Create disclosure
    Then Verify "TaxPayerIdNumber" link is present
    And Verify "InformationValue" mandatory and "OtherInfoForInformationType","FurtherInformation" non-mandatory fields are present
    And Verify tax details "<TaxPayerIdNumber>" null value in disclosure
    And Verify tax details "<TaxPayerIdNumber>" value is 100 characters long in disclosure
    And Update tax details "<TaxPayerIdNumber2>","<TaxPayerIdNumber3>" in disclosure
    And Verify updated tax details value in disclosure is not reflected in customer screen "<TaxDetails>"
    And Verify updated tax details value in customer screen is not reflected in disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | TaxPayerIdNumber2 | TaxPayerIdNumber3 | CustomerName | CustomerType | AssociatedPartyName | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | TaxPayerIdNumber1 | TaxPayerIdNumber                                                                                      |
      |           2222222 |           3333333 | UT_CUS_004%  | Personal     | AutomationTest2     |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |           1234567 | 12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901 |
      |           2222222 |           3333333 | UT_CUS_189%  | Non-Personal | automationtest22    |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |           1234567 | 12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901 |

   @LBGAML-25390 @LBGAML-18259 @TMENDURE-21003 @Regression @Drop2 @Reg2
  Scenario Outline: TC022- NCA Control for partyInformation for legalEntity- AssociatedParty
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And "AddOtherItemStandard" in other standard and select "<OfficialIDCard>","111111"
    And "AddOtherItemStandard" in other standard and select "<PassIDNumber>","222222"
    And "AddOtherItemStandard" in other standard and select "<DVLNumber>","333333"
    And "AddOtherItemStandard" in other standard and select "<NHSN>","444444"
    And "AddOtherItemStandard" in other standard and select "<NIN>","555555"
    When Add driving license details "123123123" and "<Countryofissue>"
    When Add passport details "9876543","<CountryOfIssue1>"
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName2>","<CustomerType>"
    And Delete existing data
    And "AddOtherItemStandard" in other standard and select "<OfficialIDCard>","111111"
    And "AddOtherItemStandard" in other standard and select "<PassIDNumber>","222222"
    And "AddOtherItemStandard" in other standard and select "<DVLNumber>","333333"
    And "AddOtherItemStandard" in other standard and select "<NHSN>","444444"
    And "AddOtherItemStandard" in other standard and select "<NIN>","555555"
    When Add driving license details "6666666" and "<CountryOfIssue1>"
    When Add passport details "77777777","<Countryofissue>"
    And Link associated party to new case "<CaseType>","<Consent>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Verify whether above created fields are present or not "<CustomerType>","<Party>"
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate reporting details "<RequestDefence>"
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CountryOfIssue1 | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName     | CustomerType | CustomerName2    | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party           |
      #| DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | AutomationTest1  | Personal     | Yosuva Arulanthu |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | AssociatedParty |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | automationtest21 | Non-Personal | ABC              |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | AssociatedParty |

   @LBGAML-25390 @LBGAML-18259 @TMENDURE-21003 @Regression @Drop2 @Reg2 
  Scenario Outline: TC023- NCA Control for partyInformation for legalEntity- Customer
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And "AddOtherItemStandard" in other standard and select "<OfficialIDCard>","111111"
    And "AddOtherItemStandard" in other standard and select "<PassIDNumber>","222222"
    And "AddOtherItemStandard" in other standard and select "<DVLNumber>","333333"
    And "AddOtherItemStandard" in other standard and select "<NHSN>","444444"
    And "AddOtherItemStandard" in other standard and select "<NIN>","555555"
    When Add driving license details "123123123" and "<Countryofissue>"
    When Add passport details "9876543","<CountryOfIssue1>"
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName2>","<CustomerType>"
    And Delete existing data
    And "AddOtherItemStandard" in other standard and select "<OfficialIDCard>","111111"
    And "AddOtherItemStandard" in other standard and select "<PassIDNumber>","222222"
    And "AddOtherItemStandard" in other standard and select "<DVLNumber>","333333"
    And "AddOtherItemStandard" in other standard and select "<NHSN>","444444"
    And "AddOtherItemStandard" in other standard and select "<NIN>","555555"
    When Add driving license details "6666666" and "<CountryOfIssue1>"
    When Add passport details "77777777","<Countryofissue>"
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerName>","<SuccessMessage>"
    And Create disclosure
    And Verify whether above created fields are present or not "<CustomerType>","<Party>"
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Examples: 
      | CountryOfIssue1 | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName | CustomerType | CustomerName2 | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_005%  | Personal     | UT_CUS_006%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_200%  | Non-Personal | UT_CUS_201%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

   @LBGAML-25587 @LBGAML-25392 @LBGAML-19879 @LBGAML-23798 @Regression @Drop2 @Reg2 
  Scenario Outline: TC024-New main party manual transactions section_1_Main party manual transaction_3D(ADD)
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Create disclosure
    And Verify "Step 3D: Main Party Manual Transaction" section
    And Verify "+" icon is present and hint message "Add","3D"
    And "Main Party Manual Transaction","Main Party Account Information" and "Other Party Account Information" are displayed in "Add" "3d"
    And Fields "Original Amount","Origination Currency","Transaction Date/Time","Transaction Type","Payment Card Number","Debit/Credit","ISIN","ISIN Exchange","Other Party Subject","Other Party Subject ID","Further Information" are present
    And Verify "OriginalAmount" value cannot be "" and can be "0.001"
    And Verify "OriginationCurrency" dropdown cannot be "" in "Add""3D"
    And Verify "Transaction Date/Time" field cannot be "" in "Add","3D"
    And Verify "TransactionType" dropdown and its values cannot be "" and verify dropdown values
    And Verify "PaymentCardNumber" field and verify error message
    And Verify "PaymentcardNumber" field and verify "<SuccessMessage>" in "Add","3D"
    And Verify "Debit/Credit" dropdown cannot be "" and verify dropdown values in "Add","3D"
    And Verify "ISIN" field and verify error message
    And Verify "OtherPartySubject" dropdown and verify error message in "Add","3D"
    And Verify "OtherPartySubjectId" non-editable field
    And Delete main party in "Add","3D"
    And Verify "FurtherInformation" field accepts maximum of 200 characters in "Add","3D"
    And Delete main party in "Add","3D"
    And Verify updated "FurtherInformation" value reflected in edit
    And Verify "Main Party Account Information" section is present in "Add","3D"
    And Verify "MainPartyAccountInformation" section contains "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference" fields
    And Verify "Type" dropdown and verify values
    And Select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 1>" and update all values
    And Select "Type 2 FI Name, Acc. Name and Customer Ref. No." and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 2>" and update all values
    And Select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 3>" and update all values
    And Select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 4>" and update all values
    And Select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 5>" and update all values
    And Select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 6>" and update all values
    And Select "Type 7 Crypto Wallet Address and Crypto Coin" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 7>" and update all values
    And Delete main party in "Add","3D"
    And Verify "FinancialInstitutionName" field accepts maximum of 160 characters in transaction
    And Delete main party in "Add","3D"
    And Verify updated "FinancialInstitutionName" value reflected in edit
    And Verify "AccountName" field accepts maximum of 160 characters in transaction
    And Delete main party in "Add","3D"
    And Verify updated "AccountName" value reflected in edit
    And Verify "AccountNumber" field accepts maximum of 8 characters in transaction
    And Delete main party in "Add","3D"
    And Verify updated "AccountNumber" value reflected in edit
    And Verify "SortCode" field accepts maximum of 6 characters in transaction
    And Delete main party in "Add","3D"
    And Verify updated "SortCode" value reflected in edit
    And Verify "BuildingSocietyRollNumber" field accepts maximum of 18 characters in transaction
    And Delete main party in "Add","3D"
    And Verify updated "BuildingSocietyRollNumber" value reflected in edit
    And Verify "IBAN" field accepts maximum of 11 characters in transaction
    And Delete main party in "Add","3D"
    And Verify updated "IBAN" value reflected in edit
    And Verify "BIC" field accepts maximum of 11 characters in transaction
    And Delete main party in "Add","3D"
    And Verify updated "BIC" value reflected in edit
    And Verify "OtherAccRef" field accepts maximum of 50 characters in transaction
    And Delete main party in "Add","3D"
    And Verify updated "OtherAccRef" value reflected in edit
    And Verify "CustomerRefNum" field accepts maximum of 50 characters in transaction
    And Delete main party in "Add","3D"
    And Verify updated "CustomerRefNum" value reflected in edit
    And Verify "Other Party Account Information" section
    And Verify "Other Party Account Information" section contains "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference" fields
    And Verify "Type" dropdown and verify values
    And Select "Type 1 Acc. No., Sort Code, FI Name (opt.) and Acc. Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 1>" and update all values
    And Select "Type 2 Customer Ref. No. Acc. Name (opt.), Acc. No. (opt.), Sort Code (opt.), FI Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 2>" and update all values
    And Select "Type 3 Building Soc. Roll No, Acc. Name (opt.), FI Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 3>" and update all values
    And Select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 4>" and update all values
    And Select "Type 5 Other Acc. Ref., Acc. Name (opt.), FI Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 5>" and update all values
    And Select "Type 6 Crypto Wallet, Crypto Coin" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 6>" and update all values
    And Delete main party in "Add","3D"
    And Verify "FinancialInstitutionName1" field accepts maximum of 160 characters in transaction
    And Delete main party in "Add","3D"
    And Verify "AccountName1" field accepts maximum of 160 characters in transaction
    And Delete main party in "Add","3D"
    And Verify "AccountNumber1" field accepts maximum of 8 characters in transaction
    And Delete main party in "Add","3D"
    And Verify "SortCode1" field accepts maximum of 6 characters in transaction
    And Delete main party in "Add","3D"
    And Verify "BuildingSocietyRollNumber1" field accepts maximum of 18 characters in transaction
    And Delete main party in "Add","3D"
    And Verify "IBAN1" field accepts maximum of 11 characters in transaction
    And Delete main party in "Add","3D"
    And Verify "BIC1" field accepts maximum of 11 characters in transaction
    And Delete main party in "Add","3D"
    And Verify "OtherAccRef1" field accepts maximum of 50 characters in transaction
    And Delete main party in "Add","3D"
    And Verify "CustomerRefNum1" field accepts maximum of 50 characters in transaction
    And Delete main party in "Add","3D"
    And Verify "CryptoWalletAddress1" field accepts maximum of 100 characters in transaction
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    And Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
And Logout
    Examples: 
      | CustomerType | CustomerName | CustomerID  | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | ErrorMessage                                                                                                                                                 |  | Type1                                             | Type2                                           | Type3                                                               | Type4                                                                                   | Type5                                                                    | Type6                                                       | Type7                                        |
      | Non-Personal     | Hscripts     | UT_CUS_191_REF | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | WRNDISC041 - The Type combination selected requires certain fields to be provided. Please refer to the Type field description for details of what to provide |  | Type 1 FI Name, Acc. Name, Acc. No. and Sort Code | Type 2 FI Name, Acc. Name and Customer Ref. No. | Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No. | Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.) | Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.) | Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.) | Type 7 Crypto Wallet Address and Crypto Coin |

 @LBGAML-25392 @LBGAML-19879 @Regression @Drop2 @Reg2 
  Scenario Outline: TC025-New main party manual transactions section_1_Main party manual transaction_3D(Edit)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Create disclosure
    When Add values in "MainPartyAccountInformation" section
    And Verify entered values are reflected in edit
    And Verify "+" icon is present and hint message "","3D"
    And "Main Party Manual Transaction","Main Party Account Information" and "Other Party Account Information" are displayed in "Edit" "3d"
    And Fields "Original Amount","Origination Currency","Transaction Date/Time","Transaction Type","Payment Card Number","Debit/Credit","ISIN","ISIN Exchange","Other Party Subject","Other Party Subject ID","Further Information" are present
    And Verify "OriginalAmount" value cannot be "" and can be "0.001"
    And Verify "OriginationCurrency" dropdown cannot be "" in "Edit""3D"
    And Verify "Transaction Date/Time" field cannot be "" in "Edit","3D"
    And Verify "TransactionType" dropdown and its values cannot be "" and verify dropdown values
    And Verify "PaymentCardNumber" field and verify error message
    And Verify "PaymentcardNumber" field and verify "<SuccessMessage>" in "Edit","3D"
    And Verify "Debit/Credit" dropdown cannot be "" and verify dropdown values in "Edit","3D"
    And Verify "ISIN" field and verify error message
    And Verify "OtherPartySubject" dropdown and verify error message in "Edit","3D"
    And Verify "OtherPartySubjectId" non-editable field
    And Verify "FurtherInformation" field accepts maximum of 200 characters in "Edit","3D"
    And Verify "Main Party Account Information" section is present in "Add","3D"
    And Verify "MainPartyAccountInformation" section contains "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference" fields
    And Verify "Type" dropdown and verify values
    And Select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 1>" and update all values
    And Select "Type 2 FI Name, Acc. Name and Customer Ref. No." and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 2>" and update all values
    And Select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 3>" and update all values
    And Select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 4>" and update all values
    And Select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 5>" and update all values
    And Select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 6>" and update all values
    And Select "Type 7 Crypto Wallet Address and Crypto Coin" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 7>" and update all values
    And Delete main party in "Edit","3D"
    And Verify "FinancialInstitutionName" field accepts maximum of 160 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "AccountName" field accepts maximum of 160 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "AccountNumber" field accepts maximum of 8 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "SortCode" field accepts maximum of 6 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "BuildingSocietyRollNumber" field accepts maximum of 18 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "IBAN" field accepts maximum of 11 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "BIC" field accepts maximum of 11 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "OtherAccRef" field accepts maximum of 50 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "CustomerRefNum" field accepts maximum of 50 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "Other Party Account Information" section
    And Verify "Other Party Account Information" section contains "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference" fields
    And Verify "Type" dropdown and verify values
    And Select "Type 1 Acc. No., Sort Code, FI Name (opt.) and Acc. Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 1>" and update all values
    And Select "Type 2 Customer Ref. No. Acc. Name (opt.), Acc. No. (opt.), Sort Code (opt.), FI Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 2>" and update all values
    And Select "Type 3 Building Soc. Roll No, Acc. Name (opt.), FI Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 3>" and update all values
    And Select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 4>" and update all values
    And Select "Type 5 Other Acc. Ref., Acc. Name (opt.), FI Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 5>" and update all values
    And Select "Type 6 Crypto Wallet, Crypto Coin" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 6>" and update all values
    And Delete main party in "Edit","3D"
    And Verify "FinancialInstitutionName1" field accepts maximum of 160 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "AccountName1" field accepts maximum of 160 characters in transaction
    And Delete main party in "Edit","3C"
    And Verify "AccountNumber1" field accepts maximum of 8 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "SortCode1" field accepts maximum of 6 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "BuildingSocietyRollNumber1" field accepts maximum of 18 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "IBAN1" field accepts maximum of 11 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "BIC1" field accepts maximum of 11 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "OtherAccRef1" field accepts maximum of 50 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "CustomerRefNum1" field accepts maximum of 50 characters in transaction
    And Delete main party in "Edit","3D"
    And Verify "CryptoWalletAddress1" field accepts maximum of 100 characters in transaction
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    And Validate reporting details "<RequestDefence>"
    And Validate address details
        And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerType | CustomerName | CustomerID  | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | ErrorMessage                                                                                                                                                 |
      | Non-Personal     | Hscripts     | UT_CUS_191_REF | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | WRNDISC041 - The Type combination selected requires certain fields to be provided. Please refer to the Type field description for details of what to provide |

  #----------------------------------------------- Drop3------------------------------------------------------------------------------------
  #----------------------------------------------- Drop3------------------------------------------------------------------------------------
  #----------------------->Author Prasanth  BAE
   @LBGAML-25373 @LBGAML-21372 @Regression @Drop3
  Scenario Outline: TC001- Include Other Party Subject ID on Other Party Edit Screen (step 2)-Customer
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Delete existing data after link
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Verify other party subject ID is not present in main customer
    And Verify further information is non-mandatory field and its length is 200 "<CustomerType>","<SuccessMessage>","<KnownLEAInterest>","<LEAInterestLocation>" for other customer
    And Verify value entered in "<FurtherInformation>" is reflected after saving
    And Validate address details
    And Verify non-editable other party subject ID is populated in other customer
    And Verify "Note: The Other Party Subject ID is a Disclosure specific unique identifier for the Other Party and should be used in conjunction with the Transactions Other Party Subject fields." is displayed
    And Verify further information is non-mandatory field and its length is 200 "<CustomerType>","<SuccessMessage>"
    And Verify value entered in "<FurtherInformation>" is reflected after saving
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | FurtherInformation  | Customer | RequestDefence | Party    | LEAInterestLocation | KnownLEAInterest | CustomerName    | CustomerType | Consent | CaseType   | CASE_DESCRIPTION            | CustomerID     | Bank_Sort_Code | SuccessMessage                         |
      | abcdefghijklmnopqrs | Main     |                | Customer |                     | No               | UT_CUS_005_NAME | Personal     |         | Manual SAR | Automation Case Discription | UT_CUS_006_REF |         111111 | CFG-20009 - Workflow action completed. |
      | abcdefghijklmnopqrs | Main     |                | Customer |                     | No               | UT_CUS_190_NAME | Non-Personal |         | Manual SAR | Automation Case Discription | UT_CUS_191_REF |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25373 @LBGAML-21372 @Regression @Drop3 
  Scenario Outline: TC002- Include Other Party Subject ID on Other Party Edit Screen (step 2)-Associate Party
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link associated party to new case "<CaseType>","<Consent>"
    And Link associated party to case "<CustomerName2>","<CustomerType>"
    And Delete existing associated party data after link
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Verify other party subject ID is not present in main customer
    And Verify further information is non-mandatory field and its length is 200 "<CustomerType>","<SuccessMessage>","<KnownLEAInterest>","<LEAInterestLocation>" for other customer
    And Verify value entered in "<FurtherInformation>" is reflected after saving
    And Verify non-editable other party subject ID is populated in other customer
    And Verify "Note: The Other Party Subject ID is a Disclosure specific unique identifier for the Other Party and should be used in conjunction with the Transactions Other Party Subject fields." is displayed
    And Verify further information is non-mandatory field and its length is 200 "<CustomerType>","<SuccessMessage>"
    And Verify value entered in "<FurtherInformation>" is reflected after saving
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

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
    Given User logs into NetReveal PP L2UKUser
    When Create case from home page
    And Link transactions to case using transaction ID "<TransactionID>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"case"
    And Link transactions to case using transaction ID "<TransactionID1>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"case"
    When Create disclosure
    And Verify "Step 3B: Main Party Manual Transaction" section
    And Verify "+" icon is present and hint message "","3B"
    And "Main Party Transaction","Main Party Account Information" and "Other Party Account Information" are displayed in "Add" ""
    And Fields "Original Amount","Origination Currency","Transaction Date/Time","Transaction Type","Payment Card Number","Debit/Credit","ISIN","ISIN Exchange","Other Party Subject","Other Party Subject ID","Further Information" are present
    And Verify "OriginalAmount" value cannot be "" and can be "0.001"
    And Verify "OriginationCurrency" dropdown cannot be "" in "Add""3B"
    And Verify "Transaction Date/Time" field cannot be "" in "Add","3B"
    And Verify "TransactionType" dropdown and its values cannot be "" and verify dropdown values
    And Verify "PaymentCardNumber" field and verify error message
    And Verify "PaymentcardNumber" field and verify "<SuccessMessage>" in "","3b"
    And Verify "Debit/Credit" dropdown cannot be "" and verify dropdown values in "","3b"
    And Verify "ISIN" field and verify error message
    And Verify "OtherPartySubject" dropdown and verify error message in "","3b"
    And Verify "OtherPartySubjectId" non-editable field
    And Delete main party in "Add","3b"
    And Verify "FurtherInformation" field accepts maximum of 200 characters in "Add","3b"
    And Delete main party in "Add","3b"
    And Verify updated "FurtherInformation" value reflected in edit
    And Verify "Main Party Account Information" section is present in "Add","3b"
    And Verify "MainPartyAccountInformation" section contains "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference" fields
    And Verify "Type" dropdown and verify values
    And Select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and verify enabled fields
    And Clear values in "3b","Main" section
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 1>" and update all values
    And Select "Type 2 FI Name, Acc. Name and Customer Ref. No." and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 2>" and update all values
    And Select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 3>" and update all values
    And Select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 4>" and update all values
    And Select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 5>" and update all values
    And Select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 6>" and update all values
    And Select "Type 7 Crypto Wallet Address and Crypto Coin" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 7>" and update all values
    And Verify "FinancialInstitutionName" field accepts maximum of 160 characters in account
    And Delete main party in "Add","3b"
    And Verify updated "FinancialInstitutionName" value reflected in edit
    And Verify "AccountName" field accepts maximum of 160 characters in account
    And Delete main party in "Add","3b"
    And Verify updated "AccountName" value reflected in edit
    And Verify "AccountNumber" field accepts maximum of 8 characters in account
    And Delete main party in "Add","3b"
    And Verify updated "AccountNumber" value reflected in edit
    And Verify "SortCode" field accepts maximum of 6 characters in account
    And Delete main party in "Add","3b"
    And Verify updated "SortCode" value reflected in edit
    And Verify "BuildingSocietyRollNumber" field accepts maximum of 18 characters in account
    And Delete main party in "Add","3b"
    And Verify updated "BuildingSocietyRollNumber" value reflected in edit
    And Verify "IBAN" field accepts maximum of 11 characters in account
    And Delete main party in "Add","3b"
    And Verify updated "IBAN" value reflected in edit
    And Verify "BIC" field accepts maximum of 11 characters in account
    And Delete main party in "Add","3b"
    And Verify updated "BIC" value reflected in edit
    And Verify "OtherAccRef" field accepts maximum of 50 characters in account
    And Delete main party in "Add","3b"
    And Verify updated "OtherAccRef" value reflected in edit
    And Verify "CustomerRefNum" field accepts maximum of 50 characters in account
    And Delete main party in "Add","3b"
    And Verify updated "CustomerRefNum" value reflected in edit
    And Verify "Other Party Account Information" section
    And Verify "Other Party Account Information" section contains "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference" fields
    And Verify "Type" dropdown and verify values
    And Select "Type 1 Acc. No., Sort Code, FI Name (opt.) and Acc. Name (opt.)" and verify enabled fields
    And Clear values in "3b","Main" section
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 1>" and update all values
    And Select "Type 2 Customer Ref. No. Acc. Name (opt.), Acc. No. (opt.), Sort Code (opt.), FI Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 2>" and update all values
    And Select "Type 3 Building Soc. Roll No, Acc. Name (opt.), FI Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 3>" and update all values
    And Select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 4>" and update all values
    And Select "Type 5 Other Acc. Ref., Acc. Name (opt.), FI Name (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 5>" and update all values
    And Select "Type 6 Crypto Wallet, Crypto Coin" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 6>" and update all values
    And Delete main party in "Add","3b"
    And Verify "FinancialInstitutionName1" field accepts maximum of 160 characters in account
    And Delete main party in "Add","3b"
    And Verify "AccountName1" field accepts maximum of 160 characters in account
    And Delete main party in "Add","3b"
    And Verify "AccountNumber1" field accepts maximum of 8 characters in account
    And Delete main party in "Add","3b"
    And Verify "SortCode1" field accepts maximum of 6 characters in account
    And Delete main party in "Add","3b"
    And Verify "BuildingSocietyRollNumber1" field accepts maximum of 18 characters in account
    And Delete main party in "Add","3b"
    And Verify "IBAN1" field accepts maximum of 11 characters in account
    And Delete main party in "Add","3b"
    And Verify "BIC1" field accepts maximum of 11 characters in account
    And Delete main party in "Add","3b"
    And Verify "OtherAccRef1" field accepts maximum of 50 characters in account
    And Delete main party in "Add","3b"
    And Verify "CustomerRefNum1" field accepts maximum of 50 characters in account
    And Delete main party in "Add","3b"
    And Verify "CryptoWalletAddress1" field accepts maximum of 100 characters in account
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    And Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate reason
    And Validate other information
    And Mass validate subject
And Logout
    Examples: 
     |TransactionID      |TransactionID1     |TransactionID2     |TransactionID3      | CustomerType | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | ErrorMessage                                                                                                                                                 |  | Type1                                             | Type2                                           | Type3                                                               | Type4                                                                                   | Type5                                                                    | Type6                                                       | Type7                                        |
     | CB_100263_0810_16 | CB_100263_0810_17 | CB_100376_1805_02 | CB_100376_1805_03  | Non-Personal | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | WRNDISC041 - The Type combination selected requires certain fields to be provided. Please refer to the Type field description for details of what to provide |  | Type 1 FI Name, Acc. Name, Acc. No. and Sort Code | Type 2 FI Name, Acc. Name and Customer Ref. No. | Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No. | Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.) | Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.) | Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.) | Type 7 Crypto Wallet Address and Crypto Coin |

 @LBGAML-25392 @LBGAML-19878 @TC-53005 @Regression @Drop3 
  Scenario Outline: TC004-New main party manual accounts section_1_Add, Edit and Remove Account Entries(3C)ADD
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create disclosure
    And Verify "Step 3C: Main Party Manual Accounts" section
    And Verify "+" icon is present and hint message "Add","3C"
    And "Main Party Manual Account","Main Party Manual Account Information" and "Account Name" are displayed in "Add" "3C"
    And Verify "Main Party Manual Account" section is present in "Add","3C"
    And Verify "Main Party Manual Account" section contains "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference" fields
    And Verify "Type" dropdown and verify values
    And Select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and update all values in "Add","3C"
    And Without entering any value verify "<ErrorMessage>"
    And Select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and update all values in "Add","3C"
    And Delete main party in "Add","3C"
    And Select "Type 2 FI Name, Acc. Name and Customer Ref. No." and update all values in "Add","3C"
    And Without entering any value verify "<ErrorMessage>"
    And Delete main party in "Add","3C"
    And Select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and update all values in "Add","3C"
    And Without entering any value verify "<ErrorMessage>"
    And Delete main party in "Add","3C"
    And Select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and update all values in "Add","3C"
    And Without entering any value verify "<ErrorMessage>"
    And Delete main party in "Add","3C"
    And Select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and update all values in "Add","3C"
    And Without entering any value verify "<ErrorMessage>"
    And Delete main party in "Add","3C"
    And Select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and update all values in "Add","3C"
    And Without entering any value verify "<ErrorMessage>"
    And Delete main party in "Add","3C"
    And Select "Type 7 Crypto Wallet Address and Crypto Coin" and update all values in "Add","3C"
    And Without entering any value verify "<ErrorMessage>"
    And Delete main party in "Add","3C"
    And Verify "FinancialInstitutionName2" field accepts maximum of 160 characters in account
    And Delete main party in "Add","3C"
    And Verify updated "FinancialInstitutionName2" value reflected in edit
    And Verify "AccountName2" field accepts maximum of 160 characters in account
    And Delete main party in "Add","3C"
    And Verify updated "AccountName2" value reflected in edit
    And Verify "AccountNumber2" field accepts maximum of 8 characters in account
    And Delete main party in "Add","3C"
    And Verify updated "AccountNumber2" value reflected in edit
    And Verify "SortCode2" field accepts maximum of 6 characters in account
    And Delete main party in "Add","3C"
    And Verify updated "SortCode2" value reflected in edit
    And Verify "BuildingSocietyRollNumber2" field accepts maximum of 18 characters in account
    And Delete main party in "Add","3C"
    And Verify updated "BuildingSocietyRollNumber2" value reflected in edit
    And Verify "IBAN2" field accepts maximum of 11 characters in account
    And Delete main party in "Add","3C"
    And Verify updated "IBAN2" value reflected in edit
    And Verify "BIC2" field accepts maximum of 11 characters in account
    And Delete main party in "Add","3C"
    And Verify updated "BIC2" value reflected in edit
    And Verify "OtherAccRef2" field accepts maximum of 50 characters in account
    And Delete main party in "Add","3C"
    And Verify updated "OtherAccRef2" value reflected in edit
    And Verify "CustomerRefNum2" field accepts maximum of 50 characters in account
    And Delete main party in "Add","3C"
    And Verify updated "CustomerRefNum2" value reflected in edit
    And Verify "Main Party Manual Account Information" section
    And Verify "Main Party Manual Account Information" section contains "Account Balance","Opened On","Account Currency","Turnover Period","Turnover Suspicion","Balance Date Time","Closed On","Credit Turnover","Debit Turnover","Foreign Payment Sent","Foreign Payment Received","" fields
    And Verify "Account Balance" field and enter "0.001" value
    And Delete main party in "Add","3C"
    And Verify "Balance Date Time" field and enter future date
    And Delete main party in "Add","3C"
    And Verify "OpenedOn" field
    And Delete main party in "Add","3C"
    And Verify "ClosedOn" field
    And Delete main party in "Add","3C"
    And Verify "AccountCurrency" field
    And Delete main party in "Add","3C"
    And Verify "CreditTurnover" field and enter "110.01" value in "3C"
    And Delete main party in "Add","3C"
    And Verify updated value reflected in "CreditTurnover" field "110.01" value in "3C"
    And Verify "DebitTurnover" field and enter "110.01" value in "3C"
    And Delete main party in "Add","3C"
    And Verify updated value reflected in "DebitTurnover" field "110.01" value in "3C"
    And Verify "TurnoverPeriod" field accepts maximum of 30 characters in "3C"
    And Delete main party in "Add","3C"
    And Verify "TurnoverSuspicion" field accepts maximum of 200 characters in "3C"
    And Delete main party in "Add","3C"
    And Verify updated value reflected in "TurnoverSuspicion" "3C"
    And Verify "ForeignPaymentSent" dropdown fields
    And Delete main party in "Add","3C"
    And Verify "ForeignPaymentReceived" dropdown fields
    And Delete main party in "Add","3C"
    And Delete all main party in "Add","3C"
    And Enter all values, "Cancel" and verify values are not stored
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    And Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate reason
And Logout
    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | ErrorMessage                                                                                                                                                 |  | Type1                                             | Type2                                           | Type3                                                               | Type4                                                                                   | Type5                                                                    | Type6                                                       | Type7                                        |
      | Personal     | UT_CUS_028%  | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | CFG-10059 - There were validation errors, see below. |  | Type 1 FI Name, Acc. Name, Acc. No. and Sort Code | Type 2 FI Name, Acc. Name and Customer Ref. No. | Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No. | Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.) | Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.) | Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.) | Type 7 Crypto Wallet Address and Crypto Coin |

 @LBGAML-25392 @LBGAML-19878 @TC-53005 @Regression @Drop3 
  Scenario Outline: TC005-New main party manual accounts section_1_ Edit (3C)
    Given User logs into NetReveal PP L2UKUser
     When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create disclosure
    When Add "Step3C" fields values
    Then Verify "Step 3C: Main Party Manual Accounts" section
    And Verify "+" icon is present and hint message "Edit","3C"
    And "Edit Main Party Manual Account","Main Party Manual Account Information" and "Account Name" are displayed in "Edit" "3C"
    And Verify "Edit Main Party Manual Account" section is present in "Edit","3C"
    And Verify "Edit Main Party Manual Account" section contains "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference" fields
    And Verify "Type" dropdown and verify values
    And Select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and update all values 
    And Clear values in "3c" section
    And Without entering any value verify "<ErrorMessage>"
    And Select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and update all values in "Add","3C"
    And Delete main party in "Edit","3C"
    And Select "Type 2 FI Name, Acc. Name and Customer Ref. No." and update all values 
    And Without entering any value verify "<ErrorMessage>"
    And Select "Type 2 FI Name, Acc. Name and Customer Ref. No." and update all values in "Add","3C"
    And Delete main party in "Edit","3C"
    And Select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and update all values 
    And Without entering any value verify "<ErrorMessage>"
    And Select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and update all values in "Add","3C"
    And Delete main party in "Edit","3C"
    And Select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and update all values 
    And Without entering any value verify "<ErrorMessage>"
    And Select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and update all values in "Add","3C"
    And Delete main party in "Edit","3C"
    And Select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and update all values 
    And Without entering any value verify "<ErrorMessage>"
    And Select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and update all values in "Add","3C"
    And Delete main party in "Edit","3C"
    And Select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and update all values 
    And Without entering any value verify "<ErrorMessage>"
    And Select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and update all values in "Add","3C"
    And Delete main party in "Edit","3C"
    And Select "Type 7 Crypto Wallet Address and Crypto Coin" and update all values 
    And Without entering any value verify "<ErrorMessage>"
    And Select "Type 7 Crypto Wallet Address and Crypto Coin" and update all values in "Add","3C"
    And Delete main party in "Edit","3C"
    And Verify "FinancialInstitutionName2" field accepts maximum of 160 characters in account
    And Delete main party in "Edit","3C"
    And Verify updated "FinancialInstitutionName2" value reflected in edit
    And Verify "AccountName2" field accepts maximum of 160 characters in account
    And Delete main party in "Edit","3C"
    And Verify updated "AccountName2" value reflected in edit
    And Verify "AccountNumber2" field accepts maximum of 8 characters in account
    And Delete main party in "Edit","3C"
    And Verify updated "AccountNumber2" value reflected in edit
    And Verify "SortCode2" field accepts maximum of 6 characters in account
    And Delete main party in "Edit","3C"
    And Verify updated "SortCode2" value reflected in edit
    And Verify "BuildingSocietyRollNumber2" field accepts maximum of 18 characters in account
    And Delete main party in "Edit","3C"
    And Verify updated "BuildingSocietyRollNumber2" value reflected in edit
    And Verify "IBAN2" field accepts maximum of 11 characters in account
    And Delete main party in "Edit","3C"
    And Verify updated "IBAN2" value reflected in edit
    And Verify "BIC2" field accepts maximum of 11 characters in account
    And Delete main party in "Edit","3C"
    And Verify updated "BIC2" value reflected in edit
    And Verify "OtherAccRef2" field accepts maximum of 50 characters in account
    And Delete main party in "Edit","3C"
    And Verify updated "OtherAccRef2" value reflected in edit
    And Verify "CustomerRefNum2" field accepts maximum of 50 characters in account
    And Delete main party in "Edit","3C"
    And Verify updated "CustomerRefNum2" value reflected in edit
    And Verify "Main Party Manual Account Information" section
    And Verify "Main Party Manual Account Information" section contains "Account Balance","Opened On","Account Currency","Turnover Period","Turnover Suspicion","Balance Date Time","Closed On","Credit Turnover","Debit Turnover","Foreign Payment Sent","Foreign Payment Received","" fields
    And Verify "Account Balance" field and enter "0.001" value
    And Delete main party in "Edit","3C"
    And Verify "Balance Date Time" field and enter future date
    And Delete main party in "Edit","3C"
    And Verify "OpenedOn" field
    And Delete main party in "Edit","3C"
    And Verify "ClosedOn" field
    And Delete main party in "Edit","3C"
    And Verify "AccountCurrency" field
    And Delete main party in "Edit","3C"
    And Verify "CreditTurnover" field and enter "110.01" value in "3C"
    And Delete main party in "Edit","3C"
    And Verify updated value reflected in "CreditTurnover" field "110.01" value in "3C"
    And Verify "DebitTurnover" field and enter "110.01" value in "3C"
    And Delete main party in "Edit","3C"
    And Verify updated value reflected in "DebitTurnover" field "110.01" value in "3C"
    And Verify "TurnoverPeriod" field accepts maximum of 30 characters in "3C"
    And Delete main party in "Edit","3C"
    And Verify "TurnoverSuspicion" field accepts maximum of 200 characters in "3C"
    And Delete main party in "Edit","3C"
    And Verify updated value reflected in "TurnoverSuspicion" "3C"
    And Verify "ForeignPaymentSent" dropdown fields
    And Delete main party in "Edit","3C"
    And Verify "ForeignPaymentReceived" dropdown fields
    And Delete main party in "Edit","3C"
    And Delete all main party in "Edit","3C"
    And Enter all values, "Cancel" and verify values are not stored
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    And Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate reason

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | ErrorMessage                                                                                                                                                 |  | Type1                                             | Type2                                           | Type3                                                               | Type4                                                                                   | Type5                                                                    | Type6                                                       | Type7                                        |
      | Personal     | UT_CUS_029%  | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | WRNDISC041 - The Type combination selected requires certain fields to be provided. Please refer to the Type field description for details of what to provide |  | Type 1 FI Name, Acc. Name, Acc. No. and Sort Code | Type 2 FI Name, Acc. Name and Customer Ref. No. | Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No. | Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.) | Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.) | Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.) | Type 7 Crypto Wallet Address and Crypto Coin |

 @LBGAML-25392-1 @LBGAML-19876 @LBGAML-23080 @TC-532128 @Regression @Drop3 
  Scenario Outline: TC006-New main party accounts section_1_Main Party Account (3A)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link accounts to case "ACC-AT-10101002","<SuccessMessage>"
    And Link accounts to case "ACC-AT-10101003","<SuccessMessage>"
    And Create disclosure
    And Verify "Step 3A: Main Party Account" section
    And Verify "+" icon is present and hint message "Add","3A"
    And "Main Party Account","Main Party Account Information" and "Account Name" are displayed in "Add" "3A"
    And Verify "Main Party Account" section is present in "Add","3A"
    And Verify "Main Party Account" section contains "Type","Account Name","Financial Institution Name","Account Number","Sort Code","Customer Reference Number","Building Society Roll Number","IBAN","BIC","Crypto Wallet Address","Crypto Coin","Other Account Reference" fields
    And Verify "Type" dropdown and verify values
    And Select "Type 1 FI Name, Acc. Name, Acc. No. and Sort Code" and update all values in "Add","3A"
    And Clear values in "3A" section
    And Without entering any value verify "<ErrorMessage>"
    And Delete main party in "Add","3A"
    And Select "Type 2 FI Name, Acc. Name and Customer Ref. No." and update all values in "Add","3A"
    And Clear values in "3A" section
    And Without entering any value verify "<ErrorMessage>"
    And Delete main party in "Add","3A"
    And Select "Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No." and update all values in "Add","3A"
    And Clear values in "3A" section
    And Without entering any value verify "<ErrorMessage>"
    And Delete main party in "Add","3A"
    And Select "Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.)" and update all values in "Add","3A"
    And Clear values in "3A" section
    And Without entering any value verify "<ErrorMessage>"
    And Delete main party in "Add","3A"
    And Select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and update all values in "Add","3A"
    And Clear values in "3A" section
    And Without entering any value verify "<ErrorMessage>"
    And Delete main party in "Add","3A"
    And Select "Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.)" and update all values in "Add","3A"
    And Clear values in "3A" section
    And Without entering any value verify "<ErrorMessage>"
    And Delete main party in "Add","3A"
    And Select "Type 7 Crypto Wallet Address and Crypto Coin" and update all values in "Add","3A"
    And Clear values in "3A" section
    And Without entering any value verify "<ErrorMessage>"
    And Delete main party in "Add","3A"
    And Verify "FinancialInstitutionName2" field accepts maximum of 160 characters in account
    And Delete main party in "Add","3A"
    And Verify updated "FinancialInstitutionName2" value reflected in edit
    And Verify "AccountName2" field accepts maximum of 160 characters in account
    And Delete main party in "Add","3A"
    And Verify updated "AccountName2" value reflected in edit
    And Verify "AccountNumber2" field accepts maximum of 8 characters in account
    And Delete main party in "Add","3A"
    And Verify updated "AccountNumber2" value reflected in edit
    And Verify "SortCode2" field accepts maximum of 6 characters in account
    And Delete main party in "Add","3A"
    And Verify updated "SortCode2" value reflected in edit
    And Verify "BuildingSocietyRollNumber2" field accepts maximum of 18 characters in account
    And Delete main party in "Add","3A"
    And Verify updated "BuildingSocietyRollNumber2" value reflected in edit
    And Verify "IBAN2" field accepts maximum of 11 characters in account
    And Delete main party in "Add","3A"
    And Verify updated "IBAN2" value reflected in edit
    And Verify "BIC2" field accepts maximum of 11 characters in account
    And Delete main party in "Add","3A"
    And Verify updated "BIC2" value reflected in edit
    And Verify "OtherAccRef2" field accepts maximum of 50 characters in account
    And Delete main party in "Add","3A"
    And Verify updated "OtherAccRef2" value reflected in edit
    And Verify "CustomerRefNum2" field accepts maximum of 50 characters in account
    And Delete main party in "Add","3A"
    And Verify updated "CustomerRefNum2" value reflected in edit
    And Verify "Main Party Account Information" section
    And Verify "Main Party Account Information" section contains "Account Balance","Opened On","Account Currency","Turnover Period","Turnover Suspicion","Balance Date Time","Closed On","Credit Turnover","Debit Turnover","Foreign Payment Sent","Foreign Payment Received","" fields
    And Verify "Account Balance" field and enter "0.001" value
    And Delete main party in "Add","3A"
    And Verify "Balance Date Time" field and enter future date
    And Delete main party in "Add","3A"
    And Verify "OpenedOn" field
    And Delete main party in "Add","3A"
    And Verify "ClosedOn" field
    And Delete main party in "Add","3A"
    And Verify "AccountCurrency" field
    And Delete main party in "Add","3A"
    And verify "CreditTurnover" field and enter "110.001" value "3A"
    And Delete main party in "Add","3A"
    And verify "DebitTurnover" field and enter "0.001" value "3A"
    And Delete main party in "Add","3A"
    And Verify "TurnoverPeriod" field accepts maximum of 30 characters in "3A"
    And Delete main party in "Add","3A"
    And Verify "TurnoverSuspicion" field accepts maximum of 200 characters in "3A"
    And Delete main party in "Add","3A"
    And Verify updated value reflected in "TurnoverSuspicion" "3A"
    And Verify "ForeignPaymentSent" dropdown fields
    And Delete main party in "Add","3A"
    And Verify "ForeignPaymentReceived" dropdown fields
    And Delete main party in "Add","3A"
    And Delete all main party in "Add","3A"
    And Enter all values, "Cancel" and verify values are not stored
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    And Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate reason

    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | ErrorMessage                                                                                                                                                 |  | Type1                                             | Type2                                           | Type3                                                               | Type4                                                                                   | Type5                                                                    | Type6                                                       | Type7                                        |
      | Personal     | UT_CUS_018%  | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | WRNDISC041 - The Type combination selected requires certain fields to be provided. Please refer to the Type field description for details of what to provide |  | Type 1 FI Name, Acc. Name, Acc. No. and Sort Code | Type 2 FI Name, Acc. Name and Customer Ref. No. | Type 3 FI Name, Acc. Name, Acc. No., Sort Code and Customer Ref No. | Type 4 FI Name, Acc. Name, Building Soc. Roll No., Sort Code (opt.) and Acc. No. (opt.) | Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.) | Type 6 Other Acc. Ref., FI Name (opt.) and Acc. Name (opt.) | Type 7 Crypto Wallet Address and Crypto Coin |

   @LBGAML-25394 @LBGAML-19244 @TC-531879 @Regression @Drop3 
  Scenario Outline: TC007- RTF to include new section for Defence values_1_DAML
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    Then Select "DAML" and "PoCA2002" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate defence request details "DAML"
    And Verify new "Criminal/Terrorist Properties" subsection is present
    And Verify "Help" button is present and verify "Hint"
    And Verify "Add item" button is present
    And Verify "PropertyDescription","PropertyValue","PropertyCurrency" and "LocationType" mandatory fields are present
    And Select "Address" in location type dropdown and verify enabled fields
    And Update "<AddressLines1>","<AddressLines1>","<Country>" and "<ZipPostalcode>" mandatory fields
    And Verify address updated values reflected in criminal / terrorist property
    And Select "Account" in location type dropdown and verify enabled fields
    And Update all values and verify updated values are reflected tree view
    And Select "Description" in location type dropdown and verify enabled fields
    And Update all mandatory fields for description
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
   And Logout
    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   |

   @LBGAML-25394 @LBGAML-19244 @TC-531879 @Regression @Drop3 
  Scenario Outline: TC008- RTF to include new section for Defence values_2_DATF
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    Then Select "DATF" and "TerrorismAct2000" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate defence request details "DATF"
    And Verify new "Criminal/Terrorist Properties" subsection is present
    And Verify "Help" button is present and verify "Hint"
    And Verify "Add item" button is present
    And Verify "PropertyDescription","PropertyValue","PropertyCurrency" and "LocationType" mandatory fields are present
    And Select "Address" in location type dropdown and verify enabled fields
    And Update "<AddressLines1>","<AddressLines1>","<Country>" and "<ZipPostalcode>" mandatory fields
    And Verify address updated values reflected in criminal / terrorist property
    And Select "Account" in location type dropdown and verify enabled fields
    And Update all values and verify updated values are reflected tree view
    And Select "Description" in location type dropdown and verify enabled fields
    And Update all mandatory fields for description
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    And Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
 And Logout
    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   |

   @LBGAML-25394 @LBGAML-19244 @TC-531879 @Regression @Drop3 
  Scenario Outline: TC009- RTF to include new section for Defence values_3_Threshold Variation
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    Then Select "Threshold Variation" and "TerrorismAct2000" in request defence dropdown and verify defence request details hyperlink is present or not
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
 And Logout
    Examples: 
      | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent | Country |
      | Personal     | U%           | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         | India   |

  @LBGAML-25394  @LBGAML-21013 @TC-531739  @Drop3-1 @rerun
  Scenario Outline: TC010- Create API RTF Template_4a_18252(Alias - Customer)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data 
    And Verify "<CustomerName1"> as "Alias" and "<CustomerName2>" as "Unknown"
    And Navigate to my work -> my cases -> create case
    Then Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link customer to case "<CustomerID>","<CustomerType>"
    And Link customer to case "<CustomerName1>","<CustomerType1>"
    And Link customer to case "<CustomerName2>","<CustomerType>"
    And Delete existing data after link
    And Create disclosure
    Then Verify "Related to Main As" field is not present in disclosure
    And Verify "Alias of the Main Subject" field is present in disclosure
    And Verify "Alias of the Main Subject" field is present and selected as "<yes>" in disclosure
    And Verify "Alias of the Main Subject" field is present and selected as "<No>" in disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
        And Validate subject details for other customer "<CustomerType>"
        And Validate subject details for other customer "<CustomerType>"
    And Validate address details
    And Validate other information
    And Mass validate subject
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Download attached file and verify
    And Verify updated values in disclosure are not reflected in customer summary
And Logout
    Examples: 
      | CustomerName | CustomerID       | CustomerType | CustomerName2  | CustomerName1  | CustomerType1 | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Test 1       | CUST-CT-10101001 | Non-Personal | UT_CUS_189_REF | UT_CUS_001_REF | Personal      | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

   @LBGAML-25394-1 @LBGAML-21013 @TC-531739  @Drop3 @rerun
  Scenario Outline: TC011- Create API RTF Template_4b_18252(Alias - Associated Party)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<AssociatedPartyName>","<AssociatedPartyType>"
    And Verify "<AssociatedPartyName1"> as "Alias" and "<AssociatedPartyName2>" as "Unknown"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link associated party to case "<AssociatedPartyName>","<AssociatedPartyType>"
    And Link associated party to case "<AssociatedPartyName1>","<AssociatedPartyType1>"
    And Link associated party to case "<AssociatedPartyName2>","<AssociatedPartyType>"
    And Delete existing data after link
    And Create disclosure
    Then Verify "Related to Main As" field is not present in disclosure
    And Verify "Alias of the Main Subject" field is present in disclosure
    And Verify "Alias of the Main Subject" field is present and selected as "<yes>" in disclosure
    And Verify "Alias of the Main Subject" field is present and selected as "<No>" in disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<AssociatedPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
        And Validate subject details for other customer "<AssociatedPartyType>"
        And Validate subject details for other customer "<AssociatedPartyType1>"
    And Validate address details
    And Validate other information
    When Validate reporting details "<>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Download attached file and verify
    And Verify updated values in disclosure are not reflected in associated party summary "<AssociatedPartyName1>","<AssociatedPartyName2>"
And Logout
    Examples: 
      | CASE_NAME | AssociatedPartyName | AssociatedPartyName1 | AssociatedPartyName2 | AssociatedPartyType | AssociatedPartyType1 | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Test      | AutomationTest3     | ABC                  | Bob Brown            | Personal            | Corporate            | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

   @LBGAML-25394 @LBGAML-21013 @TC-531739  @Drop3-1 @rerun
  Scenario Outline: TC012 - Create API RTF Template_4c_18252(Alias - Counterparties)
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> counterparties
    And Search by counterparty ID "<CounterPartyName>"
    And Verify "<CounterPartyName1"> as "Alias" and "<CounterPartyName2>" as "Unknown"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link counterparty to case "<CounterPartyName>"
    And Link counterparty to case "<CounterPartyName1>"
    And Link counterparty to case "<CounterPartyName2>"
    And Delete existing data after link
    And Create disclosure
    Then Verify "Related to Main As" field is not present in disclosure
    And Verify "Alias of the Main Subject" field is present in disclosure for counterparties
    And Verify "Alias of the Main Subject" field is present and selected as "<No>" in disclosure
    And Verify "Alias of the Main Subject" field is present and selected as "<No>" in disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CounterPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate subject details for other customer "<CounterPartyType1>"
        And Validate subject details for other customer "<CounterPartyType>"
    And Validate address details
    And Validate other information
   And Mass validate subject
    When Validate reporting details "<>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Download attached file and verify
    And Verify updated values in disclosure are not reflected in counterparty summary
And Logout
    Examples: 
      | CounterPartyName | CounterPartyType |CounterPartyType1| CounterPartyName2  | CounterPartyName1 | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Akamaihd         | Non-Personal     |Personal| Bradley Williamson | Crutop            | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  @LBGAML-19881  @LBGAML-25396 @Regression @Drop3 
  Scenario Outline: TC013 -_Logic to bring in main party accounts and main party transactions to the disclosure_3_New main party accounts section_Calculate turnover details to accounts.
    Given User logs into NetReveal PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link accounts to case "ACC-AT-10101050","<SuccessMessage>"
    And Create disclosure
    And Verify "Step 3A: Main Party Account" section
    And Verify "Step 3A: Main Party Account" section tree view is displayed
    And Verify "Awaiting Turnover Calculation" field value equals "No"
    And Verify "Awaiting Turnover Calculation" field value equals "Yes"
    And Verify values are updated "Turnover Period","Credit Turnover","Debit Turnover"
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CounterPartyType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate other information
    When Validate reporting details "<Bank_Sort_Code>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Get disclosure ID
    When Navigate to group work -> all disclosures
    And Select disclosure "DisclosureID"
    And Open case
    #And verify AuditLog "Calculate Turnover" action is present

    Examples: 
      | CASE_NAME | CaseType       | ORGANIZATION_UNIT | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Test      | AML-Manual SAR | United Kingdom    | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  @LBGAML-19881  @LBGAML-25396 @Regression @Drop3  @LBGAML-23674 @LBGAML-25396 
  Scenario Outline: TC014 -Logic to bring in main party accounts and main party transactions to the disclosure_1_2 Accounts 2 customer not shared between each other_Disclosure on Main Account Subject
    Given User logs into NetReveal PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link accounts to case "<AccountId>","<SuccessMessage>"
    And Link accounts to case "<AccountId1>","<SuccessMessage>"
    And Create disclosure
    And Verify "Step 3A: Main Party Account" section
    And Verify "Step 3A: Main Party Account" section tree view is displayed

    Examples: 
     |AccountId| AccountId1| CASE_NAME | CaseType       | ORGANIZATION_UNIT | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
     |ACC-AT-10101002|ACC-AT-10101003 | Test      | AML-Manual SAR | United Kingdom    | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  @LBGAML-19881  @LBGAML-25396 @Regression @Drop3 
  Scenario Outline: TC015 -Logic to bring in main party accounts and main party transactions to the disclosure_1_Account 2 customer_Disclosure on Secondary Account Subject
    Given User logs into NetReveal PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link customer to case "CUST-CT-10101050","<SuccessMessage>"
    And Link accounts to case "ACC-AT-10101001","<SuccessMessage>"
    And Create disclosure
    And Verify "Step 3A: Main Party Account" section
    And Verify "Step 3A: Main Party Account" section tree view is displayed

    Examples: 
      | CASE_NAME | CaseType       | ORGANIZATION_UNIT | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Test      | AML-Manual SAR | United Kingdom    | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  @LBGAML-25394  @LBGAML-19880 @TC-53005 @Regression @Drop3 
  Scenario Outline: TC016-Two new sections within RTF for accounts and transactions reflective of the new fields that need to be in_2_Step3C_Manual Account
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Create disclosure
    And Verify "Step 3C: Main Party Manual Accounts" section
    And Verify "+" icon is present and hint message "Add","3C"
    And "Main Party Manual Account","Main Party Manual Account Information" and "Account Name" are displayed in "Add" "3C"
    And Verify "Main Party Manual Account" section is present in "Add","3C"
    And Add 7 data entries in "3C" section
    And Delete "3C" section
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate subject details for other customer "<CustomerType>"
    And Validate address details
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Download attached file and verify

    Examples: 
      | CustomerType | CustomerName | CASE_NAME | CaseType       | ORGANIZATION_UNIT | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code | CustomerID  |
      | Personal     | UT_CUS_018%  | Test      | AML-Manual SAR | United Kingdom    | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 | UT_CUS_008% |

   @LBGAML-25394 @LBGAML-19880 @Regression @Drop3 
  Scenario Outline: TC017-Two new sections within RTF for accounts and transactions reflective of the new fields that need to be in_1_Step3D_Manual Transaction
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Create disclosure
    And Verify "Step 3D: Main Party Manual Transaction" section
    And Verify "+" icon is present and hint message "Add","3D"
    And Add 7 data entries in "3D" section
    And Delete "3D" section
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate subject details for other customer "<CustomerType>"
    And Validate address details
    And Validate other information
    When Validate reporting details "<>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Download attached file and verify

    Examples: 
      | CustomerType | CustomerName | CustomerID  | CASE_NAME | CaseType       | ORGANIZATION_UNIT | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | Personal     | UT_CUS_019%  | UT_CUS_029% | Test      | AML-Manual SAR | United Kingdom    | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  @LBGAML-19258 @LBGAML-23077 @LBGAML-23065 @LBGAML-25605  @LBGAML-25604 @Regression @Drop3 @Reg2 @test
  Scenario Outline: TC018- Ability to add information to 'Identity' on subject summary screen and pull through to disclosure- Customer- Personal_1
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Verify nationality field is not present in ""
    And Verify nationality field is present in "Official ID Card"
    And Verify "Nationality" field is mandatory
    And Verify "InformationValue" accepts maximum of 50 characters
    And "AddOtherItemStandard" in other standard and select "<OfficialIDCard>","111111"
    And Verify updated value reflected in edit "Official ID Card"
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName2>","<CustomerType>"
    And Delete existing data
    And "AddOtherItemStandard" in other standard and select "<OfficialIDCard>","111111"
    And Verify nationality field is not present in ""
    And Verify nationality field is present in "Official ID Card"
    And Verify "Nationality" field is mandatory
    And Verify "InformationValue" accepts maximum of 50 characters
    And Verify updated value reflected in edit "Official ID Card"
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Link customer to case "<CustomerName2>","<SuccessMessage>"
    And Create disclosure
    And Verify updated value reflected in disclosure "Official ID Card"
    And Verify "Nationality" field is not null
    And Verify "Further Information" field accepts maximum of 200 characters in official ID card
    When Update "Official ID Card" information values in disclosure
    And Verify updated value not reflected in edit other information item "Official ID Card"
    And Verify edit other information item updated value not reflected in disclosure "Official ID Card"
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
   And Logout
    Examples: 
      | CountryOfIssue1 | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName | CustomerType | CustomerName2 | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_013%  | Personal     | UT_CUS_014%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_200%  | Non-Personal | UT_CUS_201%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  @LBGAML-19258 @LBGAML-23065  @LBGAML-25604 @Regression @Drop3 @Reg2 
  Scenario Outline: TC019- Ability to add information to 'Identity' on subject summary screen and pull through to disclosure- Customer- Personal_1
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Verify nationality field is not present in ""
    And Verify nationality field is present in "Official ID Card"
    And Verify "Nationality" field is mandatory
    And Verify "InformationValue" accepts maximum of 50 characters
    And "AddOtherItemStandard" in other standard and select "<OfficialIDCard>","111111"
    And Verify updated value reflected in edit "Official ID Card"
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And "AddOtherItemStandard" in other standard and select "<OfficialIDCard>","111111"
    And Verify nationality field is not present in ""
    And Verify nationality field is present in "Official ID Card"
    And Verify "Nationality" field is mandatory
    And Verify "InformationValue" accepts maximum of 50 characters
    And Verify updated value reflected in edit "Official ID Card"
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    When Link associated party to new case "<CaseType>","<Consent>"
    And Link associated party to case "<CustomerName2>","<CustomerType>"
    And Create disclosure
    And Verify updated value reflected in disclosure "Official ID Card"
    And Verify "Nationality" field is not null
    And Verify "Further Information" field accepts maximum of 200 characters in official ID card
    When Update "Official ID Card" information values in disclosure
    And Verify updated value not reflected in edit other information item "Official ID Card"
    And Verify edit other information item updated value not reflected in disclosure "Official ID Card"
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
   And Logout
    Examples: 
      | CountryOfIssue1 | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName     | CustomerType | CustomerName2    | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | AutomationTest1  | Personal     | AutomationTest2  |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | DK              | CA             | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | automationtest21 | Corporate    | automationtest22 |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  #----------------------------------------------- Drop4------------------------------------------------------------------------------------
  #----------------------->Author Prasanth  BAE
  @LBGAML-20104 @Drop4
  Scenario: TC001-NCA Workflow and Process Permissions_1_Non Admin Users
    Given User logs into NetReveal PP L1UKUser
    Then Verify disclosures: resend NCA file is not present in group work menu
    When Logout
    Given User logs into NetReveal PP L2UKUser
    Then Verify disclosures: resend NCA file is not present in group work menu
    When Logout
    Given User logs into NetReveal PP Consent L2UKUser
    Then Verify disclosures: resend NCA file is not present in group work menu
    When Logout
    Given User logs into NetReveal CBL1User
    Then Verify disclosures: resend NCA file is not present in group work menu
    When Logout
    Given User logs into NetReveal CBL2User
    Then Verify disclosures: resend NCA file is not present in group work menu
    When Logout
    Given User logs into NetReveal PP TechOpsManagerUKUser
    Then Verify disclosures: resend NCA file is not present in group work menu
    When Logout
    Given User logs into NetReveal PP SupervisorUKUser
    Then Verify disclosures: resend NCA file is not present in group work menu
    When Logout
    Given User logs into NetReveal PP QACheckUKUser
    Then Verify disclosures: resend NCA file is not present in group work menu
    When Logout
    Given User logs into NetReveal PP TeamMangerUKUsername
    Then Verify disclosures: resend NCA file is not present in group work menu

  #----------------------->Author Prasanth  BAE
   @LBGAML-25390 @LBGAML-19253 @Drop4
  Scenario Outline: TC002 - Exclude http(s)://, ftp(s):// or file:// at subject detail screen and when submitting a disclosure for Personal/Non-personal  Customer
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify error message for incorrect information type "<InformationType>" and value "<Value>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value1>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value2>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value3>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value4>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value5>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value6>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value7>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value8>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value9>" in other item (standard) popup
    And Verify maximum length of information value field is 100
    When Add information type "<InformationType>" and value "<Value10>"
    Then Edit value "<Value>" and verify error message
    Then Edit value "<Value1>" and verify error message
    Then Edit value "<Value2>" and verify error message
    Then Edit value "<Value3>" and verify error message
    Then Edit value "<Value4>" and verify error message
    Then Edit value "<Value5>" and verify error message
    Then Edit value "<Value6>" and verify error message
    Then Edit value "<Value7>" and verify error message
    Then Edit value "<Value8>" and verify error message
    Then Edit value "<Value9>" and verify error message
    And Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    Then Verify website address link is present under other information
    And Verify information value is auto-populated
    And Edit information "<Value>" and verify error message in disclosure
    And Edit information "<Value1>" and verify error message in disclosure
    And Edit information "<Value2>" and verify error message in disclosure
    And Edit information "<Value3>" and verify error message in disclosure
    And Edit information "<Value4>" and verify error message in disclosure
    And Edit information "<Value5>" and verify error message in disclosure
    And Edit information "<Value6>" and verify error message in disclosure
    And Edit information "<Value7>" and verify error message in disclosure
    And Edit information "<Value8>" and verify error message in disclosure
    And Edit information "<Value9>" and verify error message in disclosure
    And Verify max length of information value is 100 in disclosure
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
   And Logout
    Examples: 
      | Value10          | Value9  | Value8  | Value7 | Value6 | Value5  | Value4  | Value3  | Value2  | Value1   | Value    | RequestDefence | KnownLEAInterest | LEAInterestLocation | Consent | CustomerName    | CustomerType | InformationType | CaseType   | CASE_DESCRIPTION            | Bank_Sort_Code | SuccessMessage                         |
      | www.web987.co.uk | FILE:// | file:// | ftp:// | FTP:// | ftps:// | FTPS:// | http:// | HTTP:// | https:// | HTTPS:// |                | No               |                     |         | UT_CUS_007_NAME | Personal     | Website Address | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. |
      | www.web987.co.uk | FILE:// | file:// | ftp:// | FTP:// | ftps:// | FTPS:// | http:// | HTTP:// | https:// | HTTPS:// |                | No               |                     |         | UT_CUS_195_NAME | Non-Personal | Website Address | Manual SAR | Automation Case Discription |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
   @LBGAML-25390 @LBGAML-19253 @Drop4
  Scenario Outline: TC003 - Exclude http(s)://, ftp(s):// or file:// at subject detail screen and when submitting a disclosure for Personal/Corporate Associated Party
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify error message for incorrect information type "<InformationType>" and value "<Value>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value1>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value2>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value3>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value4>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value5>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value6>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value7>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value8>" in other item (standard) popup
    And Verify error message for incorrect information type "<InformationType>" and value "<Value9>" in other item (standard) popup
    And Verify maximum length of information value field is 100
    When Add information type "<InformationType>" and value "<Value10>"
    Then Edit value "<Value>" and verify error message
    Then Edit value "<Value1>" and verify error message
    Then Edit value "<Value2>" and verify error message
    Then Edit value "<Value3>" and verify error message
    Then Edit value "<Value4>" and verify error message
    Then Edit value "<Value5>" and verify error message
    Then Edit value "<Value6>" and verify error message
    Then Edit value "<Value7>" and verify error message
    Then Edit value "<Value8>" and verify error message
    Then Edit value "<Value9>" and verify error message
    When Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    Then Verify website address link is present under other information
    And Verify information value is auto-populated
    And Edit information "<Value>" and verify error message in disclosure
    And Edit information "<Value1>" and verify error message in disclosure
    And Edit information "<Value2>" and verify error message in disclosure
    And Edit information "<Value3>" and verify error message in disclosure
    And Edit information "<Value4>" and verify error message in disclosure
    And Edit information "<Value5>" and verify error message in disclosure
    And Edit information "<Value6>" and verify error message in disclosure
    And Edit information "<Value7>" and verify error message in disclosure
    And Edit information "<Value8>" and verify error message in disclosure
    And Edit information "<Value9>" and verify error message in disclosure
    And Verify max length of information value is 100 in disclosure
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Examples: 
      | Value10          | Value9  | Value8  | Value7 | Value6 | Value5  | Value4  | Value3  | Value2  | Value1   | Value    | RequestDefence | KnownLEAInterest | LEAInterestLocation | Consent | CustomerName     | CustomerType | InformationType | CaseType   | Bank_Sort_Code | SuccessMessage                         |
      | www.web987.co.uk | FILE:// | file:// | ftp:// | FTP:// | ftps:// | FTPS:// | http:// | HTTP:// | https:// | HTTPS:// |                | No               |                     |         | AutomationTest3  | Personal     | Website Address | Manual SAR |         111111 | CFG-20009 - Workflow action completed. |
      | www.web987.co.uk | FILE:// | file:// | ftp:// | FTP:// | ftps:// | FTPS:// | http:// | HTTP:// | https:// | HTTPS:// |                | No               |                     |         | automationtest21 | Corporate    | Website Address | Manual SAR |         111111 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
   @LBGAML-25390 @LBGAML-21651 @Drop4
  Scenario Outline: TC004-Email addresses to be validated to ensure in correct format-Personal/Non-Personal Customer
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify fields present in add email address popup
    And Verify error message for invalid "<Email>"
    And Verify error message for invalid "<Email1>"
    And Verify mandatory field in Email address popup
    When Add email "<Email2>" address
    Then Verify email "<Email2>" is present in edit email address
    When Edit email address "<Email3>"
    Then Verify email is present in tree view "<Email3>"
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    Then Verify email field is auto-populated in other information
    And Verify error message for invalid "<Email>" in disclosure
    And Verify error message for invalid "<Email1>" in disclosure
    Then Edit "<Email2>" in disclosure and verify
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
And Logout
    Examples: 
      | Email3               | Email2         | Email1                     | Email    | CustomerName    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | automation@gmail.com | Test@gmail.com | test@bae.com,test1@bae.com | Test.com | UT_CUS_005_NAME | Personal     |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | automation@gmail.com | Test@gmail.com | test@bae.com,test1@bae.com | Test.com | UT_CUS_195_NAME | Non-Personal |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25390  @LBGAML-21651 @Drop4
  Scenario Outline: TC005-Email addresses to be validated to ensure in correct format-Personal/Corporate Associated Parties
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify fields present in add email address popup
    And Verify error message for invalid "<Email>"
    And Verify error message for invalid "<Email1>"
    And Verify mandatory field in Email address popup
    When Add email "<Email2>" address
    Then Verify email "<Email2>" is present in edit email address
    When Edit email address "<Email3>"
    Then Verify email is present in tree view "<Email3>"
    When Link associated party to new case "<CaseType>","<Consent>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    Then Verify email field is auto-populated in other information
    And Verify error message for invalid "<Email>" in disclosure
    And Verify error message for invalid "<Email1>" in disclosure
    Then Edit "<Email2>" in disclosure and verify
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
And Logout
    Examples: 
      | Email3               | Email2         | Email1                     | Email    | CustomerName     | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | automation@gmail.com | Test@gmail.com | test@bae.com,test1@bae.com | Test.com | AutomationTest1  | Personal     |                | No               |                     | Manual SAR |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | automation@gmail.com | Test@gmail.com | test@bae.com,test1@bae.com | Test.com | automationtest21 | Corporate    |                | No               |                     | Manual SAR |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  #----------------------->Author Prasanth  BAE
 @LBGAML-25351 @LBGAML-20567 @Drop4
  Scenario Outline: TC006-Email addresses to be validated to ensure in correct format-Personal/Non-Personal Customer
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify national insurance number is mandatory
    And Verify error message for invalid value "<NIN>"
    And Verify error message for invalid value "<NIN1>"
    And Add "<InformationType>" and "<NIN2>", click cancel and verify value is not saved
    When Add information type "<InformationType>" and value "<NIN2>"
    Then Verify "<NIN2>" is present in NIN tree view
    And Verify "<NIN2>" is present in edit NIN
    When Update invalid "<NIN>" and verify error message
    And Update invalid "<NIN1>" and verify error message
    And Update valid "<NIN3>"
    And Verify "<NIN3>" is present in NIN tree view
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    Then Verify NIN is auto-populated in other information and update "<NIN2>"
    And Verify error message for invalid NIN "<NIN>" in disclosure
    And Verify error message for invalid NIN "<NIN1>" in disclosure
    And Verify updated NIN in disclosure is not reflected in customer page "<NIN4>","<Party>"
    And Verify updated NIN in customer summary is not reflected in disclosure
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | NIN4      | NIN3      | NIN2      | NIN1      | NIN          | CustomerName    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | AA123456T | QQ654321A | QQ123456A | qq123456A | QQ1233244AAA | UT_CUS_006_NAME | Personal     |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25351 @LBGAML-20567 @Drop4
  Scenario Outline: TC007-Email addresses to be validated to ensure in correct format-Personal/Non-Personal Customer
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify national insurance number is mandatory
    And Verify error message for invalid value "<NIN>"
    And Verify error message for invalid value "<NIN1>"
    And Add "<InformationType>" and "<NIN2>", click cancel and verify value is not saved
    When Add information type "<InformationType>" and value "<NIN2>"
    Then Verify "<NIN2>" is present in NIN tree view
    And Verify "<NIN2>" is present in edit NIN
    When Update invalid "<NIN>" and verify error message
    And Update invalid "<NIN1>" and verify error message
    And Update valid "<NIN3>"
    And Verify "<NIN3>" is present in NIN tree view
    When Link associated party to new case "<CaseType>","<Consent>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    Then Verify NIN is auto-populated in other information and update "<NIN2>"
    And Verify error message for invalid NIN "<NIN>" in disclosure
    And Verify error message for invalid NIN "<NIN1>" in disclosure
    And Verify updated NIN in disclosure is not reflected in customer page "<NIN4>","<Party>"
    And Verify updated NIN in customer summary is not reflected in disclosure
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | NIN4      | NIN3      | NIN2      | NIN1      | NIN          | CustomerName    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | Consent | SuccessMessage                         | Bank_Sort_Code | Party |
      | AA123456T | QQ654321A | QQ123456A | qq123456A | QQ1233244AAA | AutomationTest2 | Personal     |                | No               |                     | Manual SAR |         | CFG-20009 - Workflow action completed. |         111111 |       |

  #----------------------->Author Prasanth  BAE
  @LGAML-25351 @LBGAML-20463 @Drop4
  Scenario Outline: TC008-NCA Addresses need to have mandatory fields Personal/Non-Personal Customer
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in address popup
    And Verify address line 1 is mandatory
    And Verify address line 2 is mandatory
    And Verify zip / postal code is mandatory
    And Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>","<Type>" and cancel
    When Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>" and "<Type>"
    Then Verify address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>","<Type>" and values "Yes","No" and "Unknown" present in current address dropdown
    And Verify mandatory fields in edit screen
    And Verify address line 1 is mandatory in edit screen
    And Verify address line 2 is mandatory in edit screen
    And Verify zip / postal code is mandatory in edit screen
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create disclosure
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify values are auto-populated and verify error message for mandatory fields
    When Update "<AddressLine1_1>","<AddressLine2_1>","<Zip1>" in disclosure
    Then Verify updated address in disclosure is not reflected in customer screen "<AddressLine1_2>","<AddressLine2_2>","<Zip2>","<Party>"
    And Verify updated address in customer screen is not reflected in disclosure
    And Verify address fields are null in reporting details
    When Validate reporting source "<Bank_Sort_Code>"
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | Zip2   | AddressLine2_2 | AddressLine1_2 | Zip1   | AddressLine2_1 | Zip    | AddressLine2 | CustomerName    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CurrentAddress | AddressLine1 | Type | AddressLine1_1 | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | 100100 | pqrst          |            999 | 654321 | xyz            | 123456 | abcd         | UT_CUS_004_NAME | Personal     |                | No               |                     | No             |          123 | Home |            333 | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | 100100 | pqrst          |            999 | 654321 | xyz            | 123456 | abcd         | UT_CUS_199_NAME | Non-Personal |                | No               |                     | No             |          123 | Home |            333 | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  #----------------------->Author Prasanth  BAE
  @LBGAML-20463 @Drop4
  Scenario Outline: TC009-IP address field to be pulled through to the disclosure for Personal/Non-Personal Customer
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    Then Verify mandatory fields in address popup
    And Verify address line 1 is mandatory
    And Verify address line 2 is mandatory
    And Verify zip / postal code is mandatory
    And Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>","<Type>" and cancel
    When Add address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>" and "<Type>"
    Then Verify address details "<CurrentAddress>","<AddressLine1>","<AddressLine2>","<Zip>","<Type>" and values "Yes","No" and "Unknown" present in current address dropdown
    And Verify mandatory fields in edit screen
    And Verify address line 1 is mandatory in edit screen
    And Verify address line 2 is mandatory in edit screen
    And Verify zip / postal code is mandatory in edit screen
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create disclosure
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    Then Verify values are auto-populated and verify error message for mandatory fields
    When Update "<AddressLine1_1>","<AddressLine2_1>","<Zip1>" in disclosure
    Then Verify updated address in disclosure is not reflected in customer screen "<AddressLine1_2>","<AddressLine2_2>","<Zip2>","<Party>"
    And Verify updated address in customer screen is not reflected in disclosure
    And Verify address fields are null in reporting details
    When Validate reporting source "<Bank_Sort_Code>"
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | Zip2   | AddressLine2_2 | AddressLine1_2 | Zip1   | AddressLine2_1 | Zip    | AddressLine2 | CustomerName    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CurrentAddress | AddressLine1 | Type | AddressLine1_1 | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    |
      | 100100 | pqrst          |            999 | 654321 | xyz            | 123456 | abcd         | UT_CUS_004_NAME | Personal     |                | No               |                     | No             |          123 | Home |            333 | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |
      | 100100 | pqrst          |            999 | 654321 | xyz            | 123456 | abcd         | UT_CUS_199_NAME | Non-Personal |                | No               |                     | No             |          123 | Home |            333 | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer |

  # //Drop 4 Muthu Tickets
  #----------------------->Author Muthu BAE
   @LBGAML-25390 @LBGAML-19883 @Drop4 
  Scenario Outline: TC010-Restrict the number of accounts that can be added to a disclosure to 50_1_L2_Approve
    Given User logs into NetReveal PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link accounts to case "<AccountNumber>","<SuccessMessage>"
    And Link accounts to case "<AccountNumber1>","<SuccessMessage>"
    And Link accounts to case "<AccountNumber2>","<SuccessMessage>"
    And Delete existing data after link
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate subject details for other customer "<CustomerType>"
    And Validate address details
    And Validate other information
    And Validate reporting details ""
    And Validate reason
    And Add 50 values in "ManualAccounts" section
    Then Process disclosure and verify error message "<Message>"
    And Delete 2 values in section "ManualAccounts","Approve"
    Then Process disclosure and verify error message "<Message>"
    And Delete 5 values in section "ManualAccounts","Approve"
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
   And Logout
    Examples: 
      | AccountNumber   | AccountNumber1  | AccountNumber2  | CustomerName     | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code | Message                                                                                                                                                                                                                              |
      | ACC-AT-10101050 | ACC-AT-10101004 | ACC-AT-10101001 | CUST-CT-10101001 | Non-Personal | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 | There are currently more than the allowable 50 Main Party Accounts linked to this Disclosure. Please review all Main Party Accounts added in Step 3A and Step 3C and ensure only the 50 most relevant to the suspicion are included. |

  #----------------------->Author Muthu BAE
   @LBGAML-25390 @LBGAML-19883  @Drop4 
  Scenario Outline: TC011-Restrict the number of accounts that can be added to a disclosure to 50_2_L1_Send For Approval
    Given User logs into NetReveal PP L1UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link accounts to case "<Account>","<SuccessMessage>"
    And Link accounts to case "<Account1>","<SuccessMessage>"
    And Link accounts to case "<Account2>","<SuccessMessage>"
    And Delete existing data after link
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate subject details for other customer "<CustomerType>"
    And Validate address details
    And Validate other information
    And Validate reporting details ""
    And Validate reason
    And Add 50 values in "ManualAccounts" section
    Then Process disclosure and verify error message "<Message>"
    And Delete 3 values in section "ManualAccounts","SendForApproval"
    Then Process disclosure and verify error message "<Message>"
    And Delete 2 values in section "ManualAccounts","SendForApproval"
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
     And Logout
    Examples: 
      | Account         | Account1        | Account2        | CustomerName     | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code | Message                                                                                                                                                                                                                              |
      | ACC-AT-10101050 | ACC-AT-10101004 | ACC-AT-10101001 | CUST-CT-10101001 | Non-Personal | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 | There are currently more than the allowable 50 Main Party Accounts linked to this Disclosure. Please review all Main Party Accounts added in Step 3A and Step 3C and ensure only the 50 most relevant to the suspicion are included. |

  #----------------------->Author Muthu BAE
   @LBGAML-25390-0 @LBGAML-19884  @Drop4 
  Scenario Outline: TC012-Restrict the number of transactions that can be added to a disclosure to 50_1_L2_Approve
    Given User logs into NetReveal PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When Link transactions to case using customer name "<CustomerName>","<SuccessMessage>"
    And Select 52 Transaction In Listview and Link to Current"case"
    And Unlink counterparty
    When Create disclosure
    And Edit additional subject
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate 53 MainPartyTransaction
    And Validate other information
    And Validate reporting details ""
    And Validate reason
    Then Process disclosure and verify error message "<Message>"
    And Delete 5 values in section "3BTransaction","Approve"
    And Add 5 values in "ManualTransaction" section
    Then Process disclosure and verify error message "<Message>"
    And Delete 10 values in section "3BTransaction","Approve"
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
 And Logout
    Examples: 
      | CustomerName    | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code | Message                                                                                                                                                                                                                                      |
      | UT_CUS_020_NAME | Personal     | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 | There are currently more than the allowable 50 Main Party Transactions linked to this Disclosure. Please review all Main Party Transactions added in Step 3B and Step 3D and ensure only the 50 most relevant to the suspicion are included. |

  #----------------------->Author Muthu BAE
   @LBGAML-25390-0 @LBGAML-19884  @Drop4 
  Scenario Outline: TC013-Restrict the number of transactions that can be added to a disclosure to 50_L1_Send For Approval
    Given User logs into NetReveal PP L1UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When Link transactions to case using customer name "<CustomerName>","<SuccessMessage>"
    And Select 52 Transaction In Listview and Link to Current"case"
    And Unlink counterparty
    When Create disclosure
    And Edit additional subject
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate 53 MainPartyTransaction
    And Validate other information
    And Validate reporting details ""
    And Validate reason
    Then Process disclosure and verify error message "<Message>"
    And Delete 5 values in section "3BTransaction","SendForApproval"
    And Add 5 values in "ManualTransaction" section
    Then Process disclosure and verify error message "<Message>"
    And Delete 10 values in section "3BTransaction","SendForApproval"
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
And Logout
    Examples: 
      | CustomerName    | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code | Message                                                                                                                                                                                                                                      |
      | UT_CUS_020_NAME | Personal     | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 | There are currently more than the allowable 50 Main Party Transactions linked to this Disclosure. Please review all Main Party Transactions added in Step 3B and Step 3D and ensure only the 50 most relevant to the suspicion are included. |

  #----------------------->Author Muthu BAE
  @LBGAML-22159  @Drop4
  Scenario Outline: TC014-LBGAML-19881_Logic to bring in main party accounts and main party transactions to the disclosure_3_2 Accounts 2 customer not shared between each other_CB Transactions_Disclosure on Main Account Subject
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When Link transactions to case using transaction ID "<Transaction>","CB"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    When Link transactions to case using transaction ID "<Transaction1>","CB"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    When Link transactions to case using transaction ID "<Transaction2>","CB"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    When Create disclosure
    And Verify step 3B "Step3B" ***validate*** message is displayed
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate subject details for other customer "Non-Personal"
    And Validate address details
    And Validate other information
    And Validate reporting details ""
    And Validate reason
    And "Main Party Transaction","Main Party Account Information" and "Other Party Account Information" are displayed in "Add" "3B"
    And Fields "Original Amount","Origination Currency","Transaction Date/Time","Transaction Type","Payment Card Number","Debit/Credit","ISIN","ISIN Exchange","Other Party Subject","Other Party Subject ID","Further Information" are present
    And Select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 5>" and update all values
    And Validate 2 MainPartyTransaction
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
And Logout
    Examples: 
      | CustomerName | Transaction       | Transaction1      | Transaction2      | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code | ErrorMessage                                         |
      | UT_CUS_018%  | CB_100376_0810_39 | CB_100376_1805_02 | CB_100376_1805_03 | Personal     | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 | CFG-10059 - There were validation errors, see below. |

  #----------------------->Author Muthu BAE
  @LBGAML-22159 @Drop4
  Scenario Outline: TC015-Logic to bring in main party accounts and main party transactions to the disclosure_1_2 Accounts 2 customer not shared between each other_Domestic Transaction_Disclosure on Main Account Subject
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When Link transactions to case using transaction ID "<CBTransaction>","CB"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    #different customer transaction
    When Link transactions to case using transaction ID "<CBTransaction1>","CB"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    When Create disclosure
    And Verify step 3B "Step3B" ***validate*** message is displayed
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate subject details for other customer "Non-Personal"
    And Validate address details
    And Validate other information
    And Validate reporting details ""
    And Validate reason
    And "Main Party Transaction","Main Party Account Information" and "Other Party Account Information" are displayed in "Add" "3b"
    And Fields "Original Amount","Origination Currency","Transaction Date/Time","Transaction Type","Payment Card Number","Debit/Credit","ISIN","ISIN Exchange","Other Party Subject","Other Party Subject ID","Further Information" are present
    And Verify mass validate functionality for transactions is not present
    #And verify TransactionType value are same
    And Select "Type 5 FI Name, Acc. Name, IBAN, BIC (opt.) and Customer Ref. No. (opt.)" and verify enabled fields
    And Without entering any value verify "<ErrorMessage>"
    And Select "<Type 5>" and update all values
    And Validate 2 MainPartyTransaction
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerName | CBTransaction1    | CBTransaction     | ErrorMessage                                         | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | UT_CUS_018%  | CB_100376_1805_02 | CB_100376_0810_39 | CFG-10059 - There were validation errors, see below. | Personal     | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  #----------------------->Author Muthu BAE
  @LBGAML-25373 @LBGAML-19247  @Drop4
  Scenario Outline: TC016-IP address field to be pulled through to the disclosure for Personal Customer
    Given User logs into NetReveal PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link customer to case "<CustomerID>","<SuccessMessage>"
    And Link customer to case "<CustomerID1>","<SuccessMessage>"
    And Link associated party to case "<AssociatedPartyName>","<CustomerType>"
    And Link associated party to case "<AssociatedPartyName1>","Non-Personal"
    And Link counterparty to case "<CounterParty>"
    When Create disclosure
    And Verify "IPv4" field is limited to 50 characters
    And Verify "IP Date/Time","IPv4 Address","IPv6 Address" fields are present
    When Enter ipv "<value1>" and date "<date>" in IPv4 address field and verify message "<ErrorMessage>"
    When Enter ipv "<value2>" and date "<Null>" in IPv4 address field and verify message "<ErrorMessage2>"
    When Enter ipv "<value2>" and date "<date>" in IPv4 address field and verify message "<SuccessMessage>"
    And Verify "IPv6" field is limited to 200 characters
    When Enter ipv "<value3>" and date "<date>" in IPv6 address field and verify message "<ErrorMessage>"
    When Enter ipv "<value4>" and date "<Null>" in IPv6 address field and verify message "<ErrorMessage2>"
    When Enter ipv "<value4>" and date "<date>" in IPv6 address field and verify message "<SuccessMessage>"
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate subject details for other customer "Non-Personal"
    When Validate subject details for other customer "Non-Personal"
    And Validate address details
    And Validate other information
    And Validate reporting details ""
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerID  | CustomerID1      | AssociatedPartyName | AssociatedPartyName1 | CounterParty | Null | value1   | value2  | value3          | value4                                 | date       | ErrorMessage                                         | ErrorMessage2                                                                                                      | CustomerType | CaseType       | CASE_DESCRIPTION            | SuccessMessage                         | Bank_Sort_Code |
      | UT_CUS_005% | CUST-CT-10101016 | AutomationTest2     | automationtest21     | Rafael Davis |      | 0,0,0,-1 | 0.0.0.0 | 10000:0:0:0:0:0 | 2001:db8:3333:4444:5555:6666:7777:8888 | 10/10/2022 | Address provided does not match the standard format. | IPv4 or IPv6 address is provided, then an IP Date/Time must be provided, otherwise the IP Date/Time must be empty. | Personal     | AML-Manual SAR | Automation Case Discription | CFG-20009 - Workflow action completed. |         111111 |

  #----------------------->Author Muthu BAE
   @LBGAML-25390 @LBGAML-19250  @Drop4 
  Scenario Outline: TC017-System to adhere to MaxItems limits for disclosures set by NCA-Personal Customer L1
    Given User logs into NetReveal PP L1UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Add 4 items as "Passport" and select country of issue and number value "<Country>","<Value>"
    And Add 11 items as "DrivingLicence" and select country of issue and number value "<Country>","<Value>"
    And Add 11 items as "Address" and select country of issue and number value "<Country>","<Value>"
    And Add 4 items as other (standard) and select "<OfficialIDCard>", "<Value>" as information type and value
    And Add 6 items as other (standard) and select "<NIN>", "<Value>" as information type and value
    And Add 2 items as other (standard) and select "Taxpayer ID number", "<Value>" as information type and value
    And Add 11 items as "PhoneNumber" and select country of issue and number value "Personal","<Value>"
    And Add 11 items as "EmailAddress" and select country of issue and number value "","<Email>"
    And Add 11 items as other (standard) and select "Website Address", "<Value>" as information type and value
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    #And Link customer to case "<CustomerName2>","<SuccessMessage>"
    And Create disclosure
    Then Verify hint icon and values are present
    And Verify 11 updated "DrivingLicense" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 4 updated "Passport" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "Address" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 2 updated "Tax Reference" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "Phone Number" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "Email Address" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "WebAddress" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 4 updated "Official ID Card" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 6 updated "National Insurance Number" item types for "<CustomerType>" customer type are reflected in disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Mass validate subject
    And Validate other information
    And Validate reason
    And Mass validate subject
    Then Process disclosure and verify error message "<message>"
    And Delete 2 "Address" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message1>"
    When Delete 1 "DrivingLicence" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message2>"
    And Delete 1 "Passport" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message3>"
    And Delete 1 "Official ID Card" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message4>"
    And Delete 1 "National Insurance Number" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message5>"
    And Delete 1 "Tax Reference" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message6>"
    And Delete 1 "Phone Number" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message8>"
    And Delete 1 "Email Address" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message7>"
    And Delete 1 "WebAddress" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<SuccessMessage>"
    And Approve disclosure and validate status "<SuccessMessage>"
   And Logout
    #And Send disclosure file to NCA "<SuccessMessage>"
    Examples: 
      | Value  | Email | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName | CustomerType | CustomerName2 | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | message                                                                                                                                       | message1                                                                                                                                              | message2                                                                                                                                      | message3                                                                                                                                              | message4                                                                                                                                       | message5                                                                                                                                          | message6                                                                                                                                           | message7                                                                                                                                          | message8                                                                                                                                            |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_030%  | Personal     | UT_CUS_031%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC050 - Approval failed. Driving License information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC049 - Approval failed. Passport information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC051 - Approval failed. Official ID Card information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC052 - Approval failed. NI Number information items provided in Step 2:Subjects exceed maximum item limit of 5 for at least one Subject. | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_200%  | Non-Personal | UT_CUS_201%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |                                                                                                                                                       |                                                                                                                                               |                                                                                                                                                       |                                                                                                                                                | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |

  #----------------------->Author Muthu BAE
   @LBGAML-25390 @LBGAML-19250  @Drop4 
  Scenario Outline: TC018-System to adhere to MaxItems limits for disclosures set by NCA-Personal Customer L2
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Add 11 items as "DrivingLicence" and select country of issue and number value "<Country>","<Value>"
    And Add 4 items as "Passport" and select country of issue and number value "<Country>","<Value>"
    And Add 11 items as "Address" and select country of issue and number value "<Country>","<Value>"
    And Add 11 items as "PhoneNumber" and select country of issue and number value "Personal","<Value>"
    And Add 11 items as "EmailAddress" and select country of issue and number value "","<Email>"
    And Add 4 items as other (standard) and select "<OfficialIDCard>", "<Value>" as information type and value
    And Add 6 items as other (standard) and select "<NIN>", "<Value>" as information type and value
    And Add 2 items as other (standard) and select "Taxpayer ID number", "<Value>" as information type and value
    And Add 11 items as other (standard) and select "Website Address", "<Value>" as information type and value
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    #And Link customer to case "<CustomerName2>","<SuccessMessage>"
    And Create disclosure
    Then Verify hint icon and values are present
    And Verify 11 updated "DrivingLicense" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 4 updated "Passport" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "Address" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 2 updated "Tax Reference" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "Phone Number" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "Email Address" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "WebAddress" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 4 updated "Official ID Card" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 6 updated "National Insurance Number" item types for "<CustomerType>" customer type are reflected in disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Mass validate subject
    And Validate other information
    And Validate reason
    And Mass validate subject
    Then Process disclosure and verify error message "<message>"
    And Delete 2 "Address" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message1>"
    When Delete 1 "DrivingLicence" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message2>"
    And Delete 1 "Passport" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message3>"
    And Delete 1 "Official ID Card" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message4>"
    And Delete 1 "National Insurance Number" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message5>"
    And Delete 1 "Tax Reference" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message6>"
    And Delete 1 "Phone Number" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message8>"
    And Delete 1 "Email Address" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message7>"
    And Delete 1 "WebAddress" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<SuccessMessage>"
    And Approve disclosure and validate status "<SuccessMessage>"
 And Logout
    #And Send disclosure file to NCA "<SuccessMessage>"
    Examples: 
      | Value  | Email | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName | CustomerType | CustomerName2 | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | message                                                                                                                                       | message1                                                                                                                                              | message2                                                                                                                                      | message3                                                                                                                                              | message4                                                                                                                                       | message5                                                                                                                                          | message6                                                                                                                                           | message7                                                                                                                                          | message8                                                                                                                                            |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_030%  | Personal     | UT_CUS_031%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC050 - Approval failed. Driving License information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC049 - Approval failed. Passport information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC051 - Approval failed. Official ID Card information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC052 - Approval failed. NI Number information items provided in Step 2:Subjects exceed maximum item limit of 5 for at least one Subject. | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | UT_CUS_200%  | Non-Personal | UT_CUS_201%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |                                                                                                                                                       |                                                                                                                                               |                                                                                                                                                       |                                                                                                                                                | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |

  #----------------------->Author Muthu BAE
  @LBGAML-25390  @LBGAML-19250 @Drop4 
  Scenario Outline: TC019-System to adhere to MaxItems limits for disclosures set by NCA-Personal Associated Party l2
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Add 4 items as "Passport" and select country of issue and number value "<Countryofissue>","<Value>"
    And Add 11 items as "DrivingLicence" and select country of issue and number value "<Countryofissue>","<Value>"
    And Add 12 items as "Address" and select country of issue and number value "<Countryofissue>","<Value>"
    And Add 4 items as other (standard) and select "<OfficialIDCard>", "<Value>" as information type and value
    And Add 6 items as other (standard) and select "<NIN>", "<Value>" as information type and value
    And Add 2 items as other (standard) and select "Taxpayer ID number", "<Value>" as information type and value
    And Add 11 items as "PhoneNumber" and select country of issue and number value "Personal","<Value>"
    And Add 11 items as "EmailAddress" and select country of issue and number value "","<Email>"
    And Add 11 items as other (standard) and select "Website Address", "<Value>" as information type and value
    When Link associated party to new case "<CaseType>","<Consent>"
    #And Link associated party to case "<CustomerName2>","<CustomerType>"
    And Create disclosure
    Then Verify hint icon and values are present
    And Verify 11 updated "DrivingLicense" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 4 updated "Passport" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "Address" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 2 updated "Tax Reference" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "Phone Number" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "Email Address" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "WebAddress" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 4 updated "Official ID Card" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 6 updated "National Insurance Number" item types for "<CustomerType>" customer type are reflected in disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Mass validate subject
    And Validate other information
    And Validate reason
    And Mass validate subject
    Then Process disclosure and verify error message "<message>"
    And Delete 3 "Address" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message1>"
    When Delete 1 "DrivingLicence" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message2>"
    And Delete 1 "Passport" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message3>"
    And Delete 1 "Official ID Card" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message4>"
    And Delete 1 "National Insurance Number" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message5>"
    And Delete 1 "Tax Reference" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message6>"
    And Delete 1 "Phone Number" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message8>"
    And Delete 1 "Email Address" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message7>"
    And Delete 1 "WebAddress" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<SuccessMessage>"
    And Approve disclosure and validate status "<SuccessMessage>"
 And Logout
    #And Send disclosure file to NCA "<SuccessMessage>"
    Examples: 
      | Value  | Email | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName     | CustomerType | CustomerName2    | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | message                                                                                                                                       | message1                                                                                                                                              | message2                                                                                                                                      | message3                                                                                                                                              | message4                                                                                                                                       | message5                                                                                                                                          | message6                                                                                                                                           | message7                                                                                                                                          | message8                                                                                                                                            |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | AutomationTest1  | Personal     | AutomationTest2  |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC050 - Approval failed. Driving License information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC049 - Approval failed. Passport information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC051 - Approval failed. Official ID Card information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC052 - Approval failed. NI Number information items provided in Step 2:Subjects exceed maximum item limit of 5 for at least one Subject. | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | automationtest21 | Non-Personal | automationtest22 |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |                                                                                                                                                       |                                                                                                                                               |                                                                                                                                                       |                                                                                                                                                | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |

  #----------------------->Author Muthu BAE
   @LBGAML-25390 @LBGAML-19250  @Drop4 
  Scenario Outline: TC020-System to adhere to MaxItems limits for disclosures set by NCA-Personal Associated Party l1
    Given User logs into NetReveal PP L1UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Add 11 items as "DrivingLicence" and select country of issue and number value "<Countryofissue>","<Value>"
    And Add 4 items as "Passport" and select country of issue and number value "<Countryofissue>","<Value>"
    And Add 12 items as "Address" and select country of issue and number value "<Countryofissue>","<Value>"
    And Add 11 items as "PhoneNumber" and select country of issue and number value "Personal","<Value>"
    And Add 11 items as "EmailAddress" and select country of issue and number value "","<Email>"
    And Add 4 items as other (standard) and select "<OfficialIDCard>", "<Value>" as information type and value
    And Add 6 items as other (standard) and select "<NIN>", "<Value>" as information type and value
    And Add 2 items as other (standard) and select "Taxpayer ID number", "<Value>" as information type and value
    And Add 11 items as other (standard) and select "Website Address", "<Value>" as information type and value
    When Link associated party to new case "<CaseType>","<Consent>"
    #And Link associated party to case "<CustomerName2>","<CustomerType>"
    And Create disclosure
    Then Verify hint icon and values are present
    And Verify 11 updated "DrivingLicense" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 4 updated "Passport" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "Address" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 2 updated "Tax Reference" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "Phone Number" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "Email Address" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 11 updated "WebAddress" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 4 updated "Official ID Card" item types for "<CustomerType>" customer type are reflected in disclosure
    And Verify 6 updated "National Insurance Number" item types for "<CustomerType>" customer type are reflected in disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Mass validate subject
    And Validate other information
    And Validate reason
    And Mass validate subject
    Then Process disclosure and verify error message "<message>"
    And Delete 3 "Address" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message1>"
    When Delete 1 "DrivingLicence" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message2>"
    And Delete 1 "Passport" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message3>"
    And Delete 1 "Official ID Card" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message4>"
    And Delete 1 "National Insurance Number" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message5>"
    And Delete 1 "Tax Reference" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message6>"
    And Delete 1 "Phone Number" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message8>"
    And Delete 1 "Email Address" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<message7>"
    And Delete 1 "WebAddress" item types for customer type "<CustomerType>" in disclosure
    Then Process disclosure and verify error message "<SuccessMessage>"
    And Approve disclosure and validate status "<SuccessMessage>"
 And Logout
    #And Send disclosure file to NCA "<SuccessMessage>"
    Examples: 
      | Value  | Email | Countryofissue | NIN                       | NHSN                           | DVLNumber  | PassIDNumber   | OfficialIDCard   | CustomerName     | CustomerType | CustomerName2    | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | message                                                                                                                                       | message1                                                                                                                                              | message2                                                                                                                                      | message3                                                                                                                                              | message4                                                                                                                                       | message5                                                                                                                                          | message6                                                                                                                                           | message7                                                                                                                                          | message8                                                                                                                                            |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | AutomationTest1  | Personal     | AutomationTest2  |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC050 - Approval failed. Driving License information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC049 - Approval failed. Passport information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC051 - Approval failed. Official ID Card information items provided in Step 2:Subjects exceed maximum item limit of 3 for at least one Subject. | WRNDISC052 - Approval failed. NI Number information items provided in Step 2:Subjects exceed maximum item limit of 5 for at least one Subject. | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |
      | 111111 | Test  | India          | National Insurance Number | National Health Service Number | DVL Number | Pass ID Number | Official ID Card | automationtest21 | Non-Personal | automationtest22 |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRNDISC056 - Approval failed. Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |                                                                                                                                                       |                                                                                                                                               |                                                                                                                                                       |                                                                                                                                                | WRNDISC053 - Approval failed. Tax Payer ID information items provided in Step 2:Subjects exceed maximum item limit of 1 for at least one Subject. | WRNDISC057 - Approval failed. Phone Number information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC055 - Approval failed. Web Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. | WRNDISC054 - Approval failed. Email Address information items provided in Step 2:Subjects exceed maximum item limit of 10 for at least one Subject. |

  #----------------------->Author Muthu BAE
   @LBGAML-25390 @LBGAML-20711 @Drop4 
  Scenario Outline: TC021-Legal Entity ukVATNumber Pattern Requirement-Non-Personal - Associated Party_IFS
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Create1CorporateAssociatedParty "<AssociatedPartyCompanyName>","<AssociatedPartyTaxNumber>","<VATNumber>","<AssociatedPartyPrimaryActvity>"
    Then Verify response message "<errormessage>"
    And Create1CorporateAssociatedParty "<AssociatedPartyCompanyName>","<AssociatedPartyTaxNumber>","<VATNumber2>","<AssociatedPartyPrimaryActvity>"
    Then Verify response message "<SuccessMessage>"
    And Search associated party "<CustomerName2>","<CustomerType>"
    When Enter "<VATNumber>" in VAT number and verify "<errormessage>"
    When Enter "<VATNumber2>" in VAT number and verify "<SuccessMessage>"
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    When Enter "<VATNumber>" in VAT number and verify "<errormessage>"
    When Enter "<VATNumber2>" in VAT number and verify "<SuccessMessage>"
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link associated party to case "<CustomerName2>","<CustomerType>"
    And Link associated party to case "<CustomerName2>","<CustomerType>"
    And Create disclosure
    When Enter "<VATNumber>" in VAT number and verify "<errormessage>" in disclosure for subject type "Main"
    When Enter "<VATNumber2>" in VAT number and verify "<SuccessMessage>" in disclosure for subject type "Main"
    When Enter "<VATNumber>" in VAT number and verify "<errormessage>" in disclosure for subject type "Other"
    When Enter "<VATNumber2>" in VAT number and verify "<SuccessMessage>" in disclosure for subject type "Other"
    And Validate reporting source "<Bank_Sort_Code>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Examples: 
      | AssociatedPartyCompanyName | AssociatedPartyTaxNumber | VATNumber | VATNumber2   | AssociatedPartyPrimaryActvity | CustomerName | CustomerType | CustomerName2 | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | errormessage                                                                                                                                                                                                                                           |
      | VATNUMBER                  | AB123123                 |      1720 | 690006300352 | AB123123                      | VATNUMBER%   | Non-Personal | Test Corp1%   |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRN5606 - The VAT Number must be either: The standard format is 9 or 12 numeric, with an optional GB prefix OR be prefixed with GD and be followed by 3 numbers between 000 and 499  OR be prefixed with HA followed by 3 numeric between 500 and 999. |

  ###----------------------------Drop-5----------------------------------------------##
  #Author by Muthu
  #Below scenario need to add database also 
   @LBGAML-25390 @LBGAML-21149  @Drop5
  Scenario Outline: If more than one link between one customer and a Main Customer, Create disclosure errors when both subjects are linked to the Case
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Verify source data by checking the related as field cannot be edited
    And Verify customer is linked "<CustomerName1>" and "<ErrorMessage1>" is displayed
    And Verify customer is linked "<CustomerName3>" and "<SuccessMessage>" is displayed
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName1>","<CustomerType>"
    And Delete existing data
    And Verify customer is linked "<CustomerName>" and "<ErrorMessage1>" is displayed
    And Verify customer is linked "<CustomerName3>" and "<SuccessMessage>" is displayed
    And Logout
    Examples: 
      | CustomerName | CustomerName1 | SuccessMessage                         | CustomerName3   | CustomerID       | CustomerID1      | ErrorMessage                                         | ErrorMessage1                                                                        |
      | Test 224     | Test 249      | CFG-20009 - Workflow action completed. | UT_CUS_007_NAME | CUST-CT-10101224 | CUST-CT-10101249 | Address provided does not match the standard format. | WRN5599 - This Customer is already linked via source data and cannot be linked again |

  #-----------------------------------------------Sprint-104------------------------------------------------------------
  #----------------------->Author Prasanth  BAE
  @LBGAML-23118  @LBGAML-25587 @Regression @drop5
  Scenario Outline: TC001-NCA Data Validation Removals/Additions - Functional Changes_Disclosure Narrative
    Given User logs into NetReveal "l2investigatoruk","Password1"
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    Then Verify error message for non-acceptable special character in case narrative "Lorem\t ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec qu"
    And Verify error message for non-acceptable special character in case narrative "Lorem\n ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec qu"
    And Verify error message for non-acceptable special character in case narrative "Lorem\f ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec qu"
    And Verify error message for non-acceptable special character in case narrative "Lorem\r ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec qu"
    And Verify error message for non-acceptable special character in case narrative "Lorem | ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec qu"
    And Verify error message for non-acceptable special character in case narrative "Lorem \ ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec qu"
    And Verify error message for non-acceptable special character in case narrative "Lorem \ ipsum dolor sit"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerName    | CustomerType | CaseType   | Consent | CASE_DESCRIPTION            | RequestDefence | KnownLEAInterest | LEAInterestLocation | Bank_Sort_Code | SuccessMessage                         |  |
      | UT_CUS_019_NAME | Personal     | Manual SAR |         | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  |
      | UT_CUS_199_NAME | Non-Personal | Manual SAR |         | Automation Case Discription |                | No               |                     |         111111 | CFG-20009 - Workflow action completed. |  |

  @LBGAML-21355 @TC-536579 @drop5
  Scenario Outline: Creating case from Associated party summary screen doesn't lead to Case details screen
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link associated party to new case "<CaseType>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         |
      | A%           | Personal     |         111111 | CFG-20009 - Workflow action completed. |

  @LBGAML-23344 @TC-537718 @TC-537718  @LBGAML-25396 @drop5
  Scenario Outline: CR - IBAN mapping is not correct when it comes to CB_transactions_CB Transactions_Disclosure on Main Subject as Originator
    Given User logs into NetReveal CBL2User
    When Create case from home page
    And Link transactions to case using transaction ID "<TransactionID>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And Link transactions to case using transaction ID "<TransactionID1>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And Link transactions to case using transaction ID "<TransactionID2>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And Link transactions to case using transaction ID "<TransactionID3>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And Select main subject "<MainSubject>" and create disclosure
    And Verify step 3B "Step3B" ***validate*** message is displayed
    And Type dropdown field is not populated by any value in transaction
    And IBAN field is not populated with any value
    And Verify other account reference field is populated with originator IBAN/account reference number
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType1>"
    When Validate subject details for other customer "<CustomerType1>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | MainSubject     | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         | CustomerType1 | TransactionID     | TransactionID1    | TransactionID2    | TransactionID3    |
      | UT_CUS_018_NAME | A%           | Personal     |         111111 | CFG-20009 - Workflow action completed. | Non-Personal  | CB_100263_0810_16 | CB_100263_0810_17 | CB_100376_1805_02 | CB_100376_1805_03 |

  @LBGAML-23344 @TC-537718 @TC-537718 @LBGAML-20155  @LBGAML-25396 @drop5
  Scenario Outline: CR - IBAN mapping is not correct when it comes to CB_transactions_CB Transactions_Disclosure on Main Subject as Beneficiary
    Given User logs into NetReveal CBL2User
    When Create case from home page
    And Link transactions to case using transaction ID "<TransactionID>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And Link transactions to case using transaction ID "<TransactionID1>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And Link transactions to case using transaction ID "<TransactionID2>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And Link transactions to case using transaction ID "<TransactionID3>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And Select main subject "<MainSubject>" and create disclosure
    And Verify step 3B "Step3B" ***validate*** message is displayed
    And Type dropdown field is not populated by any value in transaction
    And IBAN field is not populated with any value
    And Verify other account reference field is populated with originator IBAN/account reference number
    And Delete main party in "Add","3A"
    And Delete main party in "Add","3A"
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType1>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | MainSubject     | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         | CustomerType1 | TransactionID     | TransactionID1    | TransactionID2    | TransactionID3    |
      | UT_CUS_191_NAME | A%           | Personal     |         111111 | CFG-20009 - Workflow action completed. | Non-Personal  | CB_100263_0810_16 | CB_100263_0810_17 | CB_100376_1805_02 | CB_100376_1805_03 |

  @LBGAML-23299 @TMENDURE-32697 @TC-537600  @LBGAML-25396 @drop5
  Scenario Outline: Disclosure screen CB_transactions Main party account and other party account showing same IBAN details
    Given User logs into NetReveal CBL2User
    When Create case from home page
    And Link transactions to case using transaction ID "<TransactionID>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And Link transactions to case using transaction ID "<TransactionID1>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And Select main subject "<MainSubject>" and create disclosure
    And Verify step 3B "Step3B" ***validate*** message is displayed
    And Type dropdown field is not populated by any value in transaction
    And IBAN field is not populated with any value
    And Verify other account reference field is populated with originator IBAN/account reference number
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType1>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout

    Examples: 
      | MainSubject     | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         | CustomerType1 | TransactionID | TransactionID1 |
      | Maile Whitfield | A%           | Personal     |         111111 | CFG-20009 - Workflow action completed. | Non-Personal  | 22470_100245  | 22470_100250   |

  @LBGAML-23299 @TMENDURE-32697 @TC-537600  @LBGAML-25396 @drop5
  Scenario Outline: Disclosure screen CB_transactions Main party account and other party account showing same IBAN details
    Given User logs into NetReveal CBL2User
    When Create case from home page
    And Link transactions to case using transaction ID "<TransactionID>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And Link transactions to case using transaction ID "<TransactionID1>","CBTransaction"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    And Select main subject "<MainSubject>" and create disclosure
    And Verify step 3B "Step3B" ***validate*** message is displayed
    And Type dropdown field is not populated by any value in transaction
    And IBAN field is not populated with any value
    And Verify other account reference field is populated with originator IBAN/account reference number
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType1>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate subject details for other customer "<CustomerType>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout

    Examples: 
      | MainSubject      | CustomerName | CustomerType | Bank_Sort_Code | SuccessMessage                         | CustomerType1 | TransactionID | TransactionID1 |
      | Jessamine Maddox | A%           | Personal     |         111111 | CFG-20009 - Workflow action completed. | Non-Personal  | 22470_100245  | 22470_100250   |
  
  @LBGAML-24122 @TMENDURE-34512 @Regression @Sprint-117
  Scenario Outline: Linked Status Reported and closed_1_Auto
    Given User logs into NetReveal PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<CaseType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","<Consent>"
    And Update FM book entity value
    And Move Alert to To Be Investigated
    And Link to new case "<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    And Validate reporting source "<ReportingSortCode>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details ""
    When Validate defence request details ""
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    When Validate reason
    And Validate other information
    And Approve disclosure and validate status "<SuccessMessage>"
	And Verify disclosure status "Approved"
    And Send disclosure file to NCA "<SuccessMessage>"
	And Verify disclosure status "<DisclosureStatus>"
	And Logout
	Given User logs into NetReveal LbgDevUser
	 When Navigate to group work -> all disclosures
    And Search disclosure by disclosure ID ""
    And Update SAR ID "<SARID>"
	And Verify disclosure status "Reported and Closed"
	And Verify Alert status "Linked"
   
    Examples: 
      | Consent | DisclosureStatus           | SARID  | CustomerType | CustomerName | CaseType               | AlertTypeOrSubType1         | AlertId | ReportingSortCode | SuccessMessage                           | RequestDefence |
      |         | Portal Submission Required | 112233 | Personal     | Test         | AML - Financial Markets | AML - Correspondent Banking |         |            111111 | CFG-20009 - Workflow action completed.  | DAML           |
      
      #Sprint feature added below

  #-------------------------------------------Sprint 104---------------------------------------------------------------------
  #---------------Author Prasanth BAE
  @LBGAML-20296 @LBGAML-20296 @drop6
  Scenario Outline: Close as non suspicious - key action is missing
    Given User logs into NetReveal "l2investigatorfmuk","Password1"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    Then Verify close as non suspicious key action is present "<Reason>","<>"

    Examples: 
      | SuccessMessage                         | Reason           | Alert_Description                                               | AlertTypeOrSubType      | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | CFG-20009 - Workflow action completed. | Already Reported | 001_FLM_Alert_Link Customer to New Alert-Testing Alert Creation | AML - Financial Markets | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  #---------------Author Muthu BAE
   @LBGAML-25583 @LBGAML-20152 @drop6
  Scenario Outline: 003_Investigator L1_Alert_Link Associated Party to New Alert
    Given User logs into NetReveal "<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","Consent"
    And Link associated party to case "<CustomerName1>","<CustomerType>"
    And Link associated party to case "<CustomerName2>","<CustomerType>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID "<AlertId>"
    And Logout 
    Examples: 
      | UserName           | Password  | AlertId | CustomerType1 | CustomerType | CustomerName1 | CustomerName2 | Alert_Description                                | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssociatedPartyFirstName | AssociatedPartyFirstName1 | AssociatedPartyLastName | SuccessMessage                         |
      | Teamleaderconsents | Password1 |         | Non-Personal  | Personal     | A%            | T%            | 003_FLM_Alert_Link Associated Party to New Alert | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | T%                       | ABC                       |                         | CFG-20009 - Workflow action completed. |

  #---------------Author Muthu BAE
  @LBGAML-25583  @LBGAML-20152 @drop6
  Scenario Outline: 003_Investigator L1_Alert_Link Associated Party to New Alert
    Given User logs into NetReveal "<UserName>"
    When Navigate to back office -> subjects -> associated parties
    And Search associated party "<CustomerName>","<CustomerType>"
    And Quick create Alert from home page
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID "<AlertId>"
And Logout 
    Examples: 
      | UserName           | Password  | AlertId | CustomerType1 | CustomerType | CustomerName | CustomerName2 | Alert_Description                                | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssociatedPartyFirstName | AssociatedPartyFirstName1 | AssociatedPartyLastName | SuccessMessage                         |
      | Teamleaderconsents | Password1 |         | Non-Personal  | Personal     | A%           | T%            | 003_FLM_Alert_Link Associated Party to New Alert | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | T%                       | ABC                       |                         | CFG-20009 - Workflow action completed. |

  #---------------Author Muthu BAE
  @LBGAML-10796 @drop6
  Scenario Outline: [INTERNAL] - Case Action "Update Consent" can override INITIAL_CONSENT_TIMESTAMP of linked alert
    Given User logs into NetReveal "<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>","Consent"
    Given User logs into NetReveal "<UserName1>","<Password>"
    When Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID "<AlertId>"
    #And Create case "<TypeSubType>" and "<Consent>"
    And Key action update consent "<SuccessMessage>"

    Examples: 
      | UserName1          | UserName      | Password  | AlertId | CustomerType1 | CustomerType | CustomerName | CustomerName2 | Alert_Description                                | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssociatedPartyFirstName | AssociatedPartyFirstName1 | AssociatedPartyLastName | SuccessMessage                         |
      | teamleaderconsents | l2invconsents | Password1 |         | Non-Personal  | Personal     | A%           | T%            | 003_FLM_Alert_Link Associated Party to New Alert | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | T%                       | ABC                       |                         | CFG-20009 - Workflow action completed. |

  #-------------------------------------------Sprint 104---------------------------------------------------------------------
  #---------------Author Muthu BAE
  @LBGAML-23397 @TMENDURE-32988  @LBGAML-25396 @drop6
  Scenario Outline: If either of the party in CB transactions is subcustomer and other party is counterparty then in disclosure screen otherparty customer reference is not displaying_3_SubCustomer (B) and Counterparty (O) where Beneficiary is Main
    Given User logs into NetReveal CBL2User
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link transactions to case using transaction ID "<TransactionID>","CBTransaction"
    And Select 1 of transactions in list view and link to current Alert
    When Move Alert to To Be Investigated
    And Link to new case "<SuccessMessage>"
    When Create disclosure
    And Verify step 3B "Step3B" ***validate*** message is displayed
    And Verify customer reference number is populated with origination and other reference number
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
    Given User logs into NetReveal PP L2UKUser
    When Navigate to my work -> my cases -> create case
    And Verify mandatory fields and create case "<CASE_NAME>","<CASE_DESCRIPTION>","<ORGANIZATION_UNIT>","<CaseType>","<SuccessMessage>"
    And Link associated party to case "<CustomerName>","<CustomerType>"
    And Create disclosure
    Then Mass validate subject
    And Verify "<ErrorMessage>" is present
    When Enter "<VATNumber>" in VAT number and verify "<errormessage>" in disclosure for subject type "Main"
    When Enter "<VATNumber2>" in VAT number and verify "<SuccessMessage>" in disclosure for subject type "Main"
    And Validate reporting source "<Bank_Sort_Code>"
    When Validate reporting details "<RequestDefence>"
    And Validate address details
    And Validate other information
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"

    Examples: 
      | VATNumber2 | ErrorMessage                                                                                                                                                                                                                                           | AssociatedPartyPrimaryActvity | CustomerName | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code | Party    | errormessage                                                                                                                                                                                                                                           |
      |  123123123 | WRN5606 - The VAT Number must be either: The standard format is 9 or 12 numeric, with an optional GB prefix OR be prefixed with GD and be followed by 3 numbers between 000 and 499  OR be prefixed with HA followed by 3 numeric between 500 and 999. | AB123123                      | VVAT         | Non-Personal |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 | Customer | WRN5606 - The VAT Number must be either: The standard format is 9 or 12 numeric, with an optional GB prefix OR be prefixed with GD and be followed by 3 numbers between 000 and 499  OR be prefixed with HA followed by 3 numeric between 500 and 999. |

  #----------------------->Author Muthu BAE
  @LBGAML-16267 @check @drop6
  Scenario Outline: CB Transaction tab > in search for CB transaction section > Duplicate values seen in few dropddown fields
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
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
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionID "<TransactionID>"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    When Navigate to back office -> subjects -> counterparties
    And Search by counterparty ID "<CounterPartyName>"
    Then verify 12Month Dashboard and Unknown value not present in cr/dr chart
    And Logout

    Examples: 
      | CounterPartyName | CustomerType | TransactionID |
      |                  | Personal     |        100003 |

  #----------------------->Author Muthu BAE
  @LBGAML-20360 @TMENDURE-20360 @check @drop6
  Scenario Outline: Jed-CB-12 months CB_transaction dashboard not showing correct value in debit/credit pie chart_Customer
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> transactions
    And SearchTransactionByTransactionID "<TransactionID>"
    And Select 1 Transaction In Listview and Link to Current"<CaseorAlert>"
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>",""
    Then verify 12Month Dashboard and Unknown value not present in cr/dr chart

    Examples: 
      | CustomerName | CustomerType | TransactionID     |
      |              | Personal     | CB_100263_0810_17 |

  #----------------------->Author Muthu BAE
  @LBGAML-18747 @drop6
  Scenario Outline: CP screens, 'Associated Respondent Name' is null_3_Counterparty
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> counterparties
    And Search by counterparty ID "<CounterPartyName>"
    And Associated respondent name has been populated with value
    Then Verify associated respondent popup is displayed
    And Logout

    Examples: 
      | CounterPartyName | CustomerType |
      | CUST-CP-10101085 | Personal     |

  #----------------------->Author Muthu BAE
  @LBGAML-18747 @drop6
  Scenario Outline: CP screens, 'Associated Respondent Name' is null_3_Counterparty
    Given User logs into NetReveal CBL2User
    When Create case from home page
    And Link counterparty to case "<CounterPartyName>"
    And Associated respondent name has been populated with value
    Then Verify associated respondent popup is displayed
    And Logout

    Examples: 
      | CounterPartyName | CustomerType |
      | Akamaihd         | Personal     |

  #----------------------->Author Muthu BAE
  @LBGAML-18747 @drop6
  Scenario Outline: CP screens, 'Associated Respondent Name' is null_3_Counterparty
    Given User logs into NetReveal CBL2User
    When Quick create Alert from home page
    And Link counterparty to case "<CounterPartyName>"
    And Associated respondent name has been populated with value
    Then Verify associated respondent popup is displayed
    And Logout

    Examples: 
      | CounterPartyName | CustomerType | TransactionID     |
      | Akamaihd         | Personal     | CB_100263_0810_17 |

  #---------------Author Muthu BAE
  @NGTM-21517 @drop6 
  Scenario Outline: Counterparty unlinked from alert is not linking to alert if user is trying to link it_1
    Given User logs into NetReveal "<UserName>"
    When Navigate to back office -> subjects -> counterparties
    And Search by counterparty ID "<CounterPartyName>"
    And Quick create Alert from home page
    And Unlink counterparty
    And Link counterparty to case "<CounterPartyName>"

    Examples: 
      | UserName          | AlertId | CustomerType1 | CustomerType | CustomerName | CustomerName2 | Alert_Description                                | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | AssociatedPartyFirstName | AssociatedPartyFirstName1 | AssociatedPartyLastName | SuccessMessage                         |
      | l2investigatoruk |          | Non-Personal  | Personal     | A%           | T%            | 003_FLM_Alert_Link Associated Party to New Alert | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | T%                       | ABC                       |                         | CFG-20009 - Workflow action completed. |

  #------------------------------------------------------- Sprint 105---------------------------------------------------------------------------------
  #---------------Author Prasanth BAE
  @LBGAML-16683 @TMENDURE-18986
  Scenario Outline: CB L1 and L2 user able to do assign to me action on CB consent alert
    Given User logs into NetReveal "<UserName>"
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Update consent "<Reason>"
    And Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by Alert ID "<>"
    Then Click assign to me and verify "<Message>"
    And Logout

    # Then Verify CloseAs_Non_Suspicious Key action is present"<Reason>","<>"
    Examples: 
      | Message                                                                                                  | UserName           | Password  | CustomerID     | SuccessMessage                         | Reason  | Alert_Description                                          | AlertTypeOrSubType          | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau |
      | WRN5708 - You do not have permission to perform this action as one of the selected entities is a consent | l1investigatoruk   | Password1 | UT_CUS_010_REF | CFG-20009 - Workflow action completed. | Consent | CB_Alert_Link Customer to New Alert-Testing Alert Creation | AML - Correspondent Banking | United Kingdom |            111111 |     |          |              |             |            |              |          |        |
      | CFG-20009 - Workflow action completed.                                                                   | l1cbplusl1consents | Password1 | UT_CUS_010_REF | CFG-20009 - Workflow action completed. | Consent | CB_Alert_Link Customer to New Alert-Testing Alert Creation | AML - Correspondent Banking | United Kingdom |            111111 |     |          |              |             |            |              |          |        |

  #----------------------->Author Muthu BAE
  @LBGAML-21469
  Scenario Outline: Counterparty name is not displayed in alert description when Counterparty is updated as Main subject_1_Customer
    Given User logs into NetReveal CBL2User
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Link counterparty to case "<CounterPartyName>"
    And Make counterparty as main
    And Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<CounterPartyName>"

    Examples: 
      | CounterPartyName | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Muthu BAE
  @LBGAML-21469 @LBGAML-23411
  Scenario Outline: Counterparty name is not displayed in alert description when Counterparty is updated as Main subject_1_Customer
    Given User logs into NetReveal CBL2User
    When Navigate to my work -> my Alerts -> create Alert
    Then Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link associated party to Alert "<AssociatedPartyFirstName>","<AssociatedPartyLastName>","<SuccessMessage>"
    And Link counterparty to case "<CounterPartyName>"
    And Make counterparty as main
    And Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<CounterPartyName>"

    Examples: 
      | AlertId | CreatedBetween | AssociatedPartyFirstName | AssociatedPartyLastName | SuccessMessage                         |  | CounterPartyName | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      |         | 01/03/2021     |                          |                         | CFG-20009 - Workflow action completed. |  | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  #----------------------->Author Muthu BAE
  @LBGAML-23345 @LBGAML-23658  @LBGAML-25604  
  Scenario Outline: CR - Disclosure step 2 Name fields are not auto populating if the counterparty is personal
    Given User logs into NetReveal CBL2User
    When Quick create case from home page
    And Link counterparty to case "<CounterPartyName>"
    And Link counterparty to case "<CounterPartyName1>"
    When Create disclosure
    Then Verify forename 2 is not populated in personal subject
    And Verify forename 1 and surname is matching counterparty name "<CounterPartyName>"
    And Enter value "<EightyOneCharacters>" in surname and verify response message "<SuccessMessage>"
    And Enter value "<null>" in surname and verify response message "<errormessage>"
    And Enter value "<TwentyCharacters>" in surname and verify response message "<SuccessMessage>"
    And Enter value "<EightyOneCharacters>" in forename 1 and verify response message "<SuccessMessage>"
    And Enter value "<null>" in forename 1 and verify response message "<errormessage>"
    And Enter value "<EightyCharacters>" in forename 1 and verify response message "<SuccessMessage>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    When Validate subject details for other customer "<CustomerType>"
    And Logout

    Examples: 
      | TwentyCharacters       | SuccessMessage                         | null | CounterPartyName | CounterPartyName1 | CustomerType | TransactionID     | EightyCharacters                                                                   | EightyOneCharacters                                                                |
      | 12345678901234567890   | CFG-20009 - Workflow action completed. |      | Alexandra Tucker | Myra Dotson       | Personal     | CB_100263_0810_17 | 12345678901234567890123456789012345678901234567890123456789012345678901234567890   | 123456789012345678901234567890123456789012345678901234567890123456789012345678901  |

  #----------------------->Author Prasanth BAE
  @LBGAML-20761 @LBGAML-24413
  Scenario Outline: Matching Alerts section is showing wrong Main Subject when changed from Customer to Counterparty_1
    Given User logs into NetReveal CBL2User
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Link counterparty to case "<CounterPartyName>"
    And Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<CounterPartyName1>"
    And Link counterparty to case "<CounterPartyName>"
    And Make counterparty as main
    And Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<CounterPartyName>"

    Examples: 
      | CounterPartyName | CounterPartyName1 | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | Afterbuy         | Test 1            |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @LBGAML-14357
  Scenario Outline: Main customer name in My open AML alerts tab is not a hyperlink Customer
    Given User logs into NetReveal PP SupervisorUKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link customer to Alert "<CustomerID>","<SuccessMessage>"
    And Click Assign KeyAction "<UserName>","<user>"
    Given User logs into NetReveal PP L2UKUser
    And Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<CounterPartyName>"
    And Logout

    Examples: 
      | UserName           | user                                 | CounterPartyName | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | L2 Investigator UK | GG_NetReveal_UK_Investigator-Level-2 | Test 1           |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

  @LBGAML-14357
  Scenario Outline: Main customer name in My open AML alerts tab is not a hyperlink Customer
    Given User logs into NetReveal PP SupervisorUKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link associated party to Alert "<AssociatePartyName>","","<SuccessMessage>"
    And Click Assign KeyAction "<UserName>","<user>"
    Given User logs into NetReveal PP L2UKUser
    And Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<MainCustomer>"
    And Logout

    Examples: 
      | UserName           | user                                 | AssociatePartyName | MainCustomer | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID | SuccessMessage                         |
      | L2 Investigator UK | GG_NetReveal_UK_Investigator-Level-2 | ABC                | TestAuto AP1 |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | ABC        | CFG-20009 - Workflow action completed. |

  @LBGAML-14357
  Scenario Outline: Main customer name in My open AML alerts tab is not a hyperlink Customer
    Given User logs into NetReveal PP SupervisorUKUser
    When Navigate to my work -> my Alerts -> create Alert
    And Create Alert and verify "<Alert_Description>","<AlertTypeOrSubType>","<AlertOrgUnit>","<ReportingSortCode>","<E2E>","<Category>","<Alert_Reason>","<Reported_By>","<Alert_Type>","<Sub_Category>","<Due_Date>","<Bureau>",""
    And Link counterparty to case "<CounterPartyName>"
    And Click Assign KeyAction "<UserName>","<user>"
    Given User logs into NetReveal PP L2UKUser
    And Navigate to group work -> all Alerts -> search all Alerts
    Then Search Alert by Alert ID "<AlertId>"
    And Verify main counterparty is displayed "<CounterPartyName>"
    And Logout

    Examples: 
      | UserName           | user                                 | CounterPartyName | AlertId | Alert_Description                                              | AlertTypeOrSubType        | AlertOrgUnit   | ReportingSortCode | E2E | Category | Alert_Reason | Reported_By | Alert_Type | Sub_Category | Due_Date | Bureau | CustomerID       | SuccessMessage                         |
      | L2 Investigator UK | GG_NetReveal_UK_Investigator-Level-2 | Afterbuy         |         | 002_FLM_Alert_Link Customer to New AlertTesting Alert Creation | AML - Suspicious Activity | United Kingdom |            111111 |     |          |              |             |            |              |          |        | CUST-CT-10101001 | CFG-20009 - Workflow action completed. |

   