#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-20 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# [Base Platform] Create org units, https://netreveal.atlassian.net/browse/ISPREYLGEP-20
@ISPREYLGEP-20
@REYL_IFS


Feature: Customers meeting details validation

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify meeting details for customer
    Given The "<customer_id>" is present in Customers table
    Then I assert that "<customer_id>" has value "<value>" in column "<column>"

    Examples:
      | customer_id | column                              | value                                                                                                         |
      | TC01_       | ORGUNIT_CODE                        | 11                                                                                                            |
      | TC11_       | CUSTOMER_TYPE_CODE                  | P                                                                                                             |
      | TC11_       | FIRST_NAME                          | John                                                                                                          |
      | TC11_       | MIDDLE_NAMES                        | A                                                                                                             |
      | TC11_       | LAST_NAME                           | Doe                                                                                                           |
      | TC11_       | CUSTOMER_NAME                       | John A Doe                                                                                                    |
      | TC11_       | COMPANY_NAME                        |                                                                                                               |
      | TC11_       | COMPANY_FORM                        |                                                                                                               |
      | TC11_       | REGISTERED_NUMBER                   |                                                                                                               |
      | TC11_       | INCORPORATION_DATE                  |                                                                                                               |
      | TC11_       | INCORPORATION_COUNTRY_CODE          |                                                                                                               |
      | TC11_       | DATE_OF_BIRTH                       | 19800115                                                                                                      |
      | TC11_       | GENDER_CODE                         | GN0001                                                                                                        |
      | TC11_       | OCCUPATION                          | Engineer                                                                                                      |
      | TC11_       | EMPLOYMENT_STATUS                   | Employed                                                                                                      |
      | TC11_       | CUSTOMER_SEGMENT_1                  | PERS                                                                                                          |
      | TC11_       | SOURCE_OF_FUNDS                     | Salary                                                                                                        |
      | TC11_       | CUSTOMER_LEI                        |                                                                                                               |
      | TC13_       | CUSTOMER_STATUS_CODE                | INACTIVE                                                                                                      |
      | TC29_       | COUNTRY_OF_ORIGIN                   | CH,FR                                                                                                         |
      | TC29_       | NATIONALITY_CODE                    | CH,FR                                                                                                         |
      | TC30_       | PEP_FLAG_INGESTED                   | Y                                                                                                             |
      | TC30_       | PEP_TYPE_INGESTED                   | Domestic PEP                                                                                                  |
      | TC30_       | SANCTIONED_FLAG_INGESTED            | Y                                                                                                             |
      | TC30_       | ADVERSE_MEDIA_FLAG_INGESTED         | Y                                                                                                             |
      | TC30_       | COUNTRY_OF_RESIDENCE                | IR                                                                                                            |
      | TC31_       | EMAIL                               |                                                                                                               |
      | TC31_       | EMAIL_VALID_FROM                    | 20160101000000                                                                                                |
      | TC31_       | EMAIL_VALID_TO                      | 20160102000000                                                                                                |
      | TC32_       | PHONE_NUMBER                        |                                                                                                               |
      | TC32_       | PHONE_VALID_FROM                    | 20160101000000                                                                                                |
      | TC32_       | PHONE_VALID_TO                      | 20160102000000                                                                                                |
      | TC34_       | RISK_SCORE                          | 0                                                                                                             |
      | TC35_       | RISK_SCORE                          | 33                                                                                                            |
      | TC36_       | RISK_SCORE                          | 34                                                                                                            |
      | TC37_       | RISK_SCORE                          | 66                                                                                                            |
      | TC38_       | RISK_SCORE                          | 67                                                                                                            |
      | TC39_       | RISK_SCORE                          | 100                                                                                                           |
      | TC56_       | AGE                                 | 0                                                                                                             |
      | TC71_       | WIRE_IN_NUMBER                      | 0                                                                                                             |
      | TC71_       | WIRE_OUT_NUMBER                     | 0                                                                                                             |
      | TC75_       | NEGATIVE_NEWS                       | Y                                                                                                             |
      | TC76_       | SAFE_DEPOSIT_BOXES                  |                                                                                                               |
      | TC77_       | ADDRESS                             | 45 High Street                                                                                                |
      | TC77_       | ADDRESS_VALID_FROM                  |                                                                                                               |
      | TC77_       | ADDRESS_VALID_TO                    |                                                                                                               |
      | TC81_       | RELATIONSHIP_NATURE                 | Long-term supplier relationship with nested agreements and cross-border services                              |
      | TC82_       | ADVERSE_MEDIA_FLAG_INGESTED         | Y                                                                                                             |
      | TC82_       | ON_INTERNAL_WATCHLIST_FLAG_INGESTED | Y                                                                                                             |
      | TC86_       | CUSTOMER_TYPE_CODE                  | C                                                                                                             |
      | TC86_       | COMPANY_NAME                        | Global Holdings SA                                                                                            |
      | TC86_       | COMPLEX_STRUCTURE                   | Y                                                                                                             |
      | TC137_      | PEP_FLAG_INGESTED                   | Y                                                                                                             |
      | TC145_      | OVERALL_SCORE_ADJUSTMENT            | -5.00                                                                                                         |
      | TC146_      | TAX_NUMBER_ISSUED_BY                | USA                                                                                                           |
      | TC147_      | CUSTOMER_CATEGORY_CODE              | RETAIL                                                                                                        |
      | TC148_      | CUSTOMER_CATEGORY_CODE              | PROSPECT                                                                                                      |
      | TC149_      | CUSTOMER_CATEGORY_CODE              | CONNECTED_PARTY                                                                                               |
      | TC160_      | CUSTOMER_CHANNEL_REMOTE_FLAG        | N                                                                                                             |
      | TC161_      | ADVERSE_MEDIA_FLAG_INGESTED         | Y                                                                                                             |
      | TC163_      | RCA_TYPE_INGESTED                   | RCA High                                                                                                      |
      | TC164_      | SIE_FLAG_INGESTED                   | Y                                                                                                             |
      | TC165_      | SIE_TYPE_INGESTED                   | SIE Medium                                                                                                    |
      | TC166_      | ON_INTERNAL_WATCHLIST_FLAG_INGESTED | Y                                                                                                             |
      | TC167_      | ID_VALIDATION_STATUS_CODE_INGESTED  | Passed                                                                                                        |
      | TC168_      | COUNTRIES_TRADED_WITH               | CH,FR,DE                                                                                                      |
      | TC169_      | SOURCE_OF_INCOME                    | Employment, Dividends                                                                                         |
      | TC170_      | SOURCE_OF_WEALTH                    | Business proceeds and inheritance                                                                             |
      | TC174_      | NN_MITIGATION_COMMENT               | Mitigation steps documented and approved by compliance; periodic review scheduled.                            |
      | TC175_      | NN_SOURCE                           | Reuters, Dow Jones, Open-source media                                                                         |
      | TC177_      | RELATIONSHIP_SCOPE                  | Global multi-entity relationship across EMEA and APAC subsidiaries                                            |
      | TC178_      | MARKET_SENSITIVE_INFORMATION        | Client is insider at a listed company                                                                         |
      | TC179_      | SAR                                 | Y                                                                                                             |
      | TC190_      | RELATION_BIOGRAPHY                  | Client has longstanding relationship with the institution, spanning multiple jurisdictions and product lines. |
      | TC192_      | LEGAL_FORM                          | Societe Anonyme (SA)                                                                                          |
      | TC195_      | MANDATE_OPENING_PLACE               | Zurich Paradeplatz Branch                                                                                     |
      | TC197_      | CLIENT_INTRODUCED_BY                | External Law Firm ABC                                                                                         |
      | TC199_      | MEETING_PLACE                       | Client Headquarters, Geneva                                                                                   |
      | TC200_      | INTRODUCED_BY                       | Wealth Manager XYZ                                                                                            |
      | TC201_      | RELATIONSHIP_WITH_OTHER_CLIENTS     | Parent of Client C; Partner of Client D                                                                       |
      | TC203_      | SIGNING_POWER_JOINT_BY              | Director A; Director B; Director C                                                                            |
      | TC208_      | METHOD_OF_DELIVERY                  | Courier                                                                                                       |
      | TC218_      | ADD_INFO_ACCOUNT_PURPOSE            | Long-term investment and wealth preservation                                                                  |
      | TC220_      | COMPLEX_STRUCTURE_COMMENT           | Complex ownership with multiple SPVs and offshore entities                                                    |
      | TC221_      | LSF_IN_CLASSIFICATION               | Class A                                                                                                       |
      | TC222_      | LSF_IN_CLASSIFICATION_SECTION_II    | Section II B                                                                                                  |
      | TC224_      | CATEGORY_OF_ASSETS                  | Real Estate; Equities; Bonds; Alternatives                                                                    |
      | TC225_      | CATEGORY_OF_ASSETS_COMMENT          | High exposure to emerging markets equities                                                                    |
      | TC226_      | SOURCE_OF_WEALTH_EXPLANATION        | Founder exit from tech company in 2018; diversified portfolio since                                           |
      | TC227_      | CLIENT_WEALTH_DSCR                  | Self-made entrepreneur with diversified investments                                                           |
      | TC228_      | SAVINGS_ORIGIN                      | Savings accumulated from salary and bonuses                                                                   |
      | TC229_      | RECEIVED_FROM                       | Parent company and related entities                                                                           |
      | TC231_      | LEGACY_PERSON_OCCUPATION            | Retired university professor and consultant                                                                   |
      | TC232_      | ASSETS_INHERITED_TYPE_VOLUME        | Real estate portfolio; minority equity stakes                                                                 |
      | TC233_      | ASSETS_INHERITED_PERIOD             | 2005-2010                                                                                                     |
      | TC235_      | CRS_ENTITY_TYPE                     | Active NFE                                                                                                    |
      | TC239_      | CHAPTER_3_STATUS                    | Exempt recipient                                                                                              |
      | TC240_      | CHAPTER_4_STATUS                    | Active NFFE                                                                                                   |
      | TC242_      | INTERNET_SEARCH_SUMMARY_EVIDENCE    | Open-source searches performed; no adverse findings beyond dated news                                         |
      | TC243_      | CROSS_BORDER_POLICY                 | Cross-border advisory permitted with restrictions                                                             |
      | TC245_      | REVERSE_SOLICITATION_COMMENT        | Client initiated contact at industry event; evidence collected                                                |
      | TC246_      | CUSTOMER_CAREER_PATH                | Engineer -> Manager -> Founder/CEO                                                                            |
      | TC247_      | CLIENT_ROLE_SENSITIVE_INFORMATION   | Board member at regulated financial institution                                                               |
      | TC251_      | LEGAL_ENTITY_STRUCTURE_RELATED_INFO | Multiple holding companies with cross-shareholdings                                                           |
      | TC253_      | CUSTOMER_TYPE_CODE                  | C                                                                                                             |
      | TC253_      | COMPANY_NAME                        | Reyl SA                                                                                                       |
      | TC253_      | CUSTOMER_NAME                       | Reyl SA                                                                                                       |
      | TC253_      | FIRST_NAME                          |                                                                                                               |
      | TC253_      | LAST_NAME                           |                                                                                                               |
      | TC253_      | INCORPORATION_DATE                  | 20100115                                                                                                      |
      | TC253_      | INCORPORATION_COUNTRY_CODE          | CH                                                                                                            |
      | TC253_      | CUSTOMER_STATUS_CODE                | ACTIVE                                                                                                        |
      | TC253_      | COMPLEX_STRUCTURE                   | N                                                                                                             |
      | TC254_      | PERSON_TITLE                        | Dr                                                                                                            |
      | TC255_      | GENDER_CODE                         | GN0002                                                                                                        |
      | TC256_      | MARITAL_STATUS                      | MARRIED                                                                                                       |
      | TC257_      | CUSTOMER_TYPE_CODE                  | P                                                                                                             |
      | TC257_      | FIRST_NAME                          | Anna                                                                                                          |
      | TC257_      | LAST_NAME                           | Kowalska                                                                                                      |
      | TC257_      | CUSTOMER_NAME                       | Anna Kowalska                                                                                                 |
      | TC257_      | ADDRESS                             | ul. Prosta 51                                                                                                 |
      | TC257_      | ZONE                                | Mazowieckie                                                                                                   |
      | TC257_      | CITY                                | Warszawa                                                                                                      |
      | TC257_      | POSTAL_CODE                         | 00-838                                                                                                        |
      | TC257_      | COUNTRY_OF_RESIDENCE                | PL                                                                                                            |
      | TC257_      | COUNTRY_OF_ORIGIN                   | PL                                                                                                            |
      | TC257_      | NATIONALITY_CODE                    | PL                                                                                                            |
      | TC257_      | DATE_OF_BIRTH                       | 19851224                                                                                                      |
      | TC257_      | GENDER_CODE                         | GN0002                                                                                                        |
      | TC258_      | CUSTOMER_CHANNEL_REMOTE_FLAG        | N                                                                                                             |
      | TC258_      | FACE_TO_FACE_FLAG                   | Y                                                                                                             |
      | TC258_      | RESIDENCE_FLAG                      | Y                                                                                                             |
      | TC258_      | SPECIAL_ATTENTION_FLAG              | N                                                                                                             |
      | TC258_      | BLACK_LISTED_FLAG                   | N                                                                                                             |
      | TC258_      | PEP_FLAG_INGESTED                   | N                                                                                                             |
      | TC259_      | ACQUISITION_DATE                    | 20200101                                                                                                      |
      | TC259_      | CANCELLED_DATE                      |                                                                                                               |
      | TC260_      | CUSTOMER_SEGMENT_1                  | SME                                                                                                           |
      | TC260_      | CUSTOMER_SEGMENT_2                  | VIP                                                                                                           |
      | TC260_      | CUSTOMER_SEGMENT_3                  |                                                                                                               |
      | TC261_      | EMAIL                               | user@example.com                                                                                              |
      | TC261_      | EMAIL_VALID_FROM                    | 20200101000000                                                                                                |
      | TC261_      | EMAIL_VALID_TO                      | 99991231000000                                                                                                |
      | TC261_      | PHONE_COUNTRY_CODE                  | 41                                                                                                            |
      | TC261_      | PHONE_AREA_CODE                     | 22                                                                                                            |
      | TC261_      | PHONE_NUMBER                        | 1234567                                                                                                       |
      | TC261_      | PHONE_EXTENSION                     | 123                                                                                                           |
      | TC261_      | PHONE_VALID_FROM                    | 20200101000000                                                                                                |
      | TC261_      | PHONE_VALID_TO                      | 99991231000000                                                                                                |
      | TC262_      | TAX_NUMBER                          | CH1234567                                                                                                     |
      | TC262_      | TAX_NUMBER_TYPE                     | TIN                                                                                                           |
      | TC262_      | TAX_NUMBER_ISSUED_BY                | CH                                                                                                            |
      | TC263_      | BUSINESS_CLASSIFICATION_SYSTEM      | NAICS                                                                                                         |
      | TC263_      | BUSINESS_CLASSIFICATION_CODE        | 523930                                                                                                        |
      | TC264_      | PRIME_BRANCH_ID                     | BR001                                                                                                         |
      | TC264_      | RELATIONSHIP_MGR_ID                 | EMP001                                                                                                        |
      | TC265_      | CUSTOMER_LEI                        | 5493001KJTIIGC8Y1R12                                                                                          |
      | TC266_      | ALTERNATE_NAME                      | Jon Doe                                                                                                       |
      | TC267_      | CHANNEL                             | Branch                                                                                                        |
      | TC268_      | WIRE_IN_NUMBER                      | 2                                                                                                             |
      | TC268_      | WIRE_OUT_NUMBER                     | 3                                                                                                             |
      | TC268_      | WIRE_IN_VOLUME                      | 1500.00                                                                                                       |
      | TC268_      | WIRE_OUT_VOLUME                     | 2000.50                                                                                                       |
      | TC269_      | CASH_IN_VOLUME                      | 0.00                                                                                                          |
      | TC269_      | CASH_OUT_VOLUME                     | 10.00                                                                                                         |
      | TC269_      | CHECK_IN_VOLUME                     | 25.50                                                                                                         |
      | TC269_      | CHECK_OUT_VOLUME                    | 0.00                                                                                                          |
      | TC270_      | EXPECTED_ANNUAL_TURNOVER            | 99999999999999.99                                                                                             |
      | TC271_      | BALANCE_SHEET_TOTAL                 | 1000000.00                                                                                                    |
      | TC272_      | COMMENTS                            |                                                                                                               |
      | TC273_      | COUNTRY_OF_RESIDENCE                | CH                                                                                                            |
      | TC273_      | COUNTRY_OF_ORIGIN                   | CH                                                                                                            |
      | TC273_      | NATIONALITY_CODE                    | CH                                                                                                            |
      | TC274_      | ADDRESS                             | Rue du Rhone 1, 1204 Geneva                                                                                   |
      | TC274_      | ADDRESS_VALID_FROM                  |                                                                                                               |
      | TC274_      | ADDRESS_VALID_TO                    |                                                                                                               |
      | TC275_      | PEP_FLAG_INGESTED                   | N                                                                                                             |
      | TC275_      | PEP_TYPE_INGESTED                   |                                                                                                               |
      | TC276_      | RCA_FLAG_INGESTED                   | N                                                                                                             |
      | TC276_      | RCA_TYPE_INGESTED                   | RCA Low                                                                                                       |
      | TC276_      | SIE_FLAG_INGESTED                   | N                                                                                                             |
      | TC276_      | SIE_TYPE_INGESTED                   | SIE Low                                                                                                       |
      | TC277_      | ON_INTERNAL_WATCHLIST_FLAG_INGESTED | N                                                                                                             |
      | TC278_      | ID_VALIDATION_STATUS_CODE_INGESTED  | Pending                                                                                                       |
      | TC279_      | EMPLOYEE_FLAG                       | N                                                                                                             |
      | TC279_      | EMPLOYEE_NUMBER                     |                                                                                                               |
      | TC280_      | CUSTOMER_STATUS_CODE                | ACTIVE                                                                                                        |
      | TC281_      | MERCHANT_NUMBER                     | M1234567890                                                                                                   |
      | TC282_      | INTENDED_PRODUCT_USE                | MED                                                                                                           |
      | TC283_      | TRADING_DURATION                    | 0                                                                                                             |
      | TC283_      | EXPECTED_ANNUAL_TURNOVER            | 120000.00                                                                                                     |
      | TC284_      | SAFE_DEPOSIT_BOXES                  | 0                                                                                                             |
      | TC285_      | PUBLIC_FUNDS                        | N                                                                                                             |
      | TC286_      | NEGATIVE_NEWS                       | N                                                                                                             |
      | TC286_      | NEGATIVE_NEWS_MITIGATION            | N                                                                                                             |
      | TC286_      | NN_MITIGATION_COMMENT               |                                                                                                               |
      | TC287_      | MET_ON                              | 20240501                                                                                                      |
      | TC287_      | MEETING_PLACE                       | Geneva                                                                                                        |
      | TC288_      | EXPECTED_NUMBER_TXN_YEARLY          | 100                                                                                                           |
      | TC288_      | EXPECTED_CCY_INFLOW                 | CHF                                                                                                           |
      | TC288_      | EXPECTED_AMOUNT_INFLOW              | 250000.00                                                                                                     |
      | TC288_      | EXPECTED_CCY_OUTFLOW                | USD                                                                                                           |
      | TC288_      | EXPECTED_AMOUNT_OUTFLOW             | 200000.00                                                                                                     |
      | TC289_      | OTHER_BANKING_RELATIONSHIP          | N                                                                                                             |
      | TC289_      | INCOMING_SUBSEQUENT_TRANSFER        | N                                                                                                             |
      | TC290_      | DOCUMENTATION_URL                   | https://docs.example.com/customer/CUST123                                                                     |


  Scenario Outline: Verify that the unwanted customer is not in the database
    Given The "<customer_id>" is not present in Customers table
    Examples:

      | customer_id |
      | TC02_       |
      | TC03_       |
      | TC04_       |
      | TC05_       |
      | TC06_       |
      | TC07_       |
      | TC08_       |
      | TC09_       |
      | TC10_       |
      | TC12_       |
      | TC14_       |
      | TC15_       |
      | TC16_       |
      | TC17_       |
      | TC18_       |
      | TC19_       |
      | TC20_       |
      | TC21_       |
      | TC22_       |
      | TC23_       |
      | TC24_       |
      | TC25_       |
      | TC26_       |
      | TC27_       |
      | TC28_       |
      | TC33_       |
      | TC40_       |
      | TC41_       |
      | TC42_       |
      | TC43_       |
      | TC44_       |
      | TC45_       |
      | TC46_       |
      | TC47_       |
      | TC48_       |
      | TC49_       |
      | TC50_       |
      | TC51_       |
      | TC52_       |
      | TC53_       |
      | TC54_       |
      | TC55_       |
      | TC57_       |
      | TC58_       |
      | TC59_       |
      | TC60_       |
      | TC61_       |
      | TC62_       |
      | TC63_       |
      | TC64_       |
      | TC65_       |
      | TC66_       |
      | TC67_       |
      | TC68_       |
      | TC69_       |
      | TC70_       |
      | TC72_       |
      | TC73_       |
      | TC74_       |
      | TC78_       |
      | TC79_       |
      | TC80_       |
      | TC83_       |
      | TC84_       |
      | TC85_       |
      | TC87_       |
      | TC88_       |
      | TC89_       |
      | TC90_       |
      | TC91_       |
      | TC92_       |
      | TC93_       |
      | TC94_       |
      | TC95_       |
      | TC96_       |
      | TC97_       |
      | TC98_       |
      | TC99_       |
      | TC100_      |
      | TC101_      |
      | TC102_      |
      | TC103_      |
      | TC104_      |
      | TC105_      |
      | TC106_      |
      | TC107_      |
      | TC108_      |
      | TC109_      |
      | TC110_      |
      | TC111_      |
      | TC112_      |
      | TC113_      |
      | TC114_      |
      | TC115_      |
      | TC116_      |
      | TC117_      |
      | TC118_      |
      | TC119_      |
      | TC120_      |
      | TC121_      |
      | TC122_      |
      | TC123_      |
      | TC124_      |
      | TC125_      |
      | TC126_      |
      | TC127_      |
      | TC128_      |
      | TC129_      |
      | TC130_      |
      | TC131_      |
      | TC132_      |
      | TC133_      |
      | TC134_      |
      | TC135_      |
      | TC136_      |
      | TC138_      |
      | TC139_      |
      | TC140_      |
      | TC141_      |
      | TC142_      |
      | TC143_      |
      | TC144_      |
      | TC150_      |
      | TC151_      |
      | TC152_      |
      | TC153_      |
      | TC154_      |
      | TC155_      |
      | TC156_      |
      | TC157_      |
      | TC158_      |
      | TC159_      |
      | TC162_      |
      | TC171_      |
      | TC172_      |
      | TC173_      |
      | TC176_      |
      | TC180_      |
      | TC181_      |
      | TC182_      |
      | TC183_      |
      | TC184_      |
      | TC185_      |
      | TC186_      |
      | TC187_      |
      | TC188_      |
      | TC189_      |
      | TC191_      |
      | TC193_      |
      | TC194_      |
      | TC196_      |
      | TC198_      |
      | TC202_      |
      | TC204_      |
      | TC205_      |
      | TC206_      |
      | TC207_      |
      | TC209_      |
      | TC210_      |
      | TC211_      |
      | TC212_      |
      | TC213_      |
      | TC214_      |
      | TC215_      |
      | TC216_      |
      | TC217_      |
      | TC219_      |
      | TC223_      |
      | TC230_      |
      | TC234_      |
      | TC236_      |
      | TC237_      |
      | TC238_      |
      | TC241_      |
      | TC244_      |
      | TC248_      |
      | TC249_      |
      | TC250_      |
      | TC252_      |
