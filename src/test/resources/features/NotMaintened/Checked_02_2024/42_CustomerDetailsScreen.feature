#mvn clean verify -Dtags="@42" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@Cases
@AML
@Screens
@42
Feature: 42 Customer Details Screen

  Background:
    Given I open NetReveal Environment

#  @42-1
#  @Positive
#  @Disclosures
#  @DisclosureScreens
#  @Functional
#  @ignore
#  @P2
#  @EBE000320-1218
#  @EBE000320-3402Regression
#  @EBE000320-1872
#  @EBE000320-1878
#  Scenario: 42-1 Verify that Customer screens – Disclosures section contains expected elements
#    When I log into NetReveal as "AML Investigator"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Cases->Create Case"
#    When I create a new case with the following data:
#      | field             | value               |
#      | Name              | AutoTestCase[42-1]  |
#      | Description       | desc                |
#      | Type/Sub-Type     | AML                 |
#      | Organization Unit | Nordea Bank Finland |
#    Then I assert that I see "CFG-20009 - Workflow action completed" success message
#    When I click on link with text: "Subjects"
#    And I click on link with text: "Customers"
#    And I click on link customer to case icon on Case Details screen
#    And I provide and submit a search criteria on EIM Search Subjects screen:
#      | field         | value    |
#      | Customer Type | Personal |
#      | Subject Type  | Customer |
#    And I select first matched customer and save its id on EIM Search Subjects screen
#    And I linked customer as "Main Subject" on Case Details screen
#    And In Key Actions section I click on "Create Disclosure" button on Case Details screen
#    And I click on link with text: "Continue"
#    And I create disclosure with following data on Create Disclosure screen:
#      | field                     | value              |
#      | Script                    | Case Narrative     |
#      | Explanation / Description | AutoTestDisc[42-1] |
#    Then I assert that I can see saved customer ID in Main Subject column on Case Details screen
#    When I click on link with text: "Subjects"
#    And I open the first customer on Case Details screen
#    And I click on link with text: "Disclosures"
#    Then I assert that I can see following columns in disclosures table on Customer Details screen:
#      | Date Filed    |
#      | Disclosure ID |
#      | Form          |
#      | Status        |
#    And I assert that I can see following data in disclosures section on Customer Details screen:
#      | Status         | Form   |
#      | New Disclosure | NORDEA |
#    And I am on Main Menu
#    And I log out

  @ignore
    @42-2
    @Screens
    @BasePlat
    @Positive
    @P1
  Scenario Outline: 42-2 Verify that "<User>" can open the <Customer Type> Customer Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field         | value           |
      | Customer Name | %a%             |
      | Customer Type | <Customer Type> |
      | Subject Type  | Customer        |
    And I open first customer from search results list on EIM Search Subjects screen
    Then I assert that I do not see any error or warning message
    And I assert that screen ID of the page contains: "<Screen ID>"
    And I am on Main Menu
    And I log out

    @42-2-1
    Examples:
      | User  | Customer Type | Screen ID                        |
      | admin | Personal      | EIMNORD__PersonalCustomerSummary |

    @EBE000320-1630
    Examples:
      | User                          | Customer Type | Screen ID                        |
      | L2 Investigator Role          | Personal      | EIMNORD__PersonalCustomerSummary |
      | L2 Trainee Role               | Personal      | EIMNORD__PersonalCustomerSummary |
      | L3 Sanction Investigator Role | Personal      | EIMNORD__PersonalCustomerSummary |
      | L3 Fraud Investigator Role    | Personal      | EIMNORD__PersonalCustomerSummary |
      | L3 Sanction Trainee Role      | Personal      | EIMNORD__PersonalCustomerSummary |
      | L3 Fraud Trainee Role         | Personal      | EIMNORD__PersonalCustomerSummary |

    @EBE000320-1652
    Examples:
      | User                                             | Customer Type | Screen ID                        |
      | L2 TSS Investigator DK group                     | Personal      | EIMNORD__PersonalCustomerSummary |
      | L2 TSS Trainee DK group                          | Personal      | EIMNORD__PersonalCustomerSummary |
      | L3 TSS Sanction Investigator DK group            | Personal      | EIMNORD__PersonalCustomerSummary |
      | L3 TSS Fraud Investigator DK group               | Personal      | EIMNORD__PersonalCustomerSummary |
      | L3 TSS Sanction Trainee DK group                 | Personal      | EIMNORD__PersonalCustomerSummary |
      | L3 TSS Fraud Trainee DK group                    | Personal      | EIMNORD__PersonalCustomerSummary |
      | L3 TSS International Units Investigator GB group | Personal      | EIMNORD__PersonalCustomerSummary |
      | L3 TSS International Units Investigator CN group | Personal      | EIMNORD__PersonalCustomerSummary |

    @EBE000320-3792
    Examples:
      | User                  | Customer Type | Screen ID                        |
      | AML Investigator Role | Personal      | EIMNORD__PersonalCustomerSummary |
      | AML Investigator Role | Corporate     | EIM__CorporateCustomerSummary    |
      | AML Supervisor Role   | Personal      | EIMNORD__PersonalCustomerSummary |
      | AML Supervisor Role   | Corporate     | EIM__CorporateCustomerSummary    |
      | Group CRO Role        | Personal      | EIMNORD__PersonalCustomerSummary |
      | Group CRO Role        | Corporate     | EIM__CorporateCustomerSummary    |

  @42-3
    @ignore
    @P3
    @Functional
    @Positive
    @Permissions
    @Screens
    @BasePlat
  Scenario Outline: 42-3 Verify that the "<User>" user can open the "<Tab>" tab on the Customer Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field         | value    |
      | Customer Name | %a%      |
      | Subject Type  | Customer |
    And I open first customer from search results list on EIM Search Subjects screen
    And I click on tab with label: "<Tab>"
    Then I assert that I do not see any error or warning message
    And I assert that screen ID of the page contains: "<Screen ID>"
    And I am on Main Menu
    And I log out

    @EBE000320-3792
    @EBE000320-3855
    Examples:
      | User                  | Tab                         | Screen ID                          |
      | AML Investigator Role | Transactions                | EIMNORD_Customer_TransPersonal     |
      | AML Investigator Role | Alerts                      | EIM_Customer_Alerts_v45            |
      | AML Investigator Role | Content                     | EIM_Customer_Detail_Content        |
      | AML Investigator Role | Subjects                    | EIM_Customer_AssociatedParties     |
      | AML Investigator Role | CDD Risk                    | CDD_Customer_Risk                  |
      | AML Investigator Role | Exemptions                  | EIM_Customer_Exemptions            |
      | AML Investigator Role | Monitors                    | EIM_Customer_Monitoring            |
      | AML Investigator Role | Events                      | EIM_Screen_Customer_Events         |
      | AML Investigator Role | Audit Log                   | EIM_Customer_History               |
      | AML Investigator Role | Web Events                  | EIM__Customer_WebEvents_v42        |
      | AML Investigator Role | Applications                | EIM__Customer_Applications         |
      | AML Investigator Role | Network                     | EIM_Screen_Customer_KeyLines       |
      | AML Investigator Role | Historical Customer Summary | Historical_PersonalCustomerSummary |

      | AML Supervisor Role   | Transactions                | EIMNORD_Customer_TransPersonal     |
      | AML Supervisor Role   | Alerts                      | EIM_Customer_Alerts_v45            |
      | AML Supervisor Role   | Content                     | EIM_Customer_Detail_Content        |
      | AML Supervisor Role   | Subjects                    | EIM_Customer_AssociatedParties     |
      | AML Supervisor Role   | CDD Risk                    | CDD_Customer_Risk                  |
      | AML Supervisor Role   | Exemptions                  | EIM_Customer_Exemptions            |
      | AML Supervisor Role   | Monitors                    | EIM_Customer_Monitoring            |
      | AML Supervisor Role   | Events                      | EIM_Screen_Customer_Events         |
      | AML Supervisor Role   | Audit Log                   | EIM_Customer_History               |
      | AML Supervisor Role   | Web Events                  | EIM__Customer_WebEvents_v42        |
      | AML Supervisor Role   | Applications                | EIM__Customer_Applications         |
      | AML Supervisor Role   | Network                     | EIM_Screen_Customer_KeyLines       |
      | AML Supervisor Role   | Historical Customer Summary | Historical_PersonalCustomerSummary |

      | Group CRO Role        | Transactions                | EIMNORD_Customer_TransPersonal     |
      | Group CRO Role        | Alerts                      | EIM_Customer_Alerts_v45            |
      | Group CRO Role        | Content                     | EIM_Customer_Detail_Content        |
      | Group CRO Role        | Subjects                    | EIM_Customer_AssociatedParties     |
      | Group CRO Role        | CDD Risk                    | CDD_Customer_Risk                  |
      | Group CRO Role        | Exemptions                  | EIM_Customer_Exemptions            |
      | Group CRO Role        | Monitors                    | EIM_Customer_Monitoring            |
      | Group CRO Role        | Events                      | EIM_Screen_Customer_Events         |
      | Group CRO Role        | Audit Log                   | EIM_Customer_History               |
      | Group CRO Role        | Web Events                  | EIM__Customer_WebEvents_v42        |
      | Group CRO Role        | Applications                | EIM__Customer_Applications         |
      | Group CRO Role        | Network                     | EIM_Screen_Customer_KeyLines       |
      | Group CRO Role        | Historical Customer Summary | Historical_PersonalCustomerSummary |