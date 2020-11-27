#mvn clean verify -Dcucumber.filter.tags="@D3_08_NoWritingAlertsPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealIsp
@NetRevealD3
@D3_08_NoWritingAlertsPermission

Feature: D3 - 08 - No writing Alerts Permission

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user without permissions have no writing permission to alerts
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I am providing and submitting a search criteria on Transactions Page:
      | field          | value              |
      | Transaction Id | TXN-NUM-1-20090105 |
    And I select the first available Transaction on Transactions Page
    And I navigate to "Alerts" tab on Transaction Details Page
    And I select the first available alert on Transaction Details Page
    Then I assert that save button is not present on Alert Details Page
    Then I assert that key actions section is empty on Alert Details Page
    Then I assert that note can not be added to Alert on Alert Details Page
    When I navigate to "Task" tab on Alert Details Page
    Then I assert that task can not be added to Alert on Alert Details Page
    When I navigate to "Subjects" tab on Alert Details Page
    Then I assert that "Customer" can not be linked to Alert in Subjects tab on Alert Details Page
    When I navigate to "Employees" Tab in Subjects Tab on Alert Details Page
    Then I assert that "Employee" can not be linked to Alert in Subjects tab on Alert Details Page
    When I navigate to "Counterparties" Tab in Subjects Tab on Alert Details Page
    Then I assert that "Counterparty" can not be linked to Alert in Subjects tab on Alert Details Page
    When I navigate to "Other Associated Parties" Tab in Subjects Tab on Alert Details Page
    Then I assert that "Associated Party" can not be linked to Alert in Subjects tab on Alert Details Page
    When I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Alert Details Page
    Then I assert that "Account" can not be linked to Alert in Entity tab on Alert Details Page
    And I navigate to "Cards" Tab in Entities Tab on Alert Details Page
    Then I assert that "Card" can not be linked to Alert in Entity tab on Alert Details Page
    And I navigate to "Transactions" Tab in Entities Tab on Alert Details Page
    Then I assert that "Transaction" can not be linked to Alert in Entity tab on Alert Details Page
    And I navigate to "CB Transactions" Tab in Entities Tab on Alert Details Page
    #Then I assert that "CB Transaction" can not be linked to Alert in Entity tab on Alert Details Page
    And I navigate to "Events" Tab in Entities Tab on Alert Details Page
    Then I assert that "Event" can not be linked to Alert in Entity tab on Alert Details Page
    When I navigate to "Content" tab on Alert Details Page
    Then I assert that File can not be add to Alert in Content tab on Alert Details Page
    Then I assert that note can not be added to Alert on Alert Details Page
    And I navigate to "Email" Tab in Content Tab on Alert Details Page
#    Then I assert that Email can not be send in Content tab on Alert Details Page
    And I navigate to "Commentary" Tab in Content Tab on Alert Details Page
    Then I assert that note can not be added to Alert on Alert Details Page
    Then I assert that Email can not be send in Content tab on Alert Details Page
    Then I assert that Notification can not be send in Content tab on Alert Details Page

    Examples:
      | user                             |
      | kyc fi l1 analyst                |
#      | kyc fi competence center manager |
#      | organizzazione                   |
#      | kyc fi qa team                   |