#mvn clean verify -Dtags="@SendTestMessage" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SEPA
@SendTestMessage
Feature: Verification of the detection checks connected with index ofac_name

  Scenario Outline:
    # Given I open NetReveal Environment
    # And I log into NetReveal as "admin"
    # And I am on Main Menu
    # Given I have a test message <message> available in SVN
    # And I open menu item: "Services Manager->Send Test Message"
    # When I send this <message> through NetReveal
    # And The message gets successfully processed
    # Then I found match's entry with transaction reference: <transaction reference> and check name: <check name> in database
    # And I see that the match with transaction reference: <transaction reference> was created against index: <index>
    # When I am on Main Menu
    # And I open menu item: "Group Work->Transaction Worklist"
    # And I search for an alert with the Transaction Reference: <transaction reference>
    # Then Searched alert <transaction reference> is displayed in Selected Transactions section
    # When I click on the searched alert hyperlink containing <transaction reference>
    # Then I see a match in the All Matches section with <check name> in Check Name column
    # And I see that <match text> highlighted in yellow in the match's entry
    # When I see file <filename> in SVN
    When I send this <filename> through NetReveal SVN
    # And The message gets successfully processed

    Examples:
      | filename                  | message          | transaction reference | check name | match text | index   |
      | testMessageTestAutomation | c:/temp/temp.txt | TEST001               | 39_EU_na   | Salih al   | eu_name |