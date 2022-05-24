#mvn clean verify -Dtags="@CplHelper" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dheadless=true

# Feature file to create CPL requests and add them to CPL

@CplHelper
Feature: CPL Entry Creation

  Background:
    Given I open NetReveal Environment

  @CreateCplRequest
  Scenario Outline: Create CPL Request
    Given I have file "<Request message>" available in SVN
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Add Payment to CPL"
    And I insert request message from SVN "<Request message>" file into message box on Add Payment to CPL screen
    And I insert "<Requestor's comment>" into comment box on Add Payment to CPL screen
    And I click on "Submit" button on Add Payment to CPL screen
    And I am on Main Menu
    And I log out

    @CreateCplRequest_EBE000320-2288
    Examples:
      | Request message              | Requestor's comment       |
      | cplRequestsTestMessage01.xml | CplRequestorsComment_79-2 |
      | cplRequestsTestMessage01.xml | CplRequestorsComment_79-5 |
      | cplRequestsTestMessage01.xml | CplRequestorsComment_79-6 |

  @AddRequestToCpl
  Scenario Outline: Create CPL request and add request to CPL
    Given I have file "<Request message>" available in SVN
    When I log into NetReveal as "L3 Sanction Investigator + CPL Requestor"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Add Payment to CPL"
    And I select the Datasource "<Datasource>" on Add Payment to CPL screen
    And I insert request message from SVN "<Request message>" file into message box on Add Payment to CPL screen
    And I insert "<Comment>" into comment box on Add Payment to CPL screen
    And I click on "Submit" button on Add Payment to CPL screen
    Then I assert that Request created successfully on Add Payment to CPL screen
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "New" status on CPL Requests screen
    And I filter results by "Comment" column with "<Comment>" value
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    And I perform "Add" key action on Cancelled Payment List Entry screen
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I open list "Cancelled Payments list" on Standard List Manager screen
    And I rebuild all indexes on Standard Lists Manager screen
    And I am on Main Menu
    And I log out

    @AddRequestToCpl_EBE000320-2288
    Examples:
      | Request message              | Comment                   | Datasource |
      | cplRequestsTestMessage01.xml | CplRequestorsComment_79-2 | SWIFT_MX   |

    @AddRequestToCpl_EBE000320-2525
    @SanityAddRequestToCpl
    Examples:
      | Request message                    | Comment                               | Datasource |
      | cplChecksRange25_10000_request.xml | cplChecksRange25_10000_requestComment | SWIFT_MX   |
      | cplChecksRange05_1000_request.xml  | cplChecksRange05_1000_requestComment  | SWIFT_MX   |
      | cplChecksRange00_1000_request.xml  | cplChecksRange00_1000_requestComment  | SWIFT_MX   |

    @AddRequestToCpl_EBE000320-3999
    Examples:
      | Request message                            | Comment        | Datasource |
      | EBE000320-3999#L1New#AddPaymentToCpl#1.xml | EBE000320-3999 | SWIFT_MX   |

    @AddRequestToCpl_EBE000320-3512
    Examples:
      | Request message                                        | Comment                              |
      | EBE000320-3493#L3ReviewRequested#AddPaymentToCpl#1.xml | EBE000320-3493#AddPaymentToCpl#1.xml |
      | EBE000320-3493#L3ReviewRequested#AddPaymentToCpl#2.xml | EBE000320-3493#AddPaymentToCpl#2.xml |

  @RejectCplRequest
  Scenario Outline: Create CPL request and reject
    Given I have file "<Request message>" available in SVN
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Add Payment to CPL"
    And I insert request message from SVN "<Request message>" file into message box on Add Payment to CPL screen
    And I insert "<Requestor's comment>" into comment box on Add Payment to CPL screen
    And I click on "Submit" button on Add Payment to CPL screen
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "CPL Administrator Role"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "New" status on CPL Requests screen
    And I filter results by "Comment" column with "<Requestor's comment>" value
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    And I perform "Reject" key action on Cancelled Payment List Entry screen
    And I select "Reject" from Reason dropdown on EIM Action Comment screen
    And I add "<Administrator's comment>" and click Save on EIM Action Comment screen

    @RejectCplRequest_EBE000320-2288
    Examples:
      | Request message              | Requestor's comment    | Administrator's comment       |
      | cplRequestsTestMessage01.xml | RequestorsComment_79-2 | CplAdministratorsComment_79-2 |