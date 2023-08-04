##mvn clean verify -Dtags="@146" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.155 -Dapplication.port=9090 -DisCurrentIterationDelta=true -DcurrentIterationNumber=44
#
#@Css
#@FacpCss
#@CssPostProcessingPoorQualityReduction
#@146
#@Sanity
#@Sanity146
#@EBE000320-7060
#@EbBE00320-7069
#
#Feature: 146 - CSS - Post processing to reduce poor quality alerts for individuals
#
#  Background:
#    Given I open NetReveal Environment
#
#  Scenario Outline: 146 - CSS - User matching quality is improved by correct false alerts exclusion
#
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    When I switch to CSS Watchlist Manager view on All Alerts page
##    And I search for alert with "<customerName>" on All Alerts Page
#    Then I search for alert with "<expectedCustomerId>" on All Alert Page
#    When I open the first not locked alert from the search results list on All Alerts screen
#    Then I assert that Customer Unique Id is matching the "<expectedCustomerId>" on the Alert Details Page
#    Then I assert that match exclusion flags are correct for customer on Alert Details Page
#    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
#      | Action       | From Status     | To Status      |
#      | <Key action> | <Status Before> | <Status After> |
#
#    Examples:
#      | User Role | expectedCustomerId            | customerName                  | Key action | Status Before | Status After |
##      | admin     | RT_UQID_CUST_7396_6_Mugabe    | Robert Frank Mugabe           | Close      | L1 New        | L1 Closed    |
#      | admin     | RT_UQID_CUST_7396_6_Al_Sahaf  | Mohamed Al Sahaf              | Outcome    | L1 New        | L1 New       |
#      | admin     | RT_UQID_CUST_7396_6_Il_Sahaf  | Mohamed Il Sahaf              | Outcome    | L1 New        | L1 New       |
##      | admin     | RT_UQID_CUST_7396_6_Al-Jaburi | Mishan Rakin Thamin Al-Jaburi | Outcome    | L1 New        | L1 New       |