 #mvn clean verify -Dcucumber.filter.tags=" @23_ReopenCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

 @Wlm
 @OOTB_WLM
 @WlmAlerts
 @WlmTf
 @WlmTfAlerts
 @23_ReopenCase
 @TESTAUTOAI-682

 Feature: WLM - TF - 023 - Alert - Reopen Closed Case with linked transactions

   Background:
     Given I open NetReveal Environment

   Scenario Outline: Reopen Closed case with linked alerts
     When I log into NetReveal as "<user>"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I am providing and submitting a search criteria on All Alerts:
       | field           | value                 |
       | Type/Sub-Type   | Transaction Filtering |
       | Date From       | 01/01/2000            |
       | Active/Inactive | Inactive              |
       | Status          | Linked Closed         |
     And I reset result view on All Alerts Page
     And I select the first not locked alert on All Alerts Page
     And I select the Alert Details subpage on the Alert Details page
     And I select the Case ID on the Alert Details subpage
     And I select key action "Re-Open" on Case Details Page
     And I enter the comment on Action Comment Section on Case Details Page
     Then I assert that Workflow completion success message is visible on Case Details Page
     And I assert that first alert in Current Alerts tab has status "Linked" on Case Details Page

     Examples:
       | user  |
       | admin |