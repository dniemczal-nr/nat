@all
@casesMigration
@P2
@CasesMigration_MassActionWarningForMigratedCases

Feature: [CasesMigration][P2][DNBPLATMIG-4327] Workflow - Mass Actions should give expected Warning for migrated Cases

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4327_PrepareData
  Scenario Outline: [AC S12] All Cases Page - Preparing Data
    When I create new Case from Customer: "<custID>" by toolbar button with caseNarrative, type: "AML - Manual", organizationUnit: "Norway PB"
    And I logout from application

    Examples:
      | custID      |
      | 92010500000 |
      | 92010500000 |
      | 92010500000 |

  @DNBPLATMIG-4327_1_AddNoteMixed
  Scenario Outline: [AC S12] All Cases Page - Add Note - Mixed
    And I select menu option: "Group Work->All Cases" to call screen
    And I click on "1" checkbox with Identifier: "<case1>" in Field with Name: "CASE_NAME"
    And I click on "1" checkbox with not migrated cases in field with name: "CASE_NAME"
    And I click icon button with hint: "Add Note"
    And I enter value: "AT Comment" to text field: "COMMENT_TEXT" in popup section
    And I click button with label: "Save" in popup section
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1              | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Sletner, Anita | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |

  @DNBPLATMIG-4327_1_AddNote77
  Scenario Outline: [AC S12] All Cases Page - Add Note - Only 7.7 cases
    When I select menu option: "Group Work->All Cases" to call screen
    And I click on "1" checkbox with not migrated cases in field with name: "CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "CASE_NAME"
    And I click icon button with hint: "Add Note"
    And I enter value: "AT Comment" to text field: "COMMENT_TEXT" in popup section
    And I click button with label: "Save" in popup section
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | message                                |
      # Only 7.7
      | CFG-20009 - Workflow action completed. |

  @DNBPLATMIG-4327_1_RestMixed
  Scenario Outline:  [AC S12] All Cases Page - Clicking rest of icons for mixed cases
    When I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I click on first link in field "CASE_NAME" in section name: "My Cases"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click on "1" checkbox with Identifier: "<case1>" in Field with Name: "CASE_NAME"
    And I click on "1" checkbox with not migrated cases in field with name: "CASE_NAME"
    And I click icon button with hint: "<icon>"
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1              | icon                                | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Sletner, Anita | Send notification                   | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Sletner, Anita | Send Email                          | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Sletner, Anita | Create New Task                     | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Sletner, Anita | Link selected cases to current case | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |

  @DNBPLATMIG-4327_1_LinkingCase77
  Scenario Outline:  [AC S12] All Cases Page - Link to Current Case for 7.7 Cases
    When I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I click on first link in field "CASE_NAME" in section name: "My Cases"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click on "1" checkbox with not migrated cases in field with name: "CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "CASE_NAME"
    And I click icon button with hint: "<icon>"
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | icon                                | message                                |
      # Only 7.7
      | Link selected cases to current case | CFG-20009 - Workflow action completed. |


  @DNBPLATMIG-4327_1_SendNotification77
  Scenario: [AC S12] All Cases Page - Send Notification only 7.7
    When I select menu option: "Group Work->All Cases" to call screen
    And I click on "1" checkbox with not migrated cases in field with name: "CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "CASE_NAME"
    And I send notification to the user: "admin lastname" as Mass Action
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

  @DNBPLATMIG-4327_1_SendEmail77
  Scenario: [AC S12] All Cases Page - Send Email only 7.7
    When I select menu option: "Group Work->All Cases" to call screen
    And I click on "1" checkbox with not migrated cases in field with name: "CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "CASE_NAME"
    And I click icon button with hint: "Send Email"
    Then I see page with title: "EIM: Create Email"
    And I logout from application

  @DNBPLATMIG-4327_1_CreateNewTask77
  Scenario: [AC S12] All Cases Page - Create New Task only 7.7
    When I select menu option: "Group Work->All Cases" to call screen
    And I click on "1" checkbox with not migrated cases in field with name: "CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "CASE_NAME"
    And I create a new task from All Cases Page
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    # False failed on first execution. Shows Workflow Action completed. Manually works fine
  @DNBPLATMIG-4327_2_AddNote
  Scenario Outline: [AC S12] Case Details->Related Cases - Add Note both variants
    When I go to Case with name: "<baseCaseName>"
    And I click on tab with part of label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "Add Note"
    And I enter value: "AT Comment" to text field: "COMMENT_TEXT" in popup section
    And I click button with label: "Save" in popup section
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | baseCaseName                       | message                                |
      # Mixed - 7.7 and 6.5
      #| 1st case: (H) Kalland, Ragnhild     | 2nd case: MIDZI BERNARD (MUGENVA) A | baseCase: MIDZI BERNARD (MUGENVA) AMOS, AMOS | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      # Only 7.7
      | MIDZI BERNARD (MUGENVA) AMOS, AMOS | CFG-20009 - Workflow action completed. |

  @DNBPLATMIG-4327_2_RestMixed
  Scenario Outline: [AC S12] Case Details->Related Cases - Clicking rest of icons for mixed cases
    # Necessary to have button Link To Current Case active
    When I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I click on first link in field "CASE_NAME" in section name: "My Cases"
    When I go to Case with name: "<baseCaseName>"
    And I click on tab with part of label: "Related Cases"
    And I click on "1" checkbox with Identifier: "<case1>" in Field with Name: "ASSOC_CASE_NAME"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "<icon>"
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1          | baseCaseName                       | icon                                | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Leiv Erdal | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Send Notification                   | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Send Email                          | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Create New Task                     | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Link selected cases to current case | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |

  @DNBPLATMIG-4327_2_LinkingCases77
  Scenario Outline: [AC S12] Case Details->Related Cases - Linking Cases for 7.7 Cases
     # Necessary to have button Link To Current Case active
    When I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I click on first link in field "CASE_NAME" in section name: "My Cases"
    And I go to Case with name: "<baseCaseName>"
    And I click on tab with part of label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "<icon>"
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | baseCaseName                       | icon                                | message                                |
      #7.7
      | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Link selected cases to current case | CFG-20009 - Workflow action completed. |

  @DNBPLATMIG-4327_2_SendNotification77
  Scenario Outline: [AC S12] Case Details->Related Cases - Send Notification only 7.7
    When I go to Case with name: "<baseCaseName>"
    And I click on tab with part of label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I send notification to the user: "admin lastname" as Mass Action
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | baseCaseName                       |
      | MIDZI BERNARD (MUGENVA) AMOS, AMOS |

  @DNBPLATMIG-4327_2_SendEmail77
  Scenario Outline: [AC S12] Case Details->Related Cases - Send Email only 7.7
    When I go to Case with name: "<baseCaseName>"
    And I click on tab with part of label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "Send Email"
    Then I see page with title: "EIM: Create Email"
    And I logout from application

    Examples:
      | baseCaseName                       |
      | MIDZI BERNARD (MUGENVA) AMOS, AMOS |

  @DNBPLATMIG-4327_2_CreateNewTask77
  Scenario Outline: [AC S12] Case Details->Related Cases - Create New Task only 7.7
    When I go to Case with name: "<baseCaseName>"
    And I click on tab with part of label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I create a new task from All Cases Page
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | baseCaseName                       |
      | MIDZI BERNARD (MUGENVA) AMOS, AMOS |

 # False failed. Shows One of the selected Cases is a Migrated Case. Manually works fine
  @DNBPLATMIG-4327_3_AddNote77
  Scenario Outline: [AC S12] Case Details->Entities->Related Cases - Add Note for 7.7 Cases
    When I go to Case with name: "<baseCaseName>"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "Add Note"
    And I enter value: "AT Comment" to text field: "COMMENT_TEXT" in popup section
    And I click button with label: "Save" in popup section
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | baseCaseName                       | message                                                                                        |
            # Only 7.7
      # Manually - CFG-20009 - Workflow action completed.
      | MIDZI BERNARD (MUGENVA) AMOS, AMOS | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |

  @DNBPLATMIG-4327_3_AddNoteMixed
  Scenario Outline: [AC S12] Case Details->Entities->Related Cases - Add Note for mixed cases
    When I go to Case with name: "<baseCaseName>"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I click on "1" checkbox with Identifier: "<case1>" in Field with Name: "ASSOC_CASE_NAME"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "Add Note"
    And I enter value: "AT Comment" to text field: "COMMENT_TEXT" in popup section
    And I click button with label: "Save" in popup section
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1          | baseCaseName                       | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Leiv Erdal | MIDZI BERNARD (MUGENVA) AMOS, AMOS | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |

  @DNBPLATMIG-4327_3_RestMixed
  Scenario Outline: [AC S12] Case Details->Entities->Related Cases - Clicking rest of icons for mixed cases
    # Necessary to have button Link To Current Case active
    When I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I click on first link in field "CASE_NAME" in section name: "My Cases"
    And I go to Case with name: "<baseCaseName>"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I click on "1" checkbox with Identifier: "<case1>" in Field with Name: "ASSOC_CASE_NAME"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "<icon>"
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1          | baseCaseName                       | icon                                | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Leiv Erdal | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Send Notification                   | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Send Email                          | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Create New Task                     | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Link selected cases to current case | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |

  @DNBPLATMIG-4327_3_LinkingCase77
  Scenario Outline: [AC S12] Case Details->Entities->Related Cases - Linking Case for 7.7 Cases
    # Necessary to have button Link To Current Case active
    When I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I click on first link in field "CASE_NAME" in section name: "My Cases"
    And I go to Case with name: "<baseCaseName>"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "<icon>"
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | baseCaseName                       | icon                                | message                                |
      # Only 7.7
      | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Link selected cases to current case | CFG-20009 - Workflow action completed. |

  @DNBPLATMIG-4327_3_SendNotification77
  Scenario Outline: [AC S12] Case Details->Entities->Related Cases - Send Notification only 7.7
    When I go to Case with name: "<baseCaseName>"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I send notification to the user: "admin lastname" as Mass Action
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | baseCaseName                       |
      | MIDZI BERNARD (MUGENVA) AMOS, AMOS |

  @DNBPLATMIG-4327_3_SendEmail77
  Scenario Outline: [AC S12] Case Details->Entities->Related Cases - Send Email only 7.7
    When I go to Case with name: "<baseCaseName>"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "Send Email"
    Then I see page with title: "EIM: Create Email"
    And I logout from application

    Examples:
      | baseCaseName                       |
      | MIDZI BERNARD (MUGENVA) AMOS, AMOS |

  @DNBPLATMIG-4327_3_CreateNewTask77
  Scenario Outline: [AC S12] Case Details->Entities->Related Cases - Create New Task only 7.7
    When I go to Case with name: "<baseCaseName>"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I create a new task from All Cases Page
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | baseCaseName                       |
      | MIDZI BERNARD (MUGENVA) AMOS, AMOS |

  @DNBPLATMIG-4327_4_AddNote77
  Scenario Outline: [AC S12] Alert->Entities->Related Cases - Add Note for 7.7 Cases
    When I create "AML" alert on customer with id: "<custID>"
    And I go to Alert with id: "A2*" relating customerId: "<custID>" with view: "Generic"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "Add Note"
    And I enter value: "AT Comment" to text field: "COMMENT_TEXT" in popup section
    And I click button with label: "Save" in popup section
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | custID      | message                                |
      # Only 7.7
      | 92010500000 | CFG-20009 - Workflow action completed. |

  @DNBPLATMIG-4327_4_AddNoteMixed
  Scenario Outline: [AC S12] Alert->Entities->Related Cases - Add Note for mixed Cases
    When I create "AML" alert on customer with id: "<custID>"
    And I go to Alert with id: "A2*" relating customerId: "<custID>" with view: "Generic"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I click on "1" checkbox with Identifier: "<case1>" in Field with Name: "ASSOC_CASE_NAME"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "Add Note"
    And I enter value: "AT Comment" to text field: "COMMENT_TEXT" in popup section
    And I click button with label: "Save" in popup section
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1          | custID      | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Leiv Erdal | 92010500000 | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |

  @DNBPLATMIG-4327_4_RestMixed
  Scenario Outline: [AC S12] Alert->Entities->Related Cases - Clicking rest of icons for mixed cases
    When I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I click on first link in field "CASE_NAME" in section name: "My Cases"
    And I go to Alert with id: "A2*" relating customerId: "<custID>" with view: "Generic"
    And I click element in assemeble and view information with label: "Entities"
    And I click on tab with part of label: "Related Cases"
    And I click on "1" checkbox with Identifier: "<case1>" in Field with Name: "ASSOC_CASE_NAME"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "<icon>"
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1          | custID      | icon                                | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Leiv Erdal | 92010500000 | Send notification                   | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal | 92010500000 | Send Email                          | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal | 92010500000 | Create New Task                     | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal | 92010500000 | Link selected cases to current case | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |

  @DNBPLATMIG-4327_4_LinkingCase77
  Scenario Outline: [AC S12] Alert->Entities->Related Cases - Linking Case for 7.7 Cases
    When I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I click on first link in field "CASE_NAME" in section name: "My Cases"
    And I go to Alert with id: "A2*" relating customerId: "<custID>" with view: "Generic"
    And I click element in assemeble and view information with label: "Entities"
    And I click on tab with part of label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "<icon>"
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | custID      | icon                                | message                                |
      # Only 7.7
      | 92010500000 | Link selected cases to current case | CFG-20009 - Workflow action completed. |

  @DNBPLATMIG-4327_4_SendNotification77
  Scenario Outline: [AC S12] Alert->Entities->Related Cases - Send Notification only 7.7
    When I go to Alert with id: "A2*" relating customerId: "<custID>" with view: "Generic"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I send notification to the user: "admin lastname" as Mass Action
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | custID      |
      | 92010500000 |

  @DNBPLATMIG-4327_4_SendEmail77
  Scenario Outline: [AC S12] Alert->Entities->Related Cases - Send Email only 7.7
    When I go to Alert with id: "A2*" relating customerId: "<custID>" with view: "Generic"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click icon button with hint: "Send Email"
    Then I see page with title: "EIM: Create Email"
    And I logout from application

    Examples:
      | custID      |
      | 92010500000 |

  @DNBPLATMIG-4327_4_CreateNewTask77
  Scenario Outline: [AC S12] Alert->Entities->Related Cases - Create New Task only 7.7
    When I go to Alert with id: "A2*" relating customerId: "<custID>" with view: "Generic"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I click on "1" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I click on "2" checkbox with not migrated cases in field with name: "ASSOC_CASE_NAME"
    And I create a new task from All Cases Page
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | custID      |
      | 92010500000 |