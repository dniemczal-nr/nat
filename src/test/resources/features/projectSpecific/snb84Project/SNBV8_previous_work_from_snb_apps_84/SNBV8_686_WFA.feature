#mvn clean verify -Dcucumber.filter.tags=@SNBV8_686b -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_686
@SNBV8_686b

Feature: SNBV8-686 - Add new role - Operations Investigator - WFA

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "opsinvestigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "Operations WLM" from dropdown list with name: "DOMAIN_ID"

  @SNBV8_686_WFA1
  Scenario: WFA Request Info (from New) and  Info Received / Real Time
    When I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I wait here for: "3" seconds
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Ops Investigator Test User"
    And I enter value: "SNBV8 686 assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    When I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Request Info"
    And I enter value: "SNBV8 686 Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME  |
      | Information Required   | REASON_CODE          |
    When I click button with label: "Save"
    Then I assert that Alert status is "Awaiting Information" on Alert Details Page
    When I wait here for: "3" seconds
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Info Received"
    And I enter value: "SNBV8 686 Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME  |
      | Information Received   | REASON_CODE          |
    When I click button with label: "Save"
    Then I assert that Alert status is "New" on Alert Details Page
    And I wait here for: "3" seconds
    When I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

  @SNBV8_686_WFA2
  Scenario: WFA Request To Match (from New) / Real Time
    When I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I wait here for: "3" seconds
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Ops Investigator Test User"
    And I enter value: "SNBV8 686 assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    When I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Request to Match"
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    When I wait here for: "3" seconds
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

  @SNBV8_686_WFA3
  Scenario: WFA Request to Close (from New) / Real Time
    When I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I wait here for: "3" seconds
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Ops Investigator Test User"
    And I enter value: "SNBV8 686 assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    When I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Request to Close"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Operations Supervisor Test User"
    And I enter value: "SNBV8 686 assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    Then I see following values in dropdown field
      | VALUE                    | DROPDOWN FIELD NAME  |
      | Investigation Needed     | REASON_CODE          |
    When I click button with label: "Save"
    Then I assert that Alert status is "Close Requested" on Alert Details Page
    When I wait here for: "3" seconds
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

  @SNBV8_686_WFA4
  Scenario: WFA Request Info (from New) and Info Received / Single Lookup
    When I select value: "Single Lookup" from dropdown list with name: "SOURCE_SYSTEM"
    And I wait here for: "3" seconds
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Ops Investigator Test User"
    And I enter value: "SNBV8 686 assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    When I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Request Info"
    And I enter value: "SNBV8 686 Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME  |
      | Information Required   | REASON_CODE          |
    When I click button with label: "Save"
    Then I assert that Alert status is "Awaiting Information" on Alert Details Page
    When I wait here for: "3" seconds
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Info Received"
    And I enter value: "SNBV8 686 Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME  |
      | Information Received   | REASON_CODE          |
    When I click button with label: "Save"
    Then I assert that Alert status is "New" on Alert Details Page
    When I wait here for: "3" seconds
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

  @SNBV8_686_WFA5
  Scenario: WFA Request To Match (from New) / Single Lookup
    When I select value: "Single Lookup" from dropdown list with name: "SOURCE_SYSTEM"
    And I wait here for: "3" seconds
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Ops Investigator Test User"
    And I enter value: "SNBV8 686 assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    When I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Request to Match"
    Then I assert that Alert status is "Match Requested" on Alert Details Page
    When I wait here for: "3" seconds
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

  @SNBV8_686_WFA6
  Scenario: WFA Request to Close (from New) / Single Lookup
    When I select value: "Single Lookup" from dropdown list with name: "SOURCE_SYSTEM"
    And I wait here for: "3" seconds
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "SNB*" to text field: "USER_NAME"
    And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Ops Investigator Test User"
    And I enter value: "SNBV8 686 assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME  |
      | Alert ready for treatment                         | REASON_CODE          |
      | Other                                             | REASON_CODE          |
      | Reassign in absence                               | REASON_CODE          |
    When I click button with label: "Save"
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    When I click button with label: "Request to Close"
    And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link with text: "SNB Operations Supervisor Test User"
    And I enter value: "SNBV8 686 assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME  |
      | Investigation Needed   | REASON_CODE          |
    When I click button with label: "Save"
    Then I assert that Alert status is "Close Requested" on Alert Details Page
    When I wait here for: "3" seconds
    And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    Then I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

  #@SNBV8_686_WFA7
  #Scenario: WFA Request Info (from New) and Info Received / Batch
   # When I select value: "Batch" from dropdown list with name: "SOURCE_SYSTEM"
   # And I wait here for: "3" seconds
   # And I click button with label: "Search"
   # And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
   # And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    #And I select the first not locked alert on All Alerts Page
    #And I click button with label: "Assign"
    #And I enter value: "SNB*" to text field: "USER_NAME"
    #And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    #And I click element by id: "Search"
    #And I click on link with text: "SNB Ops Investigator Test User"
    #And I enter value: "SNBV8 686 assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    #Then I see following values in dropdown field
    #  | VALUE                                             | DROPDOWN FIELD NAME  |
    ##  | Alert ready for treatment                         | REASON_CODE          |
    ##  | Other                                             | REASON_CODE          |
    #  | Reassign in absence                               | REASON_CODE          |
    #When I click button with label: "Save"
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    #And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    #And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    #When I click button with label: "Request Info"
    #And I enter value: "SNBV8 686 Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    #Then I see following values in dropdown field
    #  | VALUE                  | DROPDOWN FIELD NAME  |
    #  | Information Required   | REASON_CODE          |
    #When I click button with label: "Save"
    #Then I assert that Alert status is "Awaiting Information" on Alert Details Page
    #When I wait here for: "3" seconds
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    #And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    #And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    #When I click button with label: "Info Received"
    #And I enter value: "SNBV8 686 Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    #Then I see following values in dropdown field
    #  | VALUE                  | DROPDOWN FIELD NAME  |
    #  | Information Received   | REASON_CODE          |
    #When I click button with label: "Save"
    #Then I assert that Alert status is "New" on Alert Details Page
    #When I wait here for: "3" seconds
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    #And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    #And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

  #@SNBV8_686_WFA8
  #Scenario: WFA Request To Match (from New) / Batch
  #  When I select value: "Batch" from dropdown list with name: "SOURCE_SYSTEM"
  #  And I wait here for: "3" seconds
  #  And I click button with label: "Search"
  #  And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
  #  And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
  #  And I select the first not locked alert on All Alerts Page
  #  And I click button with label: "Assign"
  #  And I enter value: "SNB*" to text field: "USER_NAME"
  #  And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
  #  And I click element by id: "Search"
  #  And I click on link with text: "SNB Ops Investigator Test User"
  #  And I enter value: "SNBV8 686 assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
  #  Then I see following values in dropdown field
  #    | VALUE                                             | DROPDOWN FIELD NAME  |
  #    | Alert ready for treatment                         | REASON_CODE          |
  #    | Other                                             | REASON_CODE          |
  #    | Reassign in absence                               | REASON_CODE          |
  #  When I click button with label: "Save"
  #  And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
  #  Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
  #  And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
  #  And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
  #  When I click button with label: "Request to Match"
  #  Then I assert that Alert status is "Match Requested" on Alert Details Page
  #  When I wait here for: "3" seconds
  #  And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
  #  Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
  #  And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
  #  And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "

  #@SNBV8_686_WFA9
  #Scenario: WFA Request to Close (from New) / Batch
  #  When I select value: "Batch" from dropdown list with name: "SOURCE_SYSTEM"
  #  And I wait here for: "3" seconds
  #  And I click button with label: "Search"
  #  And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
   # And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
   # And I select the first not locked alert on All Alerts Page
    #And I click button with label: "Assign"
    #And I enter value: "SNB*" to text field: "USER_NAME"
    #And I select value: "Operations Investigation Group" from dropdown list with name: "GROUP_ID"
    #And I click element by id: "Search"
    #And I click on link with text: "SNB Ops Investigator Test User"
    #And I enter value: "SNBV8 686 assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    #Then I see following values in dropdown field
    #  | VALUE                                             | DROPDOWN FIELD NAME  |
    #  | Alert ready for treatment                         | REASON_CODE          |
    #  | Other                                             | REASON_CODE          |
    #  | Reassign in absence                               | REASON_CODE          |
    #When I click button with label: "Save"
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    #And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    #And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
    #When I click button with label: "Request to Close"
    #And I select value: "Operations Supervisory Group" from dropdown list with name: "GROUP_ID"
    #And I click element by id: "Search"
    #And I click on link with text: "SNB Operations Supervisor Test User"
    #And I enter value: "SNBV8 686 assign Comment" to text field with Id: "SNB_WLM__ReasonAndCommentEdit__SNB_WLM_Comment"
    #Then I see following values in dropdown field
    #  | VALUE                  | DROPDOWN FIELD NAME  |
    #  | Investigation Needed   | REASON_CODE          |
    #When I click button with label: "Save"
    #Then I assert that Alert status is "Close Requested" on Alert Details Page
    #When I wait here for: "3" seconds
    #And I click element by id: "SNB_WLM_BatchAlertDetails_Sectiontab"
    #Then I see value: "SNB Operations Supervisor Test User" in field: "pairRight fieldspan_WLM_assignedToName_v47 "
    #And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_assignedBy_Name_v47 "
    #And I see value: "SNB Ops Investigator Test User" in field: "pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47 "
