#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-1873 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa.ui.1.fs.caws.local -Dapplication.port=9080 -Dapplication.environment=snb_qa93


@SSSMP1VUIO-1873

@snb_apps_93
@snb_apps_93_1.9.0
@snb_apps_93_003

Feature: SSSMP1VUIO-1873 Receive a SWIFT Message then make a search first on All Alerts, then on Alert Details and confirm the content of the new field

  Background:
    Given I open NetReveal Environment
    When I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-1873_SWIFTMessage.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"

  Scenario: SNB: Verify I can login and access to all alerts page, make a search and check the content of the section, assign an alert, then search for it on My Alerts
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I am providing and submitting a search criteria in WLM view on All Alerts (optimized):

      | field                           | value                      |
      | Alert ID                        | %W%                        |
      | Unique Message Reference        | #1873#2#3#4#1873           |
    And I filter results by "Realtime Message ID" column with "#1873#2#3#4#1873" value
    And I filter results by "Type/Sub-Type" column with "Compliance" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    #And I see value: "X" in column: "Number of Matches" in row: "1" in section name: "Matching Alerts"
    And I wait here for: "1" seconds
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    Then I assert that I can see any element with the following texts
      | Number of Matches             |
    #And I see value: "3" in field: "pairRight fieldspan_SNB_WLM_AlertDetails_NumOfMatches"

