#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_BasePlatform" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_BasePlatform
  # Zephyr test
@MBv9-1486

Feature: Checking Base Platform functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user can create AML - DPA case with desired category
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create case with following data and do not save:
      | field             | value                |
      | Name              | <nameAndDescription> |
      | Description       | <nameAndDescription> |
      | Type/Sub-Type     | AML - DPA            |
      | Organization Unit | METRO                |
      # can be random category from below list
      | Category          | <selectedCategory>   |
    Then I see following values in dropdown field
      | VALUE                                | DROPDOWN FIELD NAME        |
      | AFO-Account Forfeiture Order         | DOM_REP_REASON_CODE_PARENT |
      | CO-Confiscation Order                | DOM_REP_REASON_CODE_PARENT |
      | COP-Court of Protection              | DOM_REP_REASON_CODE_PARENT |
      | DO-Disclosure Order                  | DOM_REP_REASON_CODE_PARENT |
      | DO-NCA s.7                           | DOM_REP_REASON_CODE_PARENT |
      | DO-Signed Customer Authority.        | DOM_REP_REASON_CODE_PARENT |
      | DO-Variation                         | DOM_REP_REASON_CODE_PARENT |
      | ENQ-CCTV                             | DOM_REP_REASON_CODE_PARENT |
      | ENQ-DPA                              | DOM_REP_REASON_CODE_PARENT |
      | ENQ-FIG                              | DOM_REP_REASON_CODE_PARENT |
      | ENQ-Interbank-INBOUND                | DOM_REP_REASON_CODE_PARENT |
      | ENQ-Other                            | DOM_REP_REASON_CODE_PARENT |
      | ENQ-Prison Letter                    | DOM_REP_REASON_CODE_PARENT |
      | ENQ-SDB Search Warrant               | DOM_REP_REASON_CODE_PARENT |
      | FCEO-Discharge/Set Aside-Any Order   | DOM_REP_REASON_CODE_PARENT |
      | FCEO-Notification of Future Order    | DOM_REP_REASON_CODE_PARENT |
      | FCEO-Other Task Not Defined          | DOM_REP_REASON_CODE_PARENT |
      | FCO-Interbank-OUTBOUND               | DOM_REP_REASON_CODE_PARENT |
      | FCRC-Interbank-OUTBOUND              | DOM_REP_REASON_CODE_PARENT |
      | FI-Further Info                      | DOM_REP_REASON_CODE_PARENT |
      | LSDO-Lump Sum Deduction Order        | DOM_REP_REASON_CODE_PARENT |
      | MO-Account Monitoring Order          | DOM_REP_REASON_CODE_PARENT |
      | MO-Variation                         | DOM_REP_REASON_CODE_PARENT |
      | PO-Char. Comm.                       | DOM_REP_REASON_CODE_PARENT |
      | PO-CMS                               | DOM_REP_REASON_CODE_PARENT |
      | PO-Council (Non-POCA)                | DOM_REP_REASON_CODE_PARENT |
      | PO-DWP                               | DOM_REP_REASON_CODE_PARENT |
      | PO-European                          | DOM_REP_REASON_CODE_PARENT |
      | PO-FCA                               | DOM_REP_REASON_CODE_PARENT |
      | PO-HMCTS                             | DOM_REP_REASON_CODE_PARENT |
      | PO-HMRC                              | DOM_REP_REASON_CODE_PARENT |
      | PO-NAFN                              | DOM_REP_REASON_CODE_PARENT |
      | PO-PACE 1984                         | DOM_REP_REASON_CODE_PARENT |
      | PO-PACE NI 1989                      | DOM_REP_REASON_CODE_PARENT |
      | PO-POCA 2002                         | DOM_REP_REASON_CODE_PARENT |
      | PO-Scottish Warrant                  | DOM_REP_REASON_CODE_PARENT |
      | PO-SFO                               | DOM_REP_REASON_CODE_PARENT |
      | PO-Summons                           | DOM_REP_REASON_CODE_PARENT |
      | PO-Terrorism Act                     | DOM_REP_REASON_CODE_PARENT |
      | RD-Other Regular Deduction (Not RDO) | DOM_REP_REASON_CODE_PARENT |
      | RD-RDO SET UP                        | DOM_REP_REASON_CODE_PARENT |
      | RD-RDO Variation                     | DOM_REP_REASON_CODE_PARENT |
      | RO-Freezing Order                    | DOM_REP_REASON_CODE_PARENT |
      | RO-Restraint Order                   | DOM_REP_REASON_CODE_PARENT |
      | RO-Variation                         | DOM_REP_REASON_CODE_PARENT |
      | WS-Witness Statement                 | DOM_REP_REASON_CODE_PARENT |
    When I click button with label: "Save"
    Then I see successfully created Case on case Details Page
    And I logout

    Examples:
      | user  | selectedCategory | nameAndDescription |
      | admin | DO-NCA s.7       | TestAuto MBv9-1486 |