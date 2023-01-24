#mvn clean verify -Dcucumber.filter.tags="ZICGEP-47" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmAlerts
@WlmSanAndPepAndAM
@WlmSanAndPepAndAmAlerts
@ZICGEP-47

Feature: WLM - SP - 047 - Alert - Mass Actions

  Background:
    Given I open NetReveal Environment

  @ZICGEP-47a

  Scenario Outline: Verify if "Request Information" and "Check Quality" mass actions are displayed correctly for 1st Line Investigator users
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 17/12/2022 |
    And I apply the following filters in WLM result view on All Alerts:
      | field              | value                           |
      | TypeSubType Filter | Sanctions & PEP & Adverse Media |
      | Status Filter      | New                             |
    And I select and remember multiple available checkbox on All Alerts Page
    And I select "SanAndPepAndAm" from mass Key Actions dropdown on on All Alerts Page
    Then I assert that I can see action "Request Information" to choose on Mass Action popup on All Alerts Page
    And I assert that I cannot see action "Check quality" to choose on Mass Action popup on All Alerts Page

    Examples:
      | user  |
      | admin |
#    |    test_master_1l_investigator   |

  @ZICGEP-47b

  Scenario Outline: Verify if "Request Information" and "Check Quality" mass actions are displayed correctly for 2nd Line Compliance users
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 17/12/2022 |
    And I apply the following filters in WLM result view on All Alerts:
      | field              | value                           |
      | TypeSubType Filter | Sanctions & PEP & Adverse Media |
      | Status Filter      | New                             |
    And I select and remember multiple available checkbox on All Alerts Page
    And I select "SanAndPepAndAm" from mass Key Actions dropdown on on All Alerts Page
    Then I assert that I can see action "Request Information" to choose on Mass Action popup on All Alerts Page
    And I assert that I can see action "Check quality" to choose on Mass Action popup on All Alerts Page

    Examples:
      | user  |
      | admin |
#    |    test_master_2l_compliance |

  @ZICGEP-47c
  Scenario Outline: Verify if "Request Information" mass action without reassigning user works properly
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      #| Active/Inactive | Active     | searching on DEV1 does not work with this criteria
      | Date From | 17/12/2020 |
    And I apply the following filters in WLM result view on All Alerts:
      | field              | value                           |
      | TypeSubType Filter | Sanctions & PEP & Adverse Media |
      | Status Filter      | New                             |
    And I select and remember multiple available checkbox on All Alerts Page
    And I select "SanAndPepAndAm" from mass Key Actions dropdown on on All Alerts Page
    And I continue mass action choosing action "Request Information" and reason "Information Requested" on All Alerts Page
    And I continue mass action clicking Save in Mass Action Popup on All Alerts Page
    And I click save on All Alerts Page
    Then I assert that Validation Error message "Comment is mandatory" is visible on All Alert Page
    When I continue mass action filling Comment in Mass Action Popup on All Alerts Page
    And I continue mass action clicking Save in Mass Action Popup on All Alerts Page
    And I click save on All Alerts Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search first remembered Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I assert that Alert status is "Information Requested" on Alert Details Page
    And I assert that Key Action "False" is present on Alert Details Page
    And I assert that Key Action "Potential (4-eyes)" is present on Alert Details Page
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    And I store all entries from Audit Logs tab on Alert Details Page
    #ZICGEP-263 - there is OOTB bug now
    Then I assert that there is a row in Audit Logs tab with the following values on Alert Details Page:
      | field        | value                                 |
      | Status       | Information Requested                 |
      | Comment      | Changing Alert Status*UserID*Comment* |
      | Action       | Request Information                   |
      | Performed By | <userSystemName>                      |
      | Reason       | Information Requested                 |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search second remembered Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I assert that Alert status is "Information Requested" on Alert Details Page
    And I assert that Key Action "False" is present on Alert Details Page
    And I assert that Key Action "Potential (4-eyes)" is present on Alert Details Page
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    And I store all entries from Audit Logs tab on Alert Details Page
    Then I assert that there is a row in Audit Logs tab with the following values on Alert Details Page:
      | field        | value                                 |
      | Status       | Information Requested                 |
      | Comment      | Changing Alert Status*UserID*Comment* |
      | Action       | Request Information                   |
      | Performed By | <userSystemName>                      |
      | Reason       | Information Requested                 |

    Examples:
      | user  | userSystemName |
      | admin | System User    |
#      | test_master_1l_investigator | 1L Investigator - MASTER |
#     | test_master_2l_compliance |2L Compliance - MASTER|

  @ZICGEP-47d
  Scenario Outline: Verify if "Request Information" mass action with reassigning user works properly
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      #| Active/Inactive | Active     | searching on DEV1 does not work with this criteria
      | Date From | 17/12/2020 |
    And I apply the following filters in WLM result view on All Alerts:
      | field              | value                           |
      | TypeSubType Filter | Sanctions & PEP & Adverse Media |
      | Status Filter      | New                             |
    And I select and remember multiple available checkbox on All Alerts Page
    And I select "SanAndPepAndAm" from mass Key Actions dropdown on on All Alerts Page
    And I continue mass action choosing action "Request Information" and reason "Information Requested" on All Alerts Page
    And I continue mass action clicking Save in Mass Action Popup on All Alerts Page
    And I continue mass action filling Comment in Mass Action Popup on All Alerts Page
    And I continue mass action clicking Save in Mass Action Popup on All Alerts Page
    And I continue mass action selecting Reassign User checkbox on All Alerts Page
    And I click save on All Alerts Page
    Then I assert that I cannot see In Group dropdown on All Alerts Page
    And I assert that user "<user>" can see only peer users in Matching Users result on All Alerts page
    When I continue mass action finding and selecting user "<user>" to assign on All Alerts Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search first remembered Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I assert that Alert status is "Information Requested" on Alert Details Page
    And I assert that Key Action "False" is present on Alert Details Page
    And I assert that Key Action "Potential (4-eyes)" is present on Alert Details Page
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    And I store all entries from Audit Logs tab on Alert Details Page
    #ZICGEP-263 - there is OOTB bug now
    Then I assert that there is a row in Audit Logs tab with the following values on Alert Details Page:
      | field        | value                                 |
      | Status       | Information Requested                 |
      | Comment      | Changing Alert Status*UserID*Comment* |
      | Action       | Request Information                   |
      | Performed By | <userSystemName>                      |
      | Reason       | Information Requested                 |
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search second remembered Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I assert that Alert status is "Information Requested" on Alert Details Page
    And I assert that Key Action "False" is present on Alert Details Page
    And I assert that Key Action "Potential (4-eyes)" is present on Alert Details Page
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    And I store all entries from Audit Logs tab on Alert Details Page
    Then I assert that there is a row in Audit Logs tab with the following values on Alert Details Page:
      | field        | value                                 |
      | Status       | Information Requested                 |
      | Comment      | Changing Alert Status*UserID*Comment* |
      | Action       | Request Information                   |
      | Performed By | <userSystemName>                      |
      | Reason       | Information Requested                 |

    Examples:
      | user  | userSystemName |
      | admin | System User    |
#      | test_master_1l_investigator | 1L Investigator - MASTER |
#     | test_master_2l_compliance |2L Compliance - MASTER|
