#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1879" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1879
@wlm_regression
@full_regression
@ab_testing
Feature: [VMNRUPGRX-1879] - WLM Alert -Audit logs are not updating fully once Reopened and updating the status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify alert count for given CUSTOMER_ID in WLM_PEP domain with reason PEP
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I execute the following query and get a customer id
      | SELECT CUSTOMER_SOURCE_REF_ID, COUNT(ALERT_KEY) FROM ALERT_HEADER ah WHERE ah.WW_DOMAIN_CODE='WLM_PEP' AND ah.WW_STATUS_ACTIVE_FLAG = 'Y' AND ah.FIRST_REASON = 'PEP' GROUP BY CUSTOMER_SOURCE_REF_ID HAVING COUNT(ALERT_KEY)>1 |
    And I click element by id: "VMWLM_AlertsSearch_LinkedTo_Static_1"
    And I enter the remembered customerId into the field with xpath "//*[@id="VMWLM_AlertsSearch__VMWLM_AlertsSearch_SubjectID_1"]"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |

    And I filter results by "Check Reason" column with "PEP" value
    And I select the first not locked alert on All Alerts Page
    And I select key action "Match" on Alert Details Page
    And I select key action "True - Inside PEP" on Alert Details Page
    And I continue last action by clicking Save on Alert Details Page
    And I go to the the Audit Log on Alert Details Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page


    When I open alert in status "Active" on All Alerts Page
    And I select key action "True - Inside PEP" on Alert Details Page
    And I continue last action by clicking Save on Alert Details Page
    And I go to the the Audit Log on Alert Details Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action                                           |
      | Open WLM Alert Flag on Subject has been set to N |

    Examples:
      | user         |
      | test_lpe_inv |
#      | test_lpe_mgr       |
#      | test_lpe_risksymgr |
#      | test_lpe_fraudtech |
#      | test_lpe_supr      |
#      | test_lpe_snrinv    |