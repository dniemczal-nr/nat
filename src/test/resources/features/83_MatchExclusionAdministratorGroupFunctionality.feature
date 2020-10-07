  #mvn clean verify -Dtags="@83" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0732 -Dheadless=true
  #mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@83" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@EBE000320-2722
@ignore
@NetReveal
@P2
@83
@EBE000320-2728

Feature: Verify that Normalization and Match Exclusion functionality is working properly

  Background:
    Given I open NetReveal Environment

  @83-helper
  Scenario: Make sure that Match Exclusion Administrator is added to admin user
    When I log into NetReveal as "admin"
    And I am on Main Menu
    When I open menu item: "Administration->Authentication->Create User"
    And I fill and submit fields on Create User page:
      | field            | value                              |
      | Username         | qa_match_exclusion_administrator_2 |
      | Password         | Password123!                       |
      | Confirm Password | Password123!                       |
      | First Name       | qa_match_exclusion                 |
      | Last Name        | administrator_2                    |
      | Home Page        | 02                                 |
      | Time Zone        | Poland, 1:0 GMT                    |
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I search and open user details for "qa_match_exclusion_administrator_2" on User List page
    And I go to tab with label "Groups" on User Details page
    And I assign groups to "qa_match_exclusion_administrator_2" user on User Details page
    And I am on Main Menu
    And I log out

  @83-helper2
  Scenario: Add to user Match Exclusion Administrator role
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Users"
    And I search and open user details for "qa_match_exclusion_administrator_2" on User List page
    And I open the Roles tab
    And I add user role with values - Role: "Match Exclusion Administrator", Domain: "Filtering Transactions", Organization Unit: "Nordea Group"
    And I am on Main Menu
    And I log out

  @83-1
  @Positive
  Scenario: Check if on the Normalization Rule Sets screen buttons to Add, Delete Global & Specific rule sets are visible
    When I log into NetReveal as "qa_match_exclusion_administrator_2"
    And I am on Main Menu
    When I open menu item: "Watchlist Manager->Administration->Text Normalization Rule Sets"
    Then I assert that screen ID of the page contains: "sys_norm_screen_RuleSetSearch"
    And I assert that buttons with following labels are present on Common NetReveal screen:
      | Add                |
      | Delete Global      |
      | Specific rule sets |
    And I am on Main Menu
    And I log out

  @83-2
  @Positive
  Scenario: Check if on the Rule Set Details page fields are editable
    When I log into NetReveal as "qa_match_exclusion_administrator_2"
    And I am on Main Menu
    When I open menu item: "Watchlist Manager->Administration->Text Normalization Data Source Rules"
    Then I assert that screen ID of the page contains: "sys_norm_screen_DataSourceSearch"
    When I select "SWIFT" from Select Data Source dropdown on Text Normalization Data Source Rules screen
    And I click on link with text: "SWIFT"
    Then I assert that screen ID of the page contains: "sys_norm_screen_RuleSetDetails"
    When I select "Filtering Transactions" from Domain dropdown on Rule Set Details screen
    And I assert that Rule Name field is editable in Normalization Rules section on Rule Set Details screen
    And I am on Main Menu
    And I log out

  @83-3
  @Positive
  Scenario: Check if on the Rule Set Details page icons Unlink, Delete are visible, check if Edit check box is visible for Normalization Rules
    When I log into NetReveal as "qa_match_exclusion_administrator_2"
    And I am on Main Menu
    When I open menu item: "Watchlist Manager->Administration->Text Normalization Rule Sets"
    Then I assert that screen ID of the page contains: "sys_norm_screen_RuleSetSearch"
    When I click on link with text: "SWIFT"
    Then I assert that the title of the page contains: "Rule Set Details"
    Then I assert that buttons with following labels are present on Common NetReveal screen:
      | Add New Rule       |
      | Link Existing Rule |
      | Update             |
      | Unlink             |
      | Delete             |
    And I assert that checkbox is present in a Normalization Rules table row on Rule Set Details screen
    And I am on Main Menu
    And I log out

  @83-4
  @Positive
  Scenario: Check if on the Text Normalization Watch List Rules screen buttons Rebuild Indexes, Add Link, Add Variant Link, Add Filter are visible
    When I log into NetReveal as "qa_match_exclusion_administrator_2"
    And I am on Main Menu
    When I open menu item: "Watchlist Manager->Administration->Text Normalization Watch List Rules"
    Then I assert that screen ID of the page contains: "sys_norm_screen_WatchListSearch"
    When I select "FACTIVA PFA" from Watch List dropdown and submit on Text Normalization Watch List Rules screen
    Then I assert that buttons with following labels are present on Common NetReveal screen:
      | Rebuild Indexes  |
      | Add Variant Link |
      | Add Filter       |
    And I assert that "2" buttons with label "Add Link" are present on Common NetReveal screen
    And I am on Main Menu
    And I log out

  @83-5
  @Positive
  Scenario: Check if on the Text Normalization Data Source Rules screen buttons Add Link, Add Variant Link, Add Filter are visible
    When I log into NetReveal as "qa_match_exclusion_administrator_2"
    And I am on Main Menu
    When I open menu item: "Watchlist Manager->Administration->Text Normalization Data Source Rules"
    Then I assert that screen ID of the page contains: "sys_norm_screen_DataSourceSearch"
    When I select "SWIFT_MX" from Select Data Source dropdown on Text Normalization Data Source Rules screen
    Then I assert that buttons with following labels are present on Common NetReveal screen:
      | Add Variant Link |
      | Add Filter       |
    And I assert that "2" buttons with label "Add Link" are present on Common NetReveal screen
    And I am on Main Menu
    And I log out

  @83-6
  @Positive
  Scenario: Check if on the Match Exclusion Rules Screen Add button is enabled
    When I log into NetReveal as "qa_match_exclusion_administrator_2"
    And I am on Main Menu
    When I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Rules"
    Then I assert that "Add Rule Set" button is enabled and is displayed on Common NetReveal screen
    And I am on Main Menu
    And I log out

  @83-7
  @Positive
  Scenario: Check if on the Match Exclusion Groups page the Add button is enabled
    When I log into NetReveal as "qa_match_exclusion_administrator_2"
    And I am on Main Menu
    When I open menu item: "Watchlist Manager->Match Exclusion->Match Exclusion Groups"
    Then I assert that "Add Group" button is enabled and is displayed on Common NetReveal screen
    And I assert that "Unlink selected Rules from Group" button is enabled and is displayed on Common NetReveal screen
    And I am on Main Menu
    And I log out