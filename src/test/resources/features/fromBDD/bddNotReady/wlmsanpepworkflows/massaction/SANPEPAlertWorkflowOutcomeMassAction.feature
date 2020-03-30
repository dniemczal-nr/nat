@TBD @Story @WLM-8303 @WLMSANPEPAlertWorkflowOutcome @OutcomeMassAction

Feature: User should be able to carry out multiple outcome actions for Sanctions & PEP Alert

 Scenario Outline: Perform Mass Outcome For Selected Matches Action (partial match) for SAN & PEP Alert with multiple matches - All Matches Section
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert for Subject: "Customer" with more than "1" Match in All Matches Section and Status: "<STATUS>"
    And I click on the first Alert ID to go to Alert Details Page
    When I click on the Outcome Button in the All Matches Section
    And I tick the check box of a Match
    And I click on the Mass Outcome For Selected Matches Button
    And A pop up window appears with title "Outcome"
    And I click on Save Button
    And A validation error message appears : "CFG-10021 - Outcome is mandatory."
    And I tick the check box of "2" Matches having same Lists
    And I click on the Mass Outcome For Selected Matches Button
    And a list of All Matches are shown with the following:
    And I verify that the Outcome dropdown has the following values:
      | FM-Entity not individual				|
      | FM-Individual not Entity				|
      | FM-Secondary identifiers not a match	|
      | FM-Due to external Source				|
      | FM-Name match algorithm discrepancy		|
      | Other									|
      | TM-Matching PEP							|
      | TM-Matching RCA							|
      | TM-Regulatory List Entry				|
      | TM-Custom List Entry					|
      | TM-AKA of SDN							|
      | TM-Due to external Source				|
      | TM-Secondary identifiers matching		|
   And I update the following and click on the Save Button:
      | Field                     | Field Value					  |
      | Outcome Comment           | Test Comment				  |
      | Outcome			          | Other				          |
      | Exclusion List	          | <Depends on match selected>	  |
      | Navigate to Alert Details | <checkbox is ticked>          |
   Then The Alert Details page appears and the Success Message: "CFG-20009 - Workflow action completed." is shown
    And I verify in All Matches section that "the selected" Match has "Excluded" = Yes and the expected "Outcome" & "Outcome Comment" values
   And the Audit Logs Table shows an entry for the workflow action Outcome and Reason Mass with all fields populated correctly
    And I verify that the Excluded Match is added into List Data section of the Exclusion List

    Examples:
      | USER            	      | STATUS				    |
      | wlminvestigator 	      | New					    |
      | wlmsupervisor		      | Awaiting Information	|
      | sanpepsupervisor 	      | Referred				|
      | sanpepinvestigator        | Reopened                |
      | sanpepseniorinvestigator  | Suspected               |


  Scenario Outline: Perform Mass Outcome For Selected Matches Action (partial match) for SAN & PEP Alert with multiple matches - Individual Score Section
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert for Subject: "Customer" with more than "1" Detection in Individual Score Section and Status: "<STATUS>"
    And I click on the first Alert ID to go to Alert Details Page
    And I click on a Watchlist Record ID with more than "1" detection in the Individual Score Section
    When I click on the Outcome Button in the Individual Score Section
    And I tick the check box of "2" Matches
    And I click on the Mass Outcome For Selected Matches Button
    And A pop up window appears with title "Outcome"
    And I verify that the Outcome dropdown has the following values:
      | FM-Entity not individual				|
      | FM-Individual not Entity				|
      | FM-Secondary identifiers not a match	|
      | FM-Due to external Source				|
      | FM-Name match algorithm discrepancy		|
      | Other									|
      | TM-Matching PEP							|
      | TM-Matching RCA							|
      | TM-Regulatory List Entry				|
      | TM-Custom List Entry					|
      | TM-AKA of SDN							|
      | TM-Due to external Source				|
      | TM-Secondary identifiers matching		|
    And I update the following and click on the Save Button:
      | Field                     | Field Value					  |
      | Outcome Comment           | Test Comment				  |
      | Outcome			          | FM-Individual not Entity      |
      | Exclusion List	          | <Depends on match selected>	  |
      | Navigate to Alert Details | <checkbox is un-ticked>       |
    Then The Outcome And Reason for SAN and PEP Alert screen appears and the Success Message: "CFG-20009 - Workflow action completed." is shown
    And I go Back to the Alert Details page
    And I verify in Individual Score Section that "the selected" detection has "Excluded" = Yes and the expected "Outcome" & "Outcome Comment" values
    And the Audit Logs Table shows an entry for the workflow action Outcome and Reason Mass with all fields populated correctly
    And I verify that the Excluded Match is added into List Data section of the Exclusion List

    Examples:
      | USER            	      | STATUS				    |
      | wlminvestigator 	      | New					    |
      | wlmsupervisor		      | Awaiting Information	|
      | sanpepsupervisor 	      | Referred				|
      | sanpepinvestigator        | Reopened                |
      | sanpepseniorinvestigator  | Suspected               |


  Scenario Outline: Perform Mass Outcome For Selected Matches Action (all matches) for SAN & PEP Alert for "Do not add to the Exclusion List" and when there is a True Match
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert for Subject: "Customer" with "2" Matches against the same watchlist in All Matches Section and Status: "<STATUS>"
    And I click on the first Alert ID to go to Alert Details Page
    When I click on the Outcome Button in the All Matches Section
    And "Outcome And Reason for SAN and PEP" screen appears
    And I tick the check box of "2" Matches
    And I click on the Mass Outcome For Selected Matches Button
    And A pop up window appears with title "Outcome"
    And I take note of the available Exclusion List present in the dropdown
    And I update the following and click on the Save Button:
      | Field                     | Field Value						|
      | Outcome Comment           | Test Comment					|
      | Outcome			          | TM-Custom List Entry  			|
      | Exclusion List	          | <Depends on the match selected>	|
      | Navigate to Alert Details | <checkbox is ticked>            |
    Then the following validation error message is displayed : "WRN5594 - You have selected the True Match Outcome value and Exclusion Lists for one of match(s). This not allow to proceed."
    And I tick the check box of "2" Matches
    And I click on the Mass Outcome For Selected Matches Button
    And I update the following and click on the Save Button:
      | Field                     | Field Value						  |
      | Outcome Comment           | Test Comment					  |
      | Outcome			          | TM-Custom List Entry  			  |
      | Exclusion List	          | Do not add to the Exclusion List  |
      | Navigate to Alert Details | <checkbox is ticked>              |
    Then The Alert Details page appears and the Success Message: "CFG-20009 - Workflow action completed." is shown
    And I verify in All Matches section that "the selected" Match has "Excluded" = No and the expected "Outcome" & "Outcome Comment" values
    And the Alert STATUS remains unchanged
    And the Audit Logs Table shows an entry for the workflow action Outcome and Reason Mass with all fields populated correctly
    And I verify that the Excluded Match is "NOT" added into List Data section of the Exclusion List noted above

    Examples:
      | USER            	      | STATUS				    |
      | wlminvestigator 	      | New					    |
      | wlmsupervisor		      | Awaiting Information	|
      | sanpepsupervisor 	      | Referred				|
      | sanpepinvestigator        | Reopened                |
      | sanpepseniorinvestigator  | Suspected               |


  Scenario Outline: Perform Mass Outcome For Selected Matches Action (partial match) for SAN & PEP Alert for "Do not add to the Exclusion List" and when there is a False Match
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert for Subject: "Customer" with more than "1" Match in All Matches Section and Status: "<STATUS>"
    And I click on the first Alert ID to go to Alert Details Page
    When I click on the Outcome Button in the All Matches Section
    And "Outcome And Reason for SAN and PEP" screen appears
    And I tick the check box of "2" Matches having different Lists
    And I click on the Mass Outcome For Selected Matches Button
    And A pop up window appears with title "Outcome"
    And I update the following and click on the Save Button:
      | Field                     | Field Value						  |
      | Outcome Comment           | Test Comment					  |
      | Outcome			          | FM-Due to external Source		  |
      | Exclusion List	          | Do not add to the Exclusion List  |
      | Navigate to Alert Details | <checkbox is un-ticked>           |
    Then The Outcome And Reason for SAN and PEP Alert screen appears and the Success Message: "CFG-20009 - Workflow action completed." is shown
    And I go Back to the Alert Details page
    And I verify in All Matches section that "the selected" Match has "Excluded" = No and the expected "Outcome" & "Outcome Comment" values
    And the Alert STATUS remains unchanged
    And the Audit Logs Table shows an entry for the workflow action Outcome and Reason Mass with all fields populated correctly
    And I verify that the Excluded Match is "NOT" added into List Data section of the Exclusion List noted above

    Examples:
      | USER            	      | STATUS				    |
      | wlminvestigator 	      | New					    |
      | wlmsupervisor		      | Awaiting Information	|
      | sanpepsupervisor 	      | Referred				|
      | sanpepinvestigator        | Reopened                |
      | sanpepseniorinvestigator  | Suspected               |

  Scenario Outline: Perform Mass Outcome For Selected Matches Action (partial match) for SAN & PEP Alert and select incorrect Exclusion List
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert for Subject: "Customer" with more than "1" Matches against different watchlist in All Matches Section and Status: "<STATUS>"
    And I click on the first Alert ID to go to Alert Details Page
    When I click on the Outcome Button in the All Matches Section
    And "Outcome And Reason for SAN and PEP" screen appears
    And I tick the check box of "2" Matches
    And I click on the Mass Outcome For Selected Matches Button
    And A pop up window appears with title "Outcome"
    And I update the following and click on the Save Button:
      | Field                     | Field Value						        |
      | Outcome Comment           | Test Comment					        |
      | Outcome			          | FM-Individual not Entity		        |
      | Exclusion List	          | <Select different list from the match>  |
      | Navigate to Alert Details | <checkbox is un-ticked>                 |
    Then a Error Message: "WRN5577 - Selected exclusion list is incorrect for one of selected matches. Change exclusion list or select different set of matches." is shown

    Examples:
      | USER            	      | STATUS				    |
      | wlminvestigator 	      | New					    |
      | wlmsupervisor		      | Awaiting Information	|
      | sanpepsupervisor 	      | Referred				|
      | sanpepinvestigator        | Reopened                |
      | sanpepseniorinvestigator  | Suspected               |

  Scenario Outline: Perform Mass Outcome For Selected Matches Action for SAN & PEP Alert and select 2 Matches with different Lists
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert for Subject: "Customer" with more than "1" Matches against different watchlist in All Matches Section and Status: "<STATUS>"
    And The Alert should have Matches with below Lists :
      | EU List   |
      | OFAC List |
      ### SQL :  select ah.alert_identifier, ar.reason_excluded_flag, ar.reason_raised_on_list_name, ar.reason_group, ar.reason_name, ar.reason_check_reason,am.row_key, am.alert_match_data_count
      # from alert_header ah join alert_reasons ar on ah.alert_key=ar.alert_key join  alert_match am on
      #ar.reason_src_unique_id=am.id join alert_match_data amd on am.id=amd.alert_match_id where ah.datasource_name = 'Subject' and ah.subject_source = 'CUSTOMER'
      #and ah.ww_status_active_flag = 'Y' and ar.reason_name in ('EU list' , 'OFAC list') order by ah.alert_identifier
    And I click on the first Alert ID to go to Alert Details Page
    When I click on the Outcome Button in the All Matches Section
    And "Outcome And Reason for SAN and PEP" screen appears
    And I tick the check box of "2" Matches having different Lists
    And I click on the Mass Outcome For Selected Matches Button
    And A pop up window appears with title "Outcome"
    And I update the following and click on the Save Button:
      | Field                     | Field Value						        |
      | Outcome Comment           | Test Comment					        |
      | Outcome			          | FM-Individual not Entity		        |
      | Exclusion List	          | <Select any of the list>                |
      | Navigate to Alert Details | <checkbox is un-ticked>                 |
    Then a Error Message: "WRN5577 - Selected exclusion list is incorrect for one odd selected matches. Change exclusion list or select different set of matches." is shown

    Examples:
      | USER            	      | STATUS				    |
      | wlminvestigator 	      | New					    |
      | wlmsupervisor		      | Awaiting Information	|
      | sanpepsupervisor 	      | Referred				|
      | sanpepinvestigator        | Reopened                |
      | sanpepseniorinvestigator  | Suspected               |


  Scenario Outline: Perform Outcome Reason Action (all matches) for SAN & PEP Alert with Other -'REASON' and selecting Exclusion list
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert for Subject: "Customer" with "2" Matches against the same watchlist in All Matches Section and Status: "<STATUS>"
    And I click on the first Alert ID to go to Alert Details Page
    When I click on the Outcome Button in the All Matches Section
    And "Outcome And Reason for SAN and PEP" screen appears
    And I tick the check box of "2" Matches
    And I click on the Mass Outcome For Selected Matches Button
    And A pop up window appears with title "Outcome"
    And I update the following and click on the Save Button:
      | Field                     | Field Value						  |
      | Outcome Comment           | Test Comment					  |
      | Outcome			          | Other                   		  |
      | Exclusion List	          | <Depends on match selected>		  |
      | Navigate to Alert Details | <checkbox is ticked>           	  |
    Then a Success Message is shown: "CFG-20009 - Workflow action completed."
    And I verify that the Alert Status is "Disproved" in the Key Actions section
    And I verify in All Matches section that "the selected" Match has "Excluded" = Yes and the expected "Outcome" & "Outcome Comment" values
    And the Audit Logs Table shows an entry for the workflow action Outcome and Reason Mass with all fields populated correctly
    And I verify that the Excluded Match is added into List Data section of the Exclusion List

    Examples:
      | USER            	      | STATUS				    |
      | wlminvestigator 	      | New					    |
      | wlmsupervisor		      | Awaiting Information	|
      | sanpepsupervisor 	      | Referred				|
      | sanpepinvestigator        | Reopened                |
      | sanpepseniorinvestigator  | Suspected               |


  Scenario Outline: Perform Outcome Reason Action (all matches) for SAN & PEP Alert with only FM -'REASON'
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert for Subject: "Customer" with "2" Matches against the same watchlist in All Matches Section and Status: "<STATUS>"
    And I click on the first Alert ID to go to Alert Details Page
    When I click on the Outcome Button in the All Matches Section
    And "Outcome And Reason for SAN and PEP" screen appears
    And I tick the check box of "2" Matches
    And I click on the Mass Outcome For Selected Matches Button
    And A pop up window appears with title "Outcome"
    And I update the following and click on the Save Button:
      | Field                     | Field Value						  |
      | Outcome Comment           | Test Comment					  |
      | Outcome			          | FM-Due to external Source		  |
      | Exclusion List	          | Do not add to the Exclusion List  |
      | Navigate to Alert Details | <checkbox is ticked>        	  |
    Then a Success Message is shown: "CFG-20009 - Workflow action completed."
    And I verify that the Alert Status is "Disproved" in the Key Actions section
    And I verify in All Matches section that "All" Matches have "Excluded" = No and the expected "Outcome" & "Outcome Comment" values
    And the Audit Logs Table shows an entry for the workflow action Outcome and Reason Mass with all fields populated correctly
    And I verify that the Excluded Match is "NOT" added into List Data section of the Exclusion List noted above

    Examples:
      | USER            	      | STATUS				    |
      | wlminvestigator 	      | New					    |
      | wlmsupervisor		      | Awaiting Information	|
      | sanpepsupervisor 	      | Referred				|
      | sanpepinvestigator        | Reopened                |
      | sanpepseniorinvestigator  | Suspected               |


  Scenario Outline: Perform Outcome Action for inactive SAN & PEP Alert - Negative Testing
    Given I login to the Netreveal Application as User "<USER>"
    And I go to Group Work > "All Alerts"
    And I search for a SAN & PEP alert for Subject: "Customer" with more than "1" Match in All Matches Section and Status: "<STATUS>"
    When I click on the first Alert ID to go to Alert Details Page
    Then I should not see the Outcome button active

    Examples:
      | USER            	      | STATUS				    |
      | wlminvestigator 	      | Disproved			    |
      | wlmsupervisor		      | Linked              	|
      | sanpepsupervisor 	      | Confirmed				|


#SQL Query: To search for a SAN & PEP alert for Subject: "Customer" with more than "1" Match in All Matches Section
#select * from alert_header where WW_STATUS_CODE in (select code from workflow_statuses where name='New')
#and SUBJECT_SOURCE = 'CUSTOMER' and SOURCE_SYSTEM='WLM BATCH' and REASON_COUNT>'1';
	  
#Test Cases updated/created:
#WM-831: WLM Sanctions&PEP Alert Workflow - BO Outcome Action
#WM-1515: Outcome And Reason for SAN and PEP: Layout, Buttons, Data Population