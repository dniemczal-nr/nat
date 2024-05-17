@all
@casesMigration
@P2
@Common_MandatoryComment
Feature: Mandatory Audit Comment

  Background:
    Given I open environment

  @DNBPLATMIG-5698
  Scenario Outline: New
    When I log into application by login: "<login>" and password: "<password>"
    And I unlock all entities
    And I go to any active alert with type: "WLM - Filtering Transactions" and status: "New"
    And I select value: "Release" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    Then I see warning containing message: "DNBWRN0100 - Comment is mandatory"
    When I select value: "Release" from dropdown list with name: "ACTION_CODE"
    And I enter value: "test comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I do not see warning containing message: "DNBWRN0100 - Comment is mandatory"


    Examples:
      | login | password |
      | admin | password |

  @DNBPLATMIG-5698
  Scenario Outline: Pending
    When I log into application by login: "<login>" and password: "<password>"
    And I go to any active alert with type: "WLM - Filtering Transactions" and status: "New"
    And I select value: "Request Transaction Information" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    And I select value: "Release" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    Then I see warning containing message: "DNBWRN0100 - Comment is mandatory"
    When I select value: "Release" from dropdown list with name: "ACTION_CODE"
    And I enter value: "test comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I do not see warning containing message: "DNBWRN0100 - Comment is mandatory"

    Examples:
      | login | password |
      | admin | password |

  @DNBPLATMIG-5698
  Scenario Outline: Request Rejected
    When I log into application by login: "<login>" and password: "<password>"
    And I go to any active alert with type: "WLM - Filtering Transactions" and status: "New"
    And I select value: "Request Reject" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    And I select value: "Release" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    Then I see warning containing message: "DNBWRN0100 - Comment is mandatory"
    When I select value: "Release" from dropdown list with name: "ACTION_CODE"
    And I enter value: "test comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I do not see warning containing message: "DNBWRN0100 - Comment is mandatory"

    Examples:
      | login | password |
      | admin | password |

  @DNBPLATMIG-5698
  Scenario Outline: Reassigned for Dual Control
    When I log into application by login: "<login>" and password: "<password>"
    And I go to any active alert with type: "WLM - Filtering Transactions" and status: "New"
    And I select value: "Reassign for Dual Control" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    And I select value: "Release" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    Then I see warning containing message: "DNBWRN0100 - Comment is mandatory"
    When I select value: "Release" from dropdown list with name: "ACTION_CODE"
    And I enter value: "test comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I do not see warning containing message: "DNBWRN0100 - Comment is mandatory"

    Examples:
      | login | password |
      | admin | password |

  @DNBPLATMIG-5698
  Scenario Outline: Block Requested
    When I log into application by login: "<login>" and password: "<password>"
    And I go to any active alert with type: "WLM - Filtering Transactions" and status: "New"
    And I select value: "Request Block" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    And I select value: "Release" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    Then I see warning containing message: "DNBWRN0100 - Comment is mandatory"
    When I select value: "Release" from dropdown list with name: "ACTION_CODE"
    And I enter value: "test comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I do not see warning containing message: "DNBWRN0100 - Comment is mandatory"

    Examples:
      | login | password |
      | admin | password |

  @DNBPLATMIG-5698
  Scenario Outline: Block Requested to Block
    When I log into application by login: "<login>" and password: "<password>"
    And I go to any active alert with type: "WLM - Filtering Transactions" and status: "New"
    And I select value: "Request Block" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    And I select value: "Block" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    Then I see warning containing message: "DNBWRN0100 - Comment is mandatory"
    When I select value: "Block" from dropdown list with name: "ACTION_CODE"
    And I enter value: "test comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I do not see warning containing message: "DNBWRN0100 - Comment is mandatory"

    Examples:
      | login | password |
      | admin | password |

  @DNBPLATMIG-5698
  Scenario Outline: Request Rejected to Rejected
    When I log into application by login: "<login>" and password: "<password>"
    And I go to any active alert with type: "WLM - Filtering Transactions" and status: "New"
    And I select value: "Request Reject" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    And I select value: "Rejected" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    Then I see warning containing message: "DNBWRN0100 - Comment is mandatory"
    When I select value: "Rejected" from dropdown list with name: "ACTION_CODE"
    And I enter value: "test comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I do not see warning containing message: "DNBWRN0100 - Comment is mandatory"

    Examples:
      | login | password |
      | admin | password |