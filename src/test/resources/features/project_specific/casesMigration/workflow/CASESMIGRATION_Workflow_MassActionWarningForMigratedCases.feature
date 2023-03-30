@all
@common
@P2
@CasesMigration_MassActionWarningForMigratedCases

Feature: [CasesMigration][P2] Workflow - Mass Actions should give expected Warning for migrated Cases

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4327
    @DNBPLATMIG-4327_1_AddNote
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - All Cases Page - Add Note for both variants
    When I create new Case from Customer: "92010500000" by toolbar button with caseNarrative, type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I create new Case from Customer: "92010500000" by toolbar button with caseNarrative, type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I create new Case from Customer: "92010500000" by toolbar button with caseNarrative, type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I select menu option: "Group Work->All Cases" to call screen
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME | ITERATOR |
      | <case1>    | CASE_NAME | 1        |
      | <case2>    | CASE_NAME | 2        |
    And I click icon button with hint: "Add Note"
    And I enter value: "AT Comment" to text field: "COMMENT_TEXT" in popup section
    And I click button with label: "Save" in popup section
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1                     | case2                     | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Sletner, Anita        | MIDZI BERNARD (MUGENVA) A | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      # Only 7.7
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | CFG-20009 - Workflow action completed.                                                         |

  @DNBPLATMIG-4327_1_RestMixedLinkingCase
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - All Cases Page - Clicking rest of icons for mixed cases and Link to Current Case for both variants
    When I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I click on first link in field "CASE_NAME" in section name: "My Cases"
    And I select menu option: "Group Work->All Cases" to call screen
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME | ITERATOR |
      | <case1>    | CASE_NAME | 1        |
      | <case2>    | CASE_NAME | 2        |
    And I click icon button with hint: "<icon>"
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1                     | case2                     | icon                                | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Sletner, Anita        | MIDZI BERNARD (MUGENVA) A | Send notification                   | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Sletner, Anita        | MIDZI BERNARD (MUGENVA) A | Send Email                          | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Sletner, Anita        | MIDZI BERNARD (MUGENVA) A | Create New Task                     | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Sletner, Anita        | MIDZI BERNARD (MUGENVA) A | Link selected cases to current case | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      # Only 7.7
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | Link selected cases to current case | CFG-20009 - Workflow action completed.                                                         |

  @DNBPLATMIG-4327_1_SendNotification77
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - All Cases Page - Send Notification only 7.7
    When I select menu option: "Group Work->All Cases" to call screen
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME | ITERATOR |
      | <case1>    | CASE_NAME | 1        |
      | <case2>    | CASE_NAME | 2        |
    And I send notification to the user: "admin lastname" as Mass Action
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | case1                     | case2                     |
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A |

  @DNBPLATMIG-4327_1_SendNotification77
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - All Cases Page - Send Notification only 7.7
    When I select menu option: "Group Work->All Cases" to call screen
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME | ITERATOR |
      | <case1>    | CASE_NAME | 1        |
      | <case2>    | CASE_NAME | 2        |
    And I send notification to the user: "admin lastname" as Mass Action
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | case1                     | case2                     |
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A |

  @DNBPLATMIG-4327_1_SendEmail77
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - All Cases Page - Send Email only 7.7
    When I select menu option: "Group Work->All Cases" to call screen
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME | ITERATOR |
      | <case1>    | CASE_NAME | 1        |
      | <case2>    | CASE_NAME | 2        |
    And I click icon button with hint: "Send Email"
    Then I see page with title: "EIM: Create Email"
    And I logout from application

    Examples:
      | case1                     | case2                     |
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A |

  @DNBPLATMIG-4327_1_CreateNewTask77
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - All Cases Page - Create New Task only 7.7
    When I select menu option: "Group Work->All Cases" to call screen
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME | ITERATOR |
      | <case1>    | CASE_NAME | 1        |
      | <case2>    | CASE_NAME | 2        |
    And I create a new task from All Cases Page
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | case1                     | case2                     |
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A |

    # False failed on first execution. Shows Workflow Action completed. Manually works fine
  @DNBPLATMIG-4327_2_AddNote
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Case Details->Related Cases - Add Note both variants
    When I go to Case with name: "<baseCaseName>"
    And I click on tab with part of label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME       | ITERATOR |
      | <case1>    | ASSOC_CASE_NAME | 1        |
      | <case2>    | ASSOC_CASE_NAME | 2        |
    And I click icon button with hint: "Add Note"
    And I enter value: "AT Comment" to text field: "COMMENT_TEXT" in popup section
    And I click button with label: "Save" in popup section
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1                     | case2                     | baseCaseName                       | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Kalland, Ragnhild     | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      # Only 7.7
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | CFG-20009 - Workflow action completed.                                                         |

  @DNBPLATMIG-4327_2_RestMixedLinkingCase
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Case Details->Related Cases - Clicking rest of icons for mixed cases and Link to Current Case for both variants
    When I go to Case with name: "<baseCaseName>"
    And I click on tab with part of label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME       | ITERATOR |
      | <case1>    | ASSOC_CASE_NAME | 1        |
      | <case2>    | ASSOC_CASE_NAME | 2        |
    And I click icon button with hint: "<icon>"
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1                     | case2                     | baseCaseName                       | icon                                | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Send Notification                   | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Send Email                          | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Create New Task                     | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Link selected cases to current case | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      # Only 7.7
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Link selected cases to current case | CFG-20009 - Workflow action completed.                                                         |

  @DNBPLATMIG-4327_2_SendNotification77
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Case Details->Related Cases - Send Notification only 7.7
    When I go to Case with name: "<baseCaseName>"
    And I click on tab with part of label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME       | ITERATOR |
      | <case1>    | ASSOC_CASE_NAME | 1        |
      | <case2>    | ASSOC_CASE_NAME | 2        |
    And I send notification to the user: "admin lastname" as Mass Action
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | case1                     | case2                     | baseCaseName                       |
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS |

  @DNBPLATMIG-4327_2_SendEmail77
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Case Details->Related Cases - Send Email only 7.7
    When I go to Case with name: "<baseCaseName>"
    And I click on tab with part of label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME       | ITERATOR |
      | <case1>    | ASSOC_CASE_NAME | 1        |
      | <case2>    | ASSOC_CASE_NAME | 2        |
    And I click icon button with hint: "Send Email"
    Then I see page with title: "EIM: Create Email"
    And I logout from application

    Examples:
      | case1                     | case2                     | baseCaseName                       |
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS |

  @DNBPLATMIG-4327_2_CreateNewTask77
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Case Details->Related Cases - Create New Task only 7.7
    When I go to Case with name: "<baseCaseName>"
    And I click on tab with part of label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME       | ITERATOR |
      | <case1>    | ASSOC_CASE_NAME | 1        |
      | <case2>    | ASSOC_CASE_NAME | 2        |
    And I create a new task from All Cases Page
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | case1                     | case2                     | baseCaseName                       |
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS |

    # False failed on second execution. Shows One of the selected Cases is a Migrated Case. Manually works fine
  @DNBPLATMIG-4327_3_AddNote
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Case Details->Entities->Related Cases - Add Note both variants
    When I go to Case with name: "<baseCaseName>"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME       | ITERATOR |
      | <case1>    | ASSOC_CASE_NAME | 1        |
      | <case2>    | ASSOC_CASE_NAME | 2        |
    And I click icon button with hint: "Add Note"
    And I enter value: "AT Comment" to text field: "COMMENT_TEXT" in popup section
    And I click button with label: "Save" in popup section
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1                     | case2                     | baseCaseName                       | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      # Only 7.7
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | CFG-20009 - Workflow action completed.                                                         |

  @DNBPLATMIG-4327_3_RestMixedLinkingCase
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Case Details->Entities->Related Cases - Clicking rest of icons for mixed cases and Link to Current Case for both variants
    When I go to Case with name: "<baseCaseName>"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME       | ITERATOR |
      | <case1>    | ASSOC_CASE_NAME | 1        |
      | <case2>    | ASSOC_CASE_NAME | 2        |
    And I click icon button with hint: "<icon>"
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1                     | case2                     | baseCaseName                       | icon                                | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Send Notification                   | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Send Email                          | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Create New Task                     | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Link selected cases to current case | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      # Only 7.7
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS | Link selected cases to current case | CFG-20009 - Workflow action completed.                                                         |

  @DNBPLATMIG-4327_3_SendNotification77
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Case Details->Entities->Related Cases - Send Notification only 7.7
    When I go to Case with name: "<baseCaseName>"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME       | ITERATOR |
      | <case1>    | ASSOC_CASE_NAME | 1        |
      | <case2>    | ASSOC_CASE_NAME | 2        |
    And I send notification to the user: "admin lastname" as Mass Action
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | case1                     | case2                     | baseCaseName                       |
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS |

  @DNBPLATMIG-4327_3_SendEmail77
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Case Details->Entities->Related Cases - Send Email only 7.7
    When I go to Case with name: "<baseCaseName>"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME       | ITERATOR |
      | <case1>    | ASSOC_CASE_NAME | 1        |
      | <case2>    | ASSOC_CASE_NAME | 2        |
    And I click icon button with hint: "Send Email"
    Then I see page with title: "EIM: Create Email"
    And I logout from application

    Examples:
      | case1                     | case2                     | baseCaseName                       |
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS |

  @DNBPLATMIG-4327_3_CreateNewTask77
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Case Details->Entities->Related Cases - Create New Task only 7.7
    When I go to Case with name: "<baseCaseName>"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME       | ITERATOR |
      | <case1>    | ASSOC_CASE_NAME | 1        |
      | <case2>    | ASSOC_CASE_NAME | 2        |
    And I create a new task from All Cases Page
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | case1                     | case2                     | baseCaseName                       |
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) AMOS, AMOS |

  @DNBPLATMIG-4327_4_AddNote
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Alert->Entities->Related Cases - Add Note both variants
    When I create "AML" alert on customer with id: "92010500000"
    And I go to Alert with id: "A2*" relating customerId: "<custID>" with view: "Generic"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME | ITERATOR |
      | <case1>    | CASE_NAME | 1        |
      | <case2>    | CASE_NAME | 2        |
    And I click icon button with hint: "Add Note"
    And I enter value: "AT Comment" to text field: "COMMENT_TEXT" in popup section
    And I click button with label: "Save" in popup section
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1                     | case2                     | custID      | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | 92010500000 | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      # Only 7.7
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | 92010500000 | CFG-20009 - Workflow action completed.                                                         |

  @DNBPLATMIG-4327_4_RestMixedLinkingCase
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Alert->Entities->Related Cases - Clicking rest of icons for mixed cases and Link to Current Case for both variants
    When I select menu option: "My Work->My Cases->My Active Cases" to call screen
    And I click on first link in field "CASE_NAME" in section name: "My Cases"
    And I go to Alert with id: "A2*" relating customerId: "<custID>" with view: "Generic"
    And I click element in assemeble and view information with label: "Entities"
    And I click on tab with part of label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME | ITERATOR |
      | <case1>    | CASE_NAME | 1        |
      | <case2>    | CASE_NAME | 2        |
    And I click icon button with hint: "<icon>"
    Then I see message with text: "<message>"
    And I logout from application

    Examples:
      | case1                     | case2                     | custID      | icon                                | message                                                                                        |
      # Mixed - 7.7 and 6.5
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | 92010500000 | Send notification                   | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | 92010500000 | Send Email                          | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | 92010500000 | Create New Task                     | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      | (H) Leiv Erdal            | MIDZI BERNARD (MUGENVA) A | 92010500000 | Link selected cases to current case | DNBWRN5601 - One of the selected Cases is a Migrated Case. Make sure you select only 7.7 Cases |
      # Only 7.7
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | 92010500000 | Link selected cases to current case | CFG-20009 - Workflow action completed.                                                         |

  @DNBPLATMIG-4327_4_SendNotification77
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Alert->Entities->Related Cases - Send Notification only 7.7
    When I go to Alert with id: "A2*" relating customerId: "<custID>" with view: "Generic"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME | ITERATOR |
      | <case1>    | CASE_NAME | 1        |
      | <case2>    | CASE_NAME | 2        |
    And I send notification to the user: "admin lastname" as Mass Action
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | case1                     | case2                     | custID      |
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | 92010500000 |

  @DNBPLATMIG-4327_4_SendEmail77
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Alert->Entities->Related Cases - Send Email only 7.7
    When I go to Alert with id: "A2*" relating customerId: "<custID>" with view: "Generic"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME | ITERATOR |
      | <case1>    | CASE_NAME | 1        |
      | <case2>    | CASE_NAME | 2        |
    And I click icon button with hint: "Send Email"
    Then I see page with title: "EIM: Create Email"
    And I logout from application

    Examples:
      | case1                     | case2                     | custID      |
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | 92010500000 |

  @DNBPLATMIG-4327_4_CreateNewTask77
  Scenario Outline: [AC S12] Mass Actions should give expected Warning for migrated Cases - Alert->Entities->Related Cases - Create New Task only 7.7
    When I go to Alert with id: "A2*" relating customerId: "<custID>" with view: "Generic"
    And I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions"
    And I click button with label: "Related Cases"
    And I select following checkboxes with identifiers in fieldnames
      | IDENTIFIER | FIELDNAME | ITERATOR |
      | <case1>    | CASE_NAME | 1        |
      | <case2>    | CASE_NAME | 2        |
    And I create a new task from All Cases Page
    Then I see message with text: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | case1                     | case2                     | custID      |
      | MIDZI BERNARD (MUGENVA) A | MIDZI BERNARD (MUGENVA) A | 92010500000 |

