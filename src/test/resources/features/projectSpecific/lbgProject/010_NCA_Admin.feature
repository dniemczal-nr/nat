Feature: Validate the navigations of Netreveal application

  #----------------------->Author Prasanth  BAE
  @LBGAML-19262 @LBGAML-25391 @Drop2
  Scenario Outline: TC007-Technical Submission Failure tab
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify technical submission failure tab is present
    And Verify All Disclosures Present in the list status in tab "Technical Submission Failure"
    And In interactive list verify columns present "Disclosure ID","Case ID","Date Created","Assigned To","Age in Days","Disclosure Status","Previous Disclosure Status","Consents","Update SAR ID","View","Case Last Updated","Subject Name"
    And Select / deselect all checkbox and verify all list entries are selected / deselected
    And Click each checkbox and verify row is selected / deselected
    And In interactive list verify disclosure ID field "<DisclosureID>" is a free text field and in list view it is a read only field
    And In interactive list verify case ID field "<CaseID>" is a free text field and in list view it is a hyperlink
    And In interactive list verify date created from "<DateCreatedFrom>" and to date range fields are present and in list view they are read only
    And In interactive list verify assigned to field "<AssignedTo>" is a free text field and in list view it is a read only field
    And In interactive list verify age in days field "<AgeInDays>" is a free text field and in list view it is a read only field
    And In interactive list verify disclosure status field "<DisclosureStatus>" is a dropdown field and in list view it is a read only field
    And In interactive list verify previous disclosure status field "<PreviousDisclosureStatus>" is a dropdown field and in list view it is a read only field
    And In interactive list verify consents field "<Consents>" is a free text field and in list view it is a read only field
    #And In interactive list verify update SAR ID field is empty and in list view it is a hyperlink
    And In interactive list verify view field is empty and in list view it is a hyperlink
    And In interactive list verify case last updated from "<LastUpdatedFrom>" and to date range fields are present and in list view they are read only
    And In interactive list verify subject name field "<SubjectName>" is a free text field and in list view it is a read only field
    And Verify list is sorted by disclosure ID by default
    And Verify resubmit disclosure button is present
    And Verify user is able to see 20 rows on a single page and verify pagination functionality
    And Export NCA disclosure to csv and verify all values "Technical_Submission_Failure.csv"
    And Verify user is able to save new view and perform view actions
    And Verify user is able to perform show / hide columns actions
    And Verify user is able to perform hide filters and show filters actions

    Examples: 
      | SubjectName | LastUpdatedFrom | DisclosureID | CaseID     | DateCreatedFrom | AssignedTo    | AgeInDays | DisclosureStatus             | PreviousDisclosureStatus | Consents |
      | Test 17     | 08/08/2022      |         2832 | C220803038 | 10/08/2022      | LBG Developer |  28       | Technical Submission Failure | Approved                 | N        |

  #----------------------->Author Prasanth  BAE
  @LBGAML-19263 @LBGAML-25391 @Drop2
  Scenario Outline: TC008-NCA Rejected Tab
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify NCA rejected tab is present
    And Verify All Disclosures Present in the list status in tab "NCA Rejected"
    And In interactive list verify columns present "Disclosure ID","Case ID","Date Created","Assigned To","Age in Days","Disclosure Status","Previous Disclosure Status","Consents","Update SAR ID","Send for Rework","View","Case Last Updated","Subject Name"
    And Select / deselect all checkbox and verify all list entries are selected / deselected
    And Click each checkbox and verify row is selected / deselected
    And In interactive list verify disclosure ID field "<DisclosureID>" is a free text field and in list view it is a read only field
    And In interactive list verify case ID field "<CaseID>" is a free text field and in list view it is a hyperlink
    And In interactive list verify date created from "<DateCreatedFrom>" and to date range fields are present and in list view they are read only
    And In interactive list verify assigned to field "<AssignedTo>" is a free text field and in list view it is a read only field
    And In interactive list verify age in days field "<AgeInDays>" is a free text field and in list view it is a read only field
    And In interactive list verify disclosure status field "<DisclosureStatus>" is a dropdown field and in list view it is a read only field
    And In interactive list verify previous disclosure status field "<PreviousDisclosureStatus>" is a dropdown field and in list view it is a read only field
    And In interactive list verify consents field "<Consents>" is a free text field and in list view it is a read only field
    #And In interactive list verify update SAR ID field is empty and in list view it is a hyperlink
    #And In interactive list verify send for rework field is empty and in list view it is a hyperlink
    And In interactive list verify view field is empty and in list view it is a hyperlink
    And In interactive list verify case last updated from "<LastUpdatedFrom>" and to date range fields are present and in list view they are read only
    And In interactive list verify subject name field "<SubjectName>" is a free text field and in list view it is a read only field
    And Verify list is sorted by disclosure ID by default
    #And Verify the user is able to see 20 rows in a single page and Pagenation
    And Export NCA disclosure to csv and verify all values "NCA_Rejected.csv"
    And Verify user is able to save new view and perform view actions
    And Verify user is able to perform show / hide columns actions
    And Verify user is able to perform hide filters and show filters actions

    Examples: 
      | DisclosureID | CaseID     | DateCreatedFrom | AssignedTo    | AgeInDays | DisclosureStatus | PreviousDisclosureStatus | Consents | LastUpdatedFrom | SubjectName |
      |         2924 | C220803128 | 08/08/2022      | LBG Developer |  26       | NCA Rejected     | Submitted                | Y        | 11/08/2022      | Nirmaltv    |

  #----------------------->Author Prasanth  BAE
  @LBGAML-19264 @LBGAML-25391 @Drop2
  Scenario Outline: TC009-Technical Status Request Failure tab
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify technical status request failure tab is present
    And Verify All Disclosures Present in the list status in tab "Technical Status Request Failure"
    And In interactive list verify columns present "Disclosure ID","Case ID","Date Created","Assigned To","Age in Days","Disclosure Status","Previous Disclosure Status","Consents","Update SAR ID","Update Failure Reason","View","Case Last Updated","Subject Name"
    And Select / deselect all checkbox and verify all list entries are selected / deselected
    And Click each checkbox and verify row is selected / deselected
    And In interactive list verify disclosure ID field "<DisclosureID>" is a free text field and in list view it is a read only field
    And In interactive list verify case ID field "<CaseID>" is a free text field and in list view it is a hyperlink
    And In interactive list verify date created from "<DateCreatedFrom>" and to date range fields are present and in list view they are read only
    And In interactive list verify assigned to field "<AssignedTo>" is a free text field and in list view it is a read only field
    And In interactive list verify age in days field "<AgeInDays>" is a free text field and in list view it is a read only field
    And In interactive list verify disclosure status field "<DisclosureStatus>" is a dropdown field and in list view it is a read only field
    And In interactive list verify previous disclosure status field "<PreviousDisclosureStatus>" is a dropdown field and in list view it is a read only field
    And In interactive list verify consents field "<Consents>" is a free text field and in list view it is a read only field
    And In interactive list verify update SAR ID field is empty and in list view it is a hyperlink
    #And In interactive list verify update failure reason field is empty and in list view it is a hyperlink
    And In interactive list verify view field is empty and in list view it is a hyperlink
    And In interactive list verify case last updated from "<LastUpdatedFrom>" and to date range fields are present and in list view they are read only
    And In interactive list verify subject name field "<SubjectName>" is a free text field and in list view it is a read only field
    And Verify list is sorted by disclosure ID by default
    And Export NCA disclosure to csv and verify all values "Technical_Status_Request_Failure.csv"
    And Verify user is able to save new view and perform view actions
    And Verify user is able to perform show / hide columns actions
    And Verify user is able to perform hide filters and show filters actions

    Examples: 
      | DisclosureID | CaseID     | DateCreatedFrom | AssignedTo    | AgeInDays | DisclosureStatus                 | PreviousDisclosureStatus | Consents | LastUpdatedFrom | SubjectName     |
      |         2953 | C220803141 | 12/08/2022      | LBG Developer |  25       | Technical Status Request Failure | Submitted                | Y        | 12/08/2022      | Daphne Ellis Jr |

  #------------------------------------------- DROP-3-------------------------------------------------------------------------------
  @LBGAML-19229  @LBGAML-25377 @Drop3 
  Scenario Outline: TC001-Ability to switch between auto and manual disclosing when creating & submitting a disclosure to NCA_1_Auto
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to administration -> disclosure filing auto or manual
    Then Verify "Auto","Manual" values present in ParameterValue ddn
    When Select "<ParameterValue>" in ddn
    And Logout
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Verify disclosure status "<DisclosureStatus>"
    And Verify "Submit Disclosure" is present and after submit "Pending Submission" action is present

    Examples: 
      | DisclosureStatus | ParameterValue | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent |
      | Approved         | Auto           | Personal     | UT_CUS_021%  | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         |

  @LBGAML-19229  @LBGAML-25377 @Drop3
  Scenario Outline: TC002-Ability to switch between auto and manual disclosing when creating & submitting a disclosure to NCA_2_Manual
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to administration -> disclosure filing auto or manual
    When Select "<ParameterValue>" in ddn
    And Logout
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Verify disclosure status "<DisclosureStatus>"
    And Verify manually submit file link  is present and it prompts to manually submit file wizard screen
    When Navigate to group work -> all disclosures
    And Search disclosure
    Then Verify the Case Audit Details"Manually Submit File","Disclosure "," to be processed via SAR Online.","Disclosure in Progress","Disclosure in Progress","Manual Disclosure Filing Required","L2 Investigator UK"
    And Export to csv "Audit_Log.csv" and verify "Manually Submit File","Disclosure "," to be processed via SAR Online.","Disclosure in Progress","Disclosure in Progress","Manual Disclosure Filing Required","L2 Investigator UK" values
    And Verify disclosure audit details "Manually Submit File","Disclosure "," to be processed via SAR Online.","Approved","Portal Submission Required","Manual Disclosure Filing Required","L2 Investigator UK"
    And Export to csv "Audit_Log.csv" and verify disclosure "Manually Submit File","Disclosure "," to be processed via SAR Online.","Approved","Portal Submission Required","Manual Disclosure Filing Required","L2 Investigator UK" values
    And Verify "<DisclosureStatus1>" in search disclosure page
    And Export to csv "Matching_Disclosures.csv" and verify "<DisclosureStatus1>"
    And Logout
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> all disclosures
    And Search disclosure
    And Navigate to update SAR ID and validate all fields in the wizard screen
    And Fill values, cancel and verify update SAR ID hyperlink is still available
    And Verify error message for invalid SAR ID
    And Verify updated SAR ID "<SAR ID>" is displayed in table URN / SAR ID column with comment "<Comment>"
    And Verify disclosure status "<DisclosureStatus2>"
    And Logout
    Given User logs into NetReveal PP L2UKUser
    When Navigate to group work -> all disclosures
    And Search disclosure
    Then Verify the Case Audit Details"Update SAR ID","Disclosure "," SAR ID updated. User Comment: abcdefg","Disclosure in Progress","Reported and Closed","Manual Disclosure Filing","Admin UK"
    And Export to csv "Audit_Log.csv" and verify "Update SAR ID","Disclosure "," SAR ID updated. User Comment: abcdefg","Disclosure in Progress","Reported and Closed","Manual Disclosure Filing","Admin UK" values
    And Verify disclosure audit details "Update SAR ID","Disclosure "," SAR ID updated. User Comment: abcdefg","Portal Submission Required","Reported and Closed","Manual Disclosure Filing","Admin UK"
    And Export to csv "Audit_Log.csv" and verify disclosure "Update SAR ID","Disclosure "," SAR ID updated. User Comment: abcdefg","Portal Submission Required","Reported and Closed","Manual Disclosure Filing","Admin UK" values

    Examples:
      | Comment | SAR ID | DisclosureStatus2   | DisclosureStatus1          | DisclosureStatus | ParameterValue | CustomerType | CustomerName | SuccessMessage                         | Bank_Sort_Code | RequestDefence | CaseType         | CASE_DESCRIPTION | Consent |
      | abcdefg | 123456 | Reported and Closed | Portal Submission Required | Approved         | Manual         | Personal     | UT_CUS_022%  | CFG-20009 - Workflow action completed. |         111111 |                | AML - Manual SAR | Test             |         |

  #----------------------->Author Prasanth  BAE
  @LBGAML-19223 @Drop3
  Scenario Outline: TC005-Ability to send a disclosure for re-work if rejected by NCA
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify NCA rejected tab is present
    And Verify action "Send For Rework" is not present in action column in respective disclosure screen
    And Verify action "Send For Rework" is present under NCA disclosure management screen for respective disclosure
    And Verify "Action","Reason","Comment" fields are present in relevant action wizard screen and "Send For Rework","Rework Required" values are present
    And Verify comment field is mandatory
    And Verify cancel button action
    When Save the action wizard screen with comment "<comment>"
    And Navigate to group work -> all disclosures
    And Search disclosure
    Then Verify "<DisclosureStatus>" in search disclosure page
    And Verify the Case Audit Details"Send For Rework","Disclosure "," sent for rework. User Comment: Test Automation","Disclosure in Progress","Disclosure in Progress","Rework Required","Admin UK"
    # And Export to csv "Audit_Log.csv" and verify"Send For Rework","Disclosure "," sent for rework. User Comment: Test Automation","Disclosure in Progress","Disclosure in Progress","Rework Required","Admin UK" values
    And Verify disclosure audit details "Send For Rework","Disclosure "," sent for rework. User Comment: Test Automation","NCA Rejected","Rework Required","Rework Required","Admin UK"
    And Export to csv "Audit_Log.csv" and verify disclosure "Send For Rework","Disclosure "," sent for rework. User Comment: Test Automation","NCA Rejected","Rework Required","Rework Required","Admin UK" values

    Examples:
      | comment         | DisclosureStatus | SuccessMessage                         |
      | Test Automation | Rework Required  | CFG-20009 - Workflow action completed. |

  #----------------------->Author Prasanth  BAE
  @LBGAML-19227 @LBGAML-22173 @LBGAML-25586
  Scenario Outline: TC006-Ability to manually add the SAR ID and move the disclosure in to the closed status in the event of a technical failure
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify technical status request failure tab is present
    And Verify update SAR ID is displayed and enabled
    And Navigate to update SAR ID and validate all fields in the wizard screen
    And Fill values, cancel and verify update SAR ID hyperlink is still available
    And Verify error message for invalid SAR ID
    And Verify SAR ID is truncated to 12 digits
    And Verify updated SAR ID "<SAR ID>" is displayed in table URN / SAR ID column with comment "<Comment>"
    And Verify disclosure status "<DisclosureStatus>"
    And Navigate to group work -> all disclosures
    And Search disclosure
    And Verify the Case Audit Details"Update SAR ID","Disclosure "," SAR ID updated. User Comment: Test Automation","Disclosure in Progress","Reported and Closed","SAR ID Received","Admin UK"
    And Export to csv "Audit_Log.csv" and verify "Update SAR ID","Disclosure "," SAR ID updated. User Comment: Test Automation","Disclosure in Progress","Reported and Closed","SAR ID Received","Admin UK" values
    And Verify disclosure audit details "Update SAR ID","Disclosure "," SAR ID updated. User Comment: Test Automation","Technical Status Request Failure","Reported and Closed","SAR ID Received","Admin UK"
    And Export to csv "Audit_Log.csv" and verify disclosure "Update SAR ID","Disclosure "," SAR ID updated. User Comment: Test Automation","Technical Status Request Failure","Reported and Closed","SAR ID Received","Admin UK" values

    Examples:
      | Comment         | DisclosureStatus    | SuccessMessage                         | SAR ID |
      | Test Automation | Reported and Closed | CFG-20009 - Workflow action completed. | 123456 |

  #----------------------->Author Prasanth  BAE
  @LBGAML-19221
  Scenario Outline: TC007-Ability to manually resubmit disclosure in events of technical failures-1
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify technical submission failure tab is present
    And Verify resubmit disclosure button is present
    And Verify All Disclosures Present in the list status in tab "Technical Submission Failure"
    When Select 2 disclosures and click resubmit disclosure button
    Then Verify "Action","Reason","Comment" fields are present in relevant action wizard screen and "Mass Resubmit Disclosure","Disclosure Resubmitted" values are present
    And Verify comment field is mandatory
    And Verify cancel button action
    And Select disclosure and resubmit with comment "<comment>","<numberOfDisclosures>"
    Then Verify noted disclosure is not displayed in the screen
    And Navigate to group work -> all disclosures
    And Search disclosure
    And Verify the Case Audit Details"Mass Resubmit Disclosure","Disclosure "," is ready for resubmission to NCA. User Comment: Test Automation","Disclosure in Progress","Disclosure in Progress","Disclosure Resubmitted","Admin UK"
    And Export to csv "Audit_Log.csv" and verify "Mass Resubmit Disclosure","Disclosure "," is ready for resubmission to NCA. User Comment: Test Automation","Disclosure in Progress","Disclosure in Progress","Disclosure Resubmitted","Admin UK" values
    And Verify disclosure audit details "Mass Resubmit Disclosure","Disclosure "," is ready for resubmission to NCA. User Comment: Test Automation","Technical Submission Failure","Pending Submission","Disclosure Resubmitted","Admin UK"
    And Export to csv "Audit_Log.csv" and verify disclosure "Mass Resubmit Disclosure","Disclosure "," is ready for resubmission to NCA. User Comment: Test Automation","Technical Submission Failure","Pending Submission","Disclosure Resubmitted","Admin UK" values

    Examples:
      | comment         | numberOfDisclosures |
      | Test Automation |  1 |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25397 @LBGAML-21511 @Drop3
  Scenario Outline: TC008-NCA Organisation ID Update_1_New
    Given User logs into NetReveal LbgDevUser
    When Navigate to administration -> system -> system parameters
    And Search "<Parameter>"
    And Verify in edit system parameter "Parameter","Value","Description" label $ close save button is present
    And Update the parameter "<value>"
    And Logout
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    And Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    And Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    When Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    And Logout
    Given User logs into NetReveal LbgDevUser
    When Navigate to administration -> system -> system parameters
    And Search "<Parameter>"
    And Update the parameter "<value1>"
    And Logout

    Examples:
      | Consent | CASE_DESCRIPTION            | CaseType   | Parameter                  | value | value1      | CustomerName    | CustomerType | Bank_Sort_Code | KnownLEAInterest | LEAInterestLocation | RequestDefence | SuccessMessage                         |
      |         | Automation Case Discription | Manual SAR | LBG_NCA_API_OrganizationId | LBG   | Lloyds Bank | UT_CUS_005_NAME | Personal     |         111111 | No               |                     |                | CFG-20009 - Workflow action completed. |

  #----------------------------------------------- Drop-4 ----------------------------------------------------------------------------
  #----------------------->Author Prasanth  BAE
  @LBGAML-19226 @LBGAML-25391 @Drop4
  Scenario Outline: TC001-Ability to move disclosure back to submission status in event of technical failure-2
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify technical status request failure tab is present
    And Verify resume NCA status request button is present
    And Without selecting any disclosure resume NCA status request and verify error message
    When Select disclosure and click resume NCA status request
    Then Verify "Action","Reason","Comment" fields are present in relevant action wizard screen and "Resume NCA Status Requests (Mass)","Resume NCA Status Requests" values are present
    And Verify comment field is mandatory
    And Verify cancel button action
    When Select disclosure and resume NCA status request with comment "<comment>","<numberOfDisclosures>"
    Then Verify noted disclosure is not displayed in the screen
    And Navigate to group work -> all disclosures
    And Search disclosure
    And Verify disclosure status "<DisclosureStatus>"
    And Verify the Case Audit Details"Resume NCA Status Requests (Mass)","Disclosure "," NCA submission status requests resumed. User Comment: Test Automation","Disclosure in Progress","Disclosure in Progress","Resume NCA Status Requests","Admin UK"
    And Export to csv "Audit_Log.csv" and verify "Resume NCA Status Requests (Mass)","Disclosure "," NCA submission status requests resumed. User Comment: Test Automation","Disclosure in Progress","Disclosure in Progress","Resume NCA Status Requests","Admin UK" values
    And Verify disclosure audit details "Resume NCA Status Requests (Mass)","Disclosure "," NCA submission status requests resumed. User Comment: Test Automation","Technical Status Request Failure","Submitted","Resume NCA Status Requests","Admin UK"
    And Export to csv "Audit_Log.csv" and verify disclosure "Resume NCA Status Requests (Mass)","Disclosure "," NCA submission status requests resumed. User Comment: Test Automation","Technical Status Request Failure","Submitted","Resume NCA Status Requests","Admin UK" values

    Examples:
      | comment         | DisclosureStatus |
      | Test Automation | Submitted        |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25582 @LBGAML-19224 @Drop4
  Scenario Outline: TC002-Ability to manually add a SAR ID and close disclosure if disclosure is rejected
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify NCA rejected tab is present
    And Verify update SAR ID is displayed and enabled
    And Navigate to update SAR ID and validate all fields in the wizard screen
    And Fill values, cancel and verify update SAR ID hyperlink is still available
    And Verify error message for invalid SAR ID
    And Verify SAR ID is truncated to 12 digits
    And Verify updated SAR ID "<SAR ID>" is displayed in table URN / SAR ID column with comment "<Comment>"
    And Verify disclosure status "<DisclosureStatus>"
    And Navigate to group work -> all disclosures
    And Search disclosure
    And Verify the Case Audit Details"Update SAR ID","Disclosure "," SAR ID updated. User Comment: Test Automation","Disclosure in Progress","Reported and Closed","SAR ID Received","Admin UK"
    And Export to csv "Audit_Log.csv" and verify "Update SAR ID","Disclosure "," SAR ID updated. User Comment: Test Automation","Disclosure in Progress","Reported and Closed","SAR ID Received","Admin UK" values
    And Verify disclosure audit details "Update SAR ID","Disclosure "," SAR ID updated. User Comment: Test Automation","NCA Rejected","Reported and Closed","SAR ID Received","Admin UK"
    And Export to csv "Audit_Log.csv" and verify disclosure "Update SAR ID","Disclosure "," SAR ID updated. User Comment: Test Automation","NCA Rejected","Reported and Closed","SAR ID Received","Admin UK" values

    Examples:
      | Comment         | DisclosureStatus    | SAR_ID |
      | Test Automation | Reported and Closed | 123456 |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25582 @LBGAML-19222 @Drop4
  Scenario Outline: TC003-Ability to manually add a SAR ID and close disclosure in event of technical failure
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify technical submission failure tab is present
    And Verify update SAR ID is displayed and enabled
    And Navigate to update SAR ID and validate all fields in the wizard screen
    And Fill values, cancel and verify update SAR ID hyperlink is still available
    And Verify error message for invalid SAR ID
    And Verify SAR ID is truncated to 12 digits
    And Verify updated SAR ID "<SAR ID>" is displayed in table URN / SAR ID column with comment "<Comment>"
    And Verify disclosure status "<DisclosureStatus>"
    And Navigate to group work -> all disclosures
    And Search disclosure
    And Verify the Case Audit Details"Update SAR ID","Disclosure "," SAR ID updated. User Comment: Test Automation","Disclosure in Progress","Reported and Closed","SAR ID Received","Admin UK"
    And Export to csv "Audit_Log.csv" and verify "Update SAR ID","Disclosure "," SAR ID updated. User Comment: Test Automation","Disclosure in Progress","Reported and Closed","SAR ID Received","Admin UK" values
    And Verify disclosure audit details "Update SAR ID","Disclosure "," SAR ID updated. User Comment: Test Automation","Technical Submission Failure","Reported and Closed","SAR ID Received","Admin UK"
    And Export to csv "Audit_Log.csv" and verify disclosure "Update SAR ID","Disclosure "," SAR ID updated. User Comment: Test Automation","Technical Submission Failure","Reported and Closed","SAR ID Received","Admin UK" values

    Examples:
      | Comment         | DisclosureStatus    | SAR_ID |
      | Test Automation | Reported and Closed | 123456 |

  #----------------------->Author Prasanth  BAE
  @LBGAML-19228 @LBGAML-25391 @Drop4
  Scenario Outline: TC001-Ability to move disclosure back to submission status in event of technical failure-2
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify technical status request failure tab is present
    And Verify update failure reason hyperlink is displayed and enabled
    When Select disclosure and update failure reason
    Then Verify "Action","Reason","Comment" fields are present in relevant action wizard screen and "Update Failure Reason","Submission update requested via direct NCA communication" values are present
    And Verify comment field is mandatory
    And Verify cancel button action
    And Verify previous button is disabled in update failure reason wizard screen
    And Update failure reason with comment "<comment>"
    Then Verify noted disclosure is not displayed in the screen
    And Navigate to group work -> all disclosures
    And Search disclosure
    And Verify the Case Audit Details"Update Failure Reason","Disclosure "," submission rejected. User Comment: Test Automation","Disclosure in Progress","Disclosure in Progress","Submission update requested via direct NCA communication","Admin UK"
    And Export to csv "Audit_Log.csv" and verify "Update Failure Reason","Disclosure "," submission rejected. User Comment: Test Automation","Disclosure in Progress","Disclosure in Progress","Submission update requested via direct NCA communication","Admin UK" values
    And Verify disclosure audit details "Update Failure Reason","Disclosure "," submission rejected. User Comment: Test Automation","Technical Status Request Failure","NCA Rejected","Submission update requested via direct NCA communication","Admin UK"
    And Export to csv "Audit_Log.csv" and verify disclosure "Update Failure Reason","Disclosure "," submission rejected. User Comment: Test Automation","Technical Status Request Failure","NCA Rejected","Submission update requested via direct NCA communication","Admin UK" values

    Examples:
      | comment         |
      | Test Automation |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25582 @LBGAML-19225 @Drop4
  Scenario Outline: TC003-Manually add the SAR ID from submitted status
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> all disclosures
    And Search disclosure by disclosure status "<Status>","<CreatedBetween>"
    Then Verify end request status hyperlink is present
    And Verify "Action","Reason","Comment" fields are present in relevant action wizard screen and "End Request Status Update","End Request Status Update" values are present
    And Verify warning message "Once this action is completed it will only be possible to finalise the details (SAR ID) of this Disclosure Manually" is displayed
    And Verify comment field is mandatory
    And Verify cancel button action
    When Save the action wizard screen with comment "<Comment>"
    And Search disclosure
    And Verify disclosure status "<DisclosureStatus>"
    And Verify the Case Audit Details"End Request Status Update","Disclosure ","  End Request Status Update. User Comment: Test Automation","Disclosure in Progress","Disclosure in Progress","End Request Status Update","Admin UK"
    And Export to csv "Audit_Log.csv" and verify "End Request Status Update","Disclosure ","  End Request Status Update. User Comment: Test Automation","Disclosure in Progress","Disclosure in Progress","End Request Status Update","Admin UK" values
    And Verify disclosure audit details "End Request Status Update","Disclosure ","  End Request Status Update. User Comment: Test Automation","Submitted","Manual Submission Intervention","End Request Status Update","Admin UK"
    And Export to csv "Audit_Log.csv" and verify disclosure "End Request Status Update","Disclosure ","  End Request Status Update. User Comment: Test Automation","Submitted","Manual Submission Intervention","End Request Status Update","Admin UK" values
    And Verify update SAR ID is displayed and enabled
    And Navigate to update SAR ID and validate all fields in the wizard screen
    And Fill values, cancel and verify update SAR ID hyperlink is still available
    And Verify error message for invalid SAR ID
    And Verify SAR ID is truncated to 12 digits
    And Verify updated SAR ID "<SAR ID>" is displayed in table URN / SAR ID column with comment "<Comment>"
    And Verify disclosure status "<DisclosureStatus1>"
    And Navigate to group work -> all disclosures
    And Search disclosure
    And Verify the Case Audit Details"Update SAR ID","Disclosure "," SAR ID Updated. User Comment: Test Automation","Disclosure in Progress","Reported and Closed","SAR ID Updated","Admin UK"
    And Export to csv "Audit_Log.csv" and verify "Update SAR ID","Disclosure "," SAR ID Updated. User Comment: Test Automation","Disclosure in Progress","Reported and Closed","SAR ID Updated","Admin UK" values
    And Verify disclosure audit details "Update SAR ID","Disclosure "," SAR ID Updated. User Comment: Test Automation","Manual Submission Intervention","Reported and Closed","SAR ID Updated","Admin UK"
    And Export to csv "Audit_Log.csv" and verify disclosure "Update SAR ID","Disclosure "," SAR ID Updated. User Comment: Test Automation","Manual Submission Intervention","Reported and Closed","SAR ID Updated","Admin UK" values

    Examples:
      | Comment         | DisclosureStatus               | SAR_ID | Status    | DisclosureStatus1   |CreatedBetween|
      | Test Automation | Manual Submission Intervention | 123456 | Submitted | Reported and Closed |01/02/2023|

  #----------------------->Author Prasanth  BAE
  @LBGAML-25584 @LBGAML-20104 @Drop4
  Scenario: TC007-NCA Workflow and Process Permissions - Admin Users
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify technical submission failure tab is present
    And Verify NCA rejected tab is present
    And Verify technical status request failure tab is present

  #----------------------->Author Prasanth  BAE
  #Pre-requisite : (Main menu > Administration > Disclosure Filing Auto or Manual >Parameter Value is set to Manual.�
  #Note once the value is set. Reload the application.)
 @LBGAML-25584 @LBGAML-20104 @Drop4
  Scenario Outline: TC007-NCA Workflow and Process Permissions_3_Permissions_Manual_Manually Submit file and Update SAR ID
    Given User logs into NetReveal PP Consent L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType1>","<CASE_DESCRIPTION>","<Consent1>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence1>"
    And Validate defence request details "DAML"
    And Add 1 new "Criminal/TerroristProperty" data and select "Account" dropdown field
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify disclosure status "<DisclosureStatus>"
    When Update SAR ID "<SARID>"
    Then Verify disclosure status "<DisclosureStatus1>"
    When Logout
    Given User logs into NetReveal PP L2UKUser
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType>","<CASE_DESCRIPTION>","<Consent>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify disclosure status "<DisclosureStatus>"
    When Update SAR ID "<SARID>"
    Then Verify disclosure status "<DisclosureStatus1>"
    When Logout
    Given User logs into NetReveal CBL2User
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And Delete existing data
    When Link new case "<CaseType1>","<CASE_DESCRIPTION>","<Consent>"
    When Create disclosure
    And Validate reporting source "<Bank_Sort_Code>"
    And Validate subject details "<CustomerType>","<KnownLEAInterest>","<LEAInterestLocation>"
    And Validate address details
    And Validate reporting details "<RequestDefence>"
    And Validate reason
    And Approve disclosure and validate status "<SuccessMessage>"
    And Send disclosure file to NCA "<SuccessMessage>"
    Then Verify disclosure status "<DisclosureStatus>"
    When Update SAR ID "<SARID>"
    Then Verify disclosure status "<DisclosureStatus1>"

    Examples:
      | SARID  | RequestDefence1 | Consent1 | CaseType1                   | DisclosureStatus1   | DisclosureStatus           | CustomerName    | CustomerType | RequestDefence | KnownLEAInterest | LEAInterestLocation | CaseType   | CASE_DESCRIPTION            | Consent | SuccessMessage                         | Bank_Sort_Code |
      | 123456 | DAML            | Consent  | AML - Correspondent Banking | Reported and Closed | Portal Submission Required | UT_CUS_004_NAME | Personal     |                | No               |                     | Manual SAR | Automation Case Discription |         | CFG-20009 - Workflow action completed. |         111111 |

  #----------------------->Author Prasanth  BAE
  @LBGAML-25584 @LBGAML-20104 @Drop4
  Scenario Outline: TC007-Ability to manually resubmit disclosure in events of technical failures-1
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify technical submission failure tab is present
    When Select disclosure and resubmit with comment "<comment>","<numberOfDisclosures>"
    And Navigate to group work -> all disclosures
    And Search disclosure
    Then Verify "<DisclosureStatus>" in search disclosure page
    When Navigate to group work -> NCA disclosure management
    Then Verify technical submission failure tab is present
    When Update SAR ID "<SARID>"
    And Verify disclosure status "<DisclosureStatus1>"
    When Navigate to group work -> NCA disclosure management
    Then Verify technical status request failure tab is present
    When Select disclosure and resume NCA status request with comment "<comment>","<numberOfDisclosures>"
    And Navigate to group work -> all disclosures
    And Search disclosure
    Then Verify "<DisclosureStatus2>" in search disclosure page
    When Navigate to group work -> NCA disclosure management
    Then Verify technical status request failure tab is present
    When Update SAR ID "<SARID>"
    And Verify disclosure status "<DisclosureStatus1>"
    When Navigate to group work -> NCA disclosure management
    Then Verify technical status request failure tab is present
    When Select disclosure and update failure reason
    And Update failure reason with comment "<comment>"
    And Navigate to group work -> all disclosures
    And Search disclosure
    Then Verify "<DisclosureStatus3>" in search disclosure page
    When Navigate to group work -> NCA disclosure management
    Then Verify NCA rejected tab is present
    When Save the action wizard screen with comment "<comment>"
    And Navigate to group work -> all disclosures
    And Search disclosure
    Then Verify "<DisclosureStatus4>" in search disclosure page
    When Navigate to group work -> NCA disclosure management
    Then Verify NCA rejected tab is present
    When Update SAR ID "<SARID>"
    And Verify disclosure status "<DisclosureStatus1>"
    And Navigate to group work -> all disclosures
    And Search disclosure by disclosure status "<DisclosureStatus2>","<CreatedBetween>"
    Then Verify end request status hyperlink is present
    When Save the action wizard screen with comment "<comment>"
    And Navigate to group work -> all disclosures
    And Search disclosure
    Then Verify "<DisclosureStatus5>" in search disclosure page
    And Search disclosure by disclosure status "<DisclosureStatus5>","<CreatedBetween>"
    When Update SAR ID "<SARID>"
    And Verify disclosure status "<DisclosureStatus1>"

    Examples:
      |CreatedBetween| comment         | numberOfDisclosures | DisclosureStatus   | SARID  | DisclosureStatus1   | DisclosureStatus2 | DisclosureStatus3 | DisclosureStatus4 | DisclosureStatus5              |
      |              | Test Automation |  1                  | Pending Submission | 123456 | Reported and Closed | Submitted         | NCA Rejected      | Rework Required   | Manual Submission Intervention |

  #--------------------------------------------- Sprint 101 ----------------------------------------------------------------------------
  #----------------------->Author Prasanth  BAE
  @LBGAML-22410 @LBGAML-25377
  Scenario Outline: TC001-NCA Workflow - Rework Action from Technical Submission Failure
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify technical submission failure tab is present
    And Verify action "Send for Rework" is present under NCA disclosure management screen for respective disclosure
    And Verify "Action","Reason","Comment" fields are present in relevant action wizard screen and "Send for Rework","Technical Submission Failure - Rework Required" values are present
    And Verify comment field is mandatory
    And Verify cancel button action
    When Save the action wizard screen with comment "<Comment>"
    And Navigate to group work -> all disclosures
    And Search disclosure
    Then Verify "<DisclosureStatus>" in search disclosure page
    And Verify the Case Audit Details"Send for Rework","Disclosure "," Rework Required. User Comment: Test Automation","Disclosure in Progress","Disclosure in Progress","Technical Submission Failure - Rework Required","Admin UK"
    And Export to csv "Audit_Log.csv" and verify "Send for Rework","Disclosure "," Rework Required. User Comment: Test Automation","Disclosure in Progress","Disclosure in Progress","Technical Submission Failure - Rework Required","Admin UK" values
    And Verify disclosure audit details "Send for Rework","Disclosure "," Rework Required. User Comment: Test Automation","Technical Submission Failure","Rework Required","Technical Submission Failure - Rework Required","Admin UK"
    And Export to csv "Audit_Log.csv" and verify disclosure "Send for Rework","Disclosure "," Rework Required. User Comment: Test Automation","Technical Submission Failure","Rework Required","Technical Submission Failure - Rework Required","Admin UK" values

    Examples:
      | Comment         | DisclosureStatus |
      | Test Automation | Rework Required  |

  #----------------------->Author Prasanth  BAE
  @LBGAML-22420  @LBGAML-25583
  Scenario Outline: TC002-NCA Workflow - Consent Integration with the Send for Rework actions
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify NCA rejected tab is present
    When Apply filter on consents column "<Consents>"
    And Verify action "Send For Rework" is not present in action column in respective disclosure screen
    And Verify action "Send For Rework" is present under NCA disclosure management screen for respective disclosure
    And Verify "Action","Reason","Comment" fields are present in relevant action wizard screen and "Send For Rework","Rework Required" values are present
    And Verify comment field is mandatory
    And Verify cancel button action
    When Save the action wizard screen with comment "<Comment>"
    And Navigate to group work -> all disclosures
    And Search disclosure
    Then Verify "<DisclosureStatus>" in search disclosure page
    And Verify the Case Audit Details"Send For Rework","Disclosure "," Rework Required. User Comment: Test Automation","DAML Requested","Disclosure in Progress","Rework Required","Admin UK"
    And Export to csv "Audit_Log.csv" and verify "Send For Rework","Disclosure "," Rework Required. User Comment: Test Automation","DAML Requested","Disclosure in Progress","Rework Required","Admin UK" values
    And Verify disclosure audit details "Send For Rework","Disclosure "," sent for rework. User Comment: Test Automation","NCA Rejected","Rework Required","Rework Required","Admin UK"
    And Export to csv "Audit_Log.csv" and verify disclosure "Send For Rework","Disclosure "," sent for rework. User Comment: Test Automation","NCA Rejected","Rework Required","Rework Required","Admin UK" values

    Examples: 
      | Comment         | DisclosureStatus | Consents |
      | Test Automation | Rework Required  | Y        |

  #----------------------->Author by Muthu
  @LBGAML-15593 @Drop6
  Scenario Outline: FCT Elastic Search - Audit Log
    Given User logs into NetReveal PP HRCM
    When Free text search for "Account"
    And Logout
    Given User logs into NetReveal PP L1UKUser
    And Free text search for "AssociatedParty"
    And Logout
    Given User logs into NetReveal PP L2UKUser
    When Free text search for "Counterparty"
    And Logout
    Given User logs into NetReveal PP SupervisorUKUser
    When Free text search for "Customer"
    And Logout
    Given User logs into NetReveal PP TechOpsManagerUKUser
    When Free text search for "Disclosure"
    And Logout
    Given User logs into NetReveal PP TeamMangerUKUsername
    When Free text search for "Alert"
    And Logout
    Given User logs into NetReveal PP ReadOnlyUKUsername
    When Free text search for "Ext Alert"
    And Free text search for "<search1>"
    And Free text search for "<search2>"
    And Free text search for "<search3>"
    And Free text search for "<search4>"
    And Free text search for "<search5>"
    And Free text search for "<search6>"
    And Logout
    Given User logs into NetReveal "systemadmin","<password>"
    When Free text search for "["
    And Verify response message "<errormessage>"
    When Free text search for "\"
    And Verify response message "<errormessage>"
    When Free text search for "]"
    And Verify response message "<errormessage>"
    When Free text search for "}"
    And Verify response message "<errormessage>"
    And Logout
    Given User logs into NetReveal PP QACheckUKUser
    When Free text search for "case"
    And Navigate to administration -> auditing -> audit log search
    Then Verify fields in in main attributes section in audit log search
    And Verify fields in in other attributes section in audit log search
    When Search using date from in date/time range "<Date/Time>" and user "<User>" in audit log search
    Then Verify fields "View","Timestamp","Affected Object","Affected Object Type","Initial State","Final State","Affected Object ID","Actioned By","Action" and "Success" are present in user activity tab in audit log search
    And Click view and verify popup information in audit log search
    And Verify actioned by field contains user value "<User>"

    Examples: 
      | User               | Date/Time  | password1 | SuccessMessage                         | errormessage                       | password     | search1            | search2            | search3            | search4  | search5                    | search6                    |
      | l2investigatorfmuk | 10/12/2016 | Password1 | CFG-20009 - Workflow action completed. | is not allowed in the search term. | LBGPassword1 | ������������������ | ������������������ | ������������������ | #$%@<>?: | ABCDEFGHIJKLMNOPQRSTUVWXYZ | abcdefghijklmnopqrstuvwxyz |

  #------------------------------------------------ Sprint 104---------------------------------------------------------------
  #----------------------->Author Prasanth  BAE
  @LBGAML-23260 @LBGAML-25391
  Scenario Outline: TC001-NCA-Resubmit action is creating duplicate entries under Technical Submission failure tab in NCA disclosure management screen
    Given User logs into NetReveal PP QACheckUKUser
    When Navigate to group work -> NCA disclosure management
    Then Verify technical submission failure tab is present
    When Select disclosure and resubmit with comment "<comment>","<numberOfDisclosures>"
    Then Verify duplicate disclosures are not present
    And Export to csv "Technical_Submission_Failure.csv" and verify the file

    Examples: 
      | comment         | numberOfDisclosures |
      | Test Automation |  1                  |

  #----------------------->Author Muthu  BAE
  @LBGAML-21007
  Scenario Outline: Admin user has missing  CB transactions link under Entities_7_Alert
    Given User logs into NetReveal "<username>"
    When Navigate to group work -> all Alerts -> search all Alerts
    And Search Alert by active status "<CreatedBetween>"
    And verify CBTransaction option is present in Entities
    And verify CBTransaction is present
    And Logout

    Examples: 
      | username | password     |CreatedBetween|
      | adminfiu | LBGPassword1 |01/09/2021|
      | adminuk  | LBGPassword1 |01/09/2021|

  #----------------------->Author Muthu  BAE
  @LBGAML-21007
  Scenario Outline: Admin user has missing  CB transactions link under Entities_7_Customer
    Given User logs into NetReveal "<username>"
    When Navigate to back office -> subjects -> customers
    And Search customer by "<CustomerName>","<CustomerType>"
    And verify CBTransaction is present
    And Logout

    Examples: 
      | username | password     |CustomerName|CustomerType|
      | adminfiu | LBGPassword1 | c%         |Personal    |
      | adminuk  | LBGPassword1 | c%         |Personal    |

  #----------------------->Author Muthu  BAE
  @LBGAML-21007
  Scenario Outline: Admin user has missing  CB transactions link under Entities_3_Case
    Given User logs into NetReveal "<username>"
    When Navigate to group work -> all cases
    And Search case by status and verify "<CreatedBetween>","<CaseStatus>"
    And verify CBTransaction option is present in Entities
    And verify CBTransaction is present
    And Logout

    Examples: 
      | username | password     |CreatedBetween|CaseStatus|
      | adminfiu | LBGPassword1 |01/09/2021 |New |
      | adminuk  | LBGPassword1 |01/09/2021 |New |
      
 @LBGAML-26343 @TMENDURE-39897 @Sprint-120
  Scenario Outline: Get Next Alert randomly picking the alert in the LBG Respondent Daily To Be Investigated Auto CB
    Given User logs into NetReveal LbgDevUser
    When Navigate to administration -> queuing and routing -> manage queues
    And Search queue name "<Queue>" and verify in manage queues
    Then Verify queue details completed expression "<query>"
    And Verify queue details "<Queue>","Alert Queue","AML","Exp - <Queue>"
    And Subscribe "<Queue>"
    And Logout
    Given User logs into NetReveal PP SupervisorUKUser
    When Navigate to group work -> all Alerts -> CB Alerts dashboard
    And Select queue name "<Queue>" in FM Alerts dashboard
    And Unselect queue name "<QueueName>" in FM Alerts dashboard
    And Logout
    Given User logs into NetReveal CBL2User
    When Get next Alert
    And Logout
    Given User logs into NetReveal LbgDevUser
    When Navigate to administration -> queuing and routing -> manage subscribers
    And Search for users "<UserName>"," " in Manage Subscribers
    Then Verify matching user "<UserName>" is displayed
    And Unsubscribe "<Queue>"
   
    Examples: 
      | username     | UserName                                      | InGroup                         | QueueName        |  | Queue                                           | query   | Expression                                |
      | TeamLeaderuk | l2investigatorplusl2cb l2investigatorplusl2cb | GG_NetReveal_UK_FM_Investigator | LBG Shared Queue |  | LBG Respondent Daily To Be Investigated Auto CB | Query 1 | Exp - LBG Financial Markets Daily Auto TM |
      