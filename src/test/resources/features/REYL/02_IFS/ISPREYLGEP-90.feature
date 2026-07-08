#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-20 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# [IFS] Create org units, https://netreveal.atlassian.net/browse/ISPREYLGEP-90
@ISPREYLGEP-90
@REYL_IFS

Feature: 00 Database schema validation - DONOTUPDATE functionality

  Background:
    Given I open NetReveal Environment

  @TC-GEPX90-INSERT
  Scenario: Load DONOTUPDATE(INSERT) test customers and process them
    Given I increment endofday by one for default orgunit
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for default orgunit
    And I save the current timestamp from the database
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/IFS/ISPREYLGEPX-90/INSERT/CUSTOMERS_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    And I wait for the scoring to finish

  @TC-GEPX90-INSERTCHECK
  Scenario Outline: REYL_CUSTOMER_INFO table check after insert new customers
    Given The "<customer_id>" is present in Customers table ESCAPE
    Then The "<customer_id>" is present in REYL_CUSTOMER_INFO table ESCAPE
    Then I assert that record with "<customer_id>" in column "CUSTOMER_ID" has value "<values>" in column "<column>" in "REYL_CUSTOMER_INFO" table
    Examples:
      | customer_id | column                           | values                                                   |
      | GEPX90-116  | NEGATIVE_NEWS_AFC                | Y                                                        |
      | GEPX90-117  | NN_MITIGATION_AFC                | Y                                                        |
      | GEPX90-118  | NN_MITIGATION_COMMENT_AFC        | Negative news mitigation comment                         |
      | GEPX90-119  | NN_SOURCE_AFC                    | World-Check                                              |
      | GEPX90-120  | BUSINESS_RELATIONS               | Main customer relationships                              |
      | GEPX90-125  | SAR                              | Y                                                        |
      | GEPX90-127  | PUBLIC_FUNDS_AFC                 | Y                                                        |
      | GEPX90-128  | CRIMINAL_LEGAL_PROCEEDINGS_FO    | Y                                                        |
      | GEPX90-129  | CRIMINAL_LEGAL_PROCEEDINGS_AFC   | Y                                                        |
      | GEPX90-133  | OPCO_AFC                         | A                                                        |
      | GEPX90-141  | MANDATE_OPENING_PLACE            | Open within REYL & CIE offices                           |
      | GEPX90-142  | REVERSE_SOLICITATION             | Y20250703Geneva                                          |
      | GEPX90-143  | CLIENT_INTRODUCED_BY             | A REYL & CIE Employee (John Smith)                       |
      | GEPX90-144  | RELATIONSHIP_WITH_OTHER_CLIENTS  | Customer has relationship with another client            |
      | GEPX90-145  | SIGNING_POWER                    | Individual signing power                                 |
      | GEPX90-146  | SIGNING_POWER_JOINT_BY           | Jointly with another authorised signatory                |
      | GEPX90-147  | NUMBER_OF_MANDATES               | 1                                                        |
      | GEPX90-148  | AUM                              | 1000000                                                  |
      | GEPX90-150  | EXPECTED_INITIAL_DEPOSIT_CCY     | CHF                                                      |
      | GEPX90-151  | METHOD_OF_DELIVERY               | Bank Transfer                                            |
      | GEPX90-152  | TRANSFER_ORIGINATOR_NAME         | John Smith                                               |
      | GEPX90-153  | ORIGINATOR_COUNTRY               | Switzerland                                              |
      | GEPX90-154  | OTHER_BANKING_RELATIONSHIP       | Relationship with another banking institution            |
      | GEPX90-155  | INCOMING_SUBSEQUENT_TRANSFER     | Y                                                        |
      | GEPX90-157  | EXPECTED_CCY_INFLOW              | CHF                                                      |
      | GEPX90-159  | EXPECTED_CCY_OUTFLOW             | CHF                                                      |
      | GEPX90-160  | EXPECTED_AMOUNT_OUTFLOW          | 50000                                                    |
      | GEPX90-161  | ADD_INFO_ACCOUNT_PURPOSE         | Investment and wealth management purposes                |
      | GEPX90-174  | ASSETS_INHERITED_PERIOD          | Inherited in 2020                                        |
      | GEPX90-175  | FISCAL_RESIDENCE_SAME_AS_DOMICIL | Y                                                        |
      | GEPX90-176  | CRS_ENTITY_TYPE                  | Passive Non-Financial Entity                             |
      | GEPX90-177  | PARTICIPATING_JURISDICTION       | Y                                                        |
      | GEPX90-178  | TAX_COMPLIANCE_DOC_PROVIDED      | Y                                                        |
      | GEPX90-179  | US_CITIZEN                       | N                                                        |
      | GEPX90-180  | CHAPTER_3_STATUS                 | Individual                                               |
      | GEPX90-181  | CHAPTER_4_STATUS                 | Participating FFI                                        |
      | GEPX90-183  | CROSS_BORDER_POLICY_FO           | Target Country                                           |
      | GEPX90-184  | REVERSE_SOLICITATION_FO          | Y                                                        |
      | GEPX90-185  | CROSSBORDER_COMMENT_FO           | Reverse solicitation confirmed by customer               |
      | GEPX90-186  | CUSTOMER_CAREER_PATH             | Customer worked in banking and asset management industry |
      | GEPX90-189  | COMPLEX_STRUCTURE_AFC            | Y                                                        |


  @TC-GEPX90-UPDATE
  Scenario: Load DONOTUPDATE(UPDATE) test customers and process them
    Given I increment endofday by one for default orgunit
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for default orgunit
    And I save the current timestamp from the database
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/IFS/ISPREYLGEPX-90/UPDATE/CUSTOMERS_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    And I wait for the scoring to finish

  @TC-GEPX90-UPDATECHECK
  Scenario Outline: REYL_CUSTOMER_INFO table check after update existing customers with DONOTUPDATE value (no update in db)
    Given The "<customer_id>" is present in Customers table ESCAPE
    Then The "<customer_id>" is present in REYL_CUSTOMER_INFO table ESCAPE
    Then I assert that record with "<customer_id>" in column "CUSTOMER_ID" has value "<values>" in column "<column>" in "REYL_CUSTOMER_INFO" table
    Examples:
      | customer_id | column                           | values                                                   |
      | GEPX90-116  | NEGATIVE_NEWS_AFC                | Y                                                        |
      | GEPX90-117  | NN_MITIGATION_AFC                | Y                                                        |
      | GEPX90-118  | NN_MITIGATION_COMMENT_AFC        | Negative news mitigation comment                         |
      | GEPX90-119  | NN_SOURCE_AFC                    | World-Check                                              |
      | GEPX90-120  | BUSINESS_RELATIONS               | Main customer relationships                              |
      | GEPX90-125  | SAR                              | Y                                                        |
      | GEPX90-127  | PUBLIC_FUNDS_AFC                 | Y                                                        |
      | GEPX90-128  | CRIMINAL_LEGAL_PROCEEDINGS_FO    | Y                                                        |
      | GEPX90-129  | CRIMINAL_LEGAL_PROCEEDINGS_AFC   | Y                                                        |
      | GEPX90-133  | OPCO_AFC                         | A                                                        |
      | GEPX90-141  | MANDATE_OPENING_PLACE            | Open within REYL & CIE offices                           |
      | GEPX90-142  | REVERSE_SOLICITATION             | Y20250703Geneva                                          |
      | GEPX90-143  | CLIENT_INTRODUCED_BY             | A REYL & CIE Employee (John Smith)                       |
      | GEPX90-144  | RELATIONSHIP_WITH_OTHER_CLIENTS  | Customer has relationship with another client            |
      | GEPX90-145  | SIGNING_POWER                    | Individual signing power                                 |
      | GEPX90-146  | SIGNING_POWER_JOINT_BY           | Jointly with another authorised signatory                |
      | GEPX90-147  | NUMBER_OF_MANDATES               | 1                                                        |
      | GEPX90-148  | AUM                              | 1000000                                                  |
      | GEPX90-150  | EXPECTED_INITIAL_DEPOSIT_CCY     | CHF                                                      |
      | GEPX90-151  | METHOD_OF_DELIVERY               | Bank Transfer                                            |
      | GEPX90-152  | TRANSFER_ORIGINATOR_NAME         | John Smith                                               |
      | GEPX90-153  | ORIGINATOR_COUNTRY               | Switzerland                                              |
      | GEPX90-154  | OTHER_BANKING_RELATIONSHIP       | Relationship with another banking institution            |
      | GEPX90-155  | INCOMING_SUBSEQUENT_TRANSFER     | Y                                                        |
      | GEPX90-157  | EXPECTED_CCY_INFLOW              | CHF                                                      |
      | GEPX90-159  | EXPECTED_CCY_OUTFLOW             | CHF                                                      |
      | GEPX90-160  | EXPECTED_AMOUNT_OUTFLOW          | 50000                                                    |
      | GEPX90-161  | ADD_INFO_ACCOUNT_PURPOSE         | Investment and wealth management purposes                |
      | GEPX90-174  | ASSETS_INHERITED_PERIOD          | Inherited in 2020                                        |
      | GEPX90-175  | FISCAL_RESIDENCE_SAME_AS_DOMICIL | Y                                                        |
      | GEPX90-176  | CRS_ENTITY_TYPE                  | Passive Non-Financial Entity                             |
      | GEPX90-177  | PARTICIPATING_JURISDICTION       | Y                                                        |
      | GEPX90-178  | TAX_COMPLIANCE_DOC_PROVIDED      | Y                                                        |
      | GEPX90-179  | US_CITIZEN                       | N                                                        |
      | GEPX90-180  | CHAPTER_3_STATUS                 | Individual                                               |
      | GEPX90-181  | CHAPTER_4_STATUS                 | Participating FFI                                        |
      | GEPX90-183  | CROSS_BORDER_POLICY_FO           | Target Country                                           |
      | GEPX90-184  | REVERSE_SOLICITATION_FO          | Y                                                        |
      | GEPX90-185  | CROSSBORDER_COMMENT_FO           | Reverse solicitation confirmed by customer               |
      | GEPX90-186  | CUSTOMER_CAREER_PATH             | Customer worked in banking and asset management industry |
      | GEPX90-189  | COMPLEX_STRUCTURE_AFC            | Y                                                        |

  @TC-GEPX90-DONOTUPDATEINSERT
  Scenario: Load new test customers with DONOTUPDATE values and expect null in these fields
    Given I increment endofday by one for default orgunit
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for default orgunit
    And I save the current timestamp from the database
    And I insert files with correct end of day into default orgunit directory
      | ./testFiles/IFS/ISPREYLGEPX-90/DONOTUPDATEINSERT/CUSTOMERS_YYYYMMDD.txt |
    And I wait for the acquisition to finish
    And I wait for the scoring to finish

  @TC-GEPX90-DONOTUPDATEINSERTCHECK
  Scenario Outline: REYL_CUSTOMER_INFO table check after update existing customers with DONOTUPDATE value (no update in db)
    Given The "<customer_id>" is present in Customers table ESCAPE
    Then The "<customer_id>" is present in REYL_CUSTOMER_INFO table ESCAPE
    Then I assert that record with "<customer_id>" in column "CUSTOMER_ID" has value "<values>" in column "<column>" in "REYL_CUSTOMER_INFO" table
    Examples:
      | customer_id | column                           | values                                                   |
      | NGEPX90-116  | NEGATIVE_NEWS_AFC                | Y                                                        |
      | NGEPX90-117  | NN_MITIGATION_AFC                | Y                                                        |
      | NGEPX90-118  | NN_MITIGATION_COMMENT_AFC        | Negative news mitigation comment                         |
      | NGEPX90-119  | NN_SOURCE_AFC                    | World-Check                                              |
      | NGEPX90-120  | BUSINESS_RELATIONS               | Main customer relationships                              |
      | NGEPX90-125  | SAR                              | Y                                                        |
      | NGEPX90-127  | PUBLIC_FUNDS_AFC                 | Y                                                        |
      | NGEPX90-128  | CRIMINAL_LEGAL_PROCEEDINGS_FO    | Y                                                        |
      | NGEPX90-129  | CRIMINAL_LEGAL_PROCEEDINGS_AFC   | Y                                                        |
      | NGEPX90-133  | OPCO_AFC                         | A                                                        |
      | NGEPX90-141  | MANDATE_OPENING_PLACE            | Open within REYL & CIE offices                           |
      | NGEPX90-142  | REVERSE_SOLICITATION             | Y20250703Geneva                                          |
      | NGEPX90-143  | CLIENT_INTRODUCED_BY             | A REYL & CIE Employee (John Smith)                       |
      | NGEPX90-144  | RELATIONSHIP_WITH_OTHER_CLIENTS  | Customer has relationship with another client            |
      | NGEPX90-145  | SIGNING_POWER                    | Individual signing power                                 |
      | NGEPX90-146  | SIGNING_POWER_JOINT_BY           | Jointly with another authorised signatory                |
      | NGEPX90-147  | NUMBER_OF_MANDATES               | 1                                                        |
      | NGEPX90-148  | AUM                              | 1000000                                                  |
      | NGEPX90-150  | EXPECTED_INITIAL_DEPOSIT_CCY     | CHF                                                      |
      | NGEPX90-151  | METHOD_OF_DELIVERY               | Bank Transfer                                            |
      | NGEPX90-152  | TRANSFER_ORIGINATOR_NAME         | John Smith                                               |
      | NGEPX90-153  | ORIGINATOR_COUNTRY               | Switzerland                                              |
      | NGEPX90-154  | OTHER_BANKING_RELATIONSHIP       | Relationship with another banking institution            |
      | NGEPX90-155  | INCOMING_SUBSEQUENT_TRANSFER     | Y                                                        |
      | NGEPX90-157  | EXPECTED_CCY_INFLOW              | CHF                                                      |
      | NGEPX90-159  | EXPECTED_CCY_OUTFLOW             | CHF                                                      |
      | NGEPX90-160  | EXPECTED_AMOUNT_OUTFLOW          | 50000                                                    |
      | NGEPX90-161  | ADD_INFO_ACCOUNT_PURPOSE         | Investment and wealth management purposes                |
      | NGEPX90-174  | ASSETS_INHERITED_PERIOD          | Inherited in 2020                                        |
      | NGEPX90-175  | FISCAL_RESIDENCE_SAME_AS_DOMICIL | Y                                                        |
      | NGEPX90-176  | CRS_ENTITY_TYPE                  | Passive Non-Financial Entity                             |
      | NGEPX90-177  | PARTICIPATING_JURISDICTION       | Y                                                        |
      | NGEPX90-178  | TAX_COMPLIANCE_DOC_PROVIDED      | Y                                                        |
      | NGEPX90-179  | US_CITIZEN                       | N                                                        |
      | NGEPX90-180  | CHAPTER_3_STATUS                 | Individual                                               |
      | NGEPX90-181  | CHAPTER_4_STATUS                 | Participating FFI                                        |
      | NGEPX90-183  | CROSS_BORDER_POLICY_FO           | Target Country                                           |
      | NGEPX90-184  | REVERSE_SOLICITATION_FO          | Y                                                        |
      | NGEPX90-185  | CROSSBORDER_COMMENT_FO           | Reverse solicitation confirmed by customer               |
      | NGEPX90-186  | CUSTOMER_CAREER_PATH             | Customer worked in banking and asset management industry |
      | NGEPX90-189  | COMPLEX_STRUCTURE_AFC            | Y                                                        |