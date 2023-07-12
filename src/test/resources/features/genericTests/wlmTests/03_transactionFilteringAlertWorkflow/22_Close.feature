 #mvn clean verify -Dcucumber.filter.tags=" @22_CloseCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

 @Wlm
@OOTB_WLM
 @WlmAlerts
 @WlmTf
 @WlmTfAlerts
 @22_CloseCase
 @TESTAUTOAI-681

 Feature: WLM - TF - 022 - Alert - Close Case with linked transaction (affects alert status)

   Background:
     Given I open NetReveal Environment

   Scenario Outline: Close Case with linked alerts (affects alert status)
     When I log into NetReveal as "<user>"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I am providing and submitting a search criteria on All Alerts:
       | field           | value                 |
       | Type/Sub-Type   | Transaction Filtering |
       | Date From       | 01/01/2000            |
       | Active/Inactive | Active                |
       | Status          | Linked                |
     And I select the first not locked alert on All Alerts Page
     And I select the Alert Details subpage on the Alert Details page
     And I select the Case ID on the Alert Details subpage
     And I select key action "Close" on Case Details Page
     And I enter the comment on Action Comment Section on Case Details Page
     Then I assert that Workflow completion success message is visible on Case Details Page
     When I reset result view on Case Details Page
     Then I assert that first alert in Current Alerts tab has status "Linked Closed" on Case Details Page

     Examples:
       | user  |
       | admin |