@NetRevealAxaUs
@WLMApps
@WLM-7135
@DomainsSpecificUsers
@DomainSpecificRoles
@DomainSpecificPermissions

Feature: Creating Permission Roles, User groups for the WLM Domains

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify domain specific user, groups, and roles
    Given I log into NetReveal as "admin"
    And I am on Main Menu
    When I open menu item: "Administration->Authentication->Users"
    And I search for the "<USER>" and click on User Page
    And I go to tab with label "Groups" on User Details page
    Then Respective "<GROUP>" should be assigned in the Member of Section of User
    When I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I search for the "<GROUP>" and click on Group Page
    And I go to tab with label "Roles" on Group page
    Then Respective "<ROLE>" is displayed for the selected group on Roles Page

    Examples:
      | USER     					| GROUP         									| ROLE                       	|
      | tfinvestigator			    | Transaction Filtering Investigation Group 		| TF Investigator				|
      | tfseniorinvestigator		| Transaction Filtering Senior Investigation Group 	| TF Senior Investigator		|
      | tfsupervisor				| Transaction Filtering Supervisor Group 			| TF Supervisor 				|
      | sanpepinvestigator		    | Sanction & PEP Investigation Group 				| San & PEP Investigator		|
      | sanpepseniorinvestigator	| Sanction & PEP Senior Investigation Group 		| San & PEP Senior Investigator	|
      | sanpepsupervisor			| Sanction & PEP Supervisor Group 					| San & PEP Supervisor 			|


    #Not sure why but I think that this work for admin admin only it could be due to some kind of permission or roles

  Scenario Outline: Verify TF users should be able to access only TF screens
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I provide and submit a search criteria on All Alerts page:
      | field         | value                  |
      | Date From     | 01/10/2009             |
      | Type/Sub-Type | Filtering Transactions |
      | Data Source   | <DATA_SOURCE>          |
      | Alert Source  | <SOURCE>               |
    Then Listed alert should have "<DATA_SOURCE>" and "<SOURCE>" values in search result row on All Alerts Page
    When I click on first alert id link on All Alerts page
    Then The Key Action buttons should be enabled on the Alert Details Page

    Examples:
      | USER   	   	   		    | SOURCE          | DATA_SOURCE       |
      | tfinvestigator    		| Batch           | SWIFT             |
      | tfseniorinvestigator	| Batch           | SWIFT_MX          |
      | tfsupervisor 	   		| Real Time       | SWIFT             |
      | tfinvestigator    		| Real Time       | SWIFT_MX          |
      | tfseniorinvestigator	| Single Lookup   | SWIFT             |
      | tfsupervisor 	   		| Single Lookup   | SWIFT_MX          |


  Scenario Outline: Verify TF users should not be able to access the and perform workflow actions on San & PEP Alerts
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And Select "Data Source" does "not display" the following values as an option in the dropdown
      | Subject                 |
    And Select "Type/Sub Type" does "not display" the following values as an option in the dropdown
      | Sanctions & PEP			|

    Examples:
      | USER   	   	   		    |
      | tfinvestigator    		|
      | tfseniorinvestigator	|
      | tfsupervisor 	   		|


  Scenario Outline: Verify San & PEP users should be able to access only Sanctions & PEP screens
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I provide and submit a search criteria on All Alerts page:
      | field         | value                  |
      | Date From     | 01/10/2009             |
      | Type/Sub-Type | Sanctions & PEP        |
      | Data Source   | <DATA_SOURCE>          |
      | Alert Source  | <SOURCE>               |
    Then Listed alert should have "<DATA_SOURCE>" and "<SOURCE>" values in search result row on All Alerts Page
    And I click on first alert id link on All Alerts page
    And The Key Action buttons should be enabled on the Alert Details Page

    Examples:
      | USER   	   	   		        | SOURCE          | DATA_SOURCE      |
      | sanpepinvestigator    		| Batch           | Subject          |
      | sanpepseniorinvestigator	| Batch           | Subject          |
      | sanpepsupervisor	        | Single Lookup   | Subject          |
      | sanpepinvestigator 	   		| Single Lookup   | Subject          |


  Scenario Outline: Verify San & PEP users should not be able to access the and perform actions on TF Alert Screens
    Given I log into NetReveal as "<USER>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And Select "Data Source" does "not display" the following values as an option in the dropdown
      | SWIFT					|
      | SWIFT_MX				|
    And Select "Type/Sub Type" does "not display" the following values as an option in the dropdown
      | Filtering Transactions	|

    Examples:
      | USER   	   	   			    |
      | sanpepinvestigator    		|
      | sanpepseniorinvestigator	|
      | sanpepsupervisor 	   		|

#Additional manual verification:
#Check the "HOME_PAGE" screen so that only TF users can only see TF Alerts & Cases
#and SAN & PEP users can only see Sanctions & PEP Alerts & Cases