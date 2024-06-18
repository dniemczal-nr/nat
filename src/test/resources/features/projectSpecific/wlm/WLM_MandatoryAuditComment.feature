@all
@wlm
@P2
@WLM_MandatoryComment
Feature: [DNBPLATMIG-5698] Mandatory Audit Comment

  Background:
    Given I open environment

  @DNBPLATMIG-5698
  Scenario Outline: Check mandatory comment for alert in status New
    When I log into application by login: "<login>" and password: "<password>"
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
  Scenario Outline: Check mandatory comment for alert in status Pending
    When I log into application by login: "<login>" and password: "<password>"
    And I unlock all entities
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
  Scenario Outline: Check mandatory comment for alert in status Request Rejected
    When I log into application by login: "<login>" and password: "<password>"
    And I unlock all entities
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
  Scenario Outline: Check mandatory comment for alert in status Reassigned for Dual Control
    When I log into application by login: "<login>" and password: "<password>"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "DS_NO" from dropdown list with name: "AT_DATASOURCE_ID"
    And I select value: "WLM - Filtering Transactions" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I enter value: "New" to filter field: "Status"
    And I enter value: "USD" to filter field: "Currency"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I select value: "Reassign for Dual Control" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    And I click on link in row: "4" in field "cell_DNB_WLM_AlertDCApproverNameResults" in section name: "Matching Users"
    Then I logout from application
    When I log into application by login: "dnb_wlm_investigator" and password: "Password1"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "My Alerts"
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
  Scenario Outline: Check mandatory comment for alert in status Block Requested
    When I log into application by login: "<login>" and password: "<password>"
    And I unlock all entities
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
  Scenario Outline: Check mandatory comment for alert in status Block Requested to Block
    When I log into application by login: "<login>" and password: "<password>"
    And I unlock all entities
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
  Scenario Outline: Check mandatory comment for alert in status Request Rejected to Rejected
    When I log into application by login: "<login>" and password: "<password>"
    And I unlock all entities
    And I go to any active alert with type: "WLM - Filtering Transactions" and status: "New"
    And I select value: "Request Reject" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    And I select value: "Reject" from dropdown list with name: "ACTION_CODE"
    And I click button with label: "Save"
    Then I see warning containing message: "DNBWRN0100 - Comment is mandatory"
    When I select value: "Reject" from dropdown list with name: "ACTION_CODE"
    And I enter value: "test comment" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I do not see warning containing message: "DNBWRN0100 - Comment is mandatory"

    Examples:
      | login | password |
      | admin | password |