package com.netreveal.support.helperRecords;


import java.util.HashMap;
import java.util.Map;

public class EntityB2BCListCheckDetails {

    public static final String CORPORATE_ENTITY_ENT_WC_ADVERSE_MEDIA_DELTA_CONDITIONS =
            "the data source field advmediacheckenabled is equal to the value Y and "
                    + "the data source field delta_record_flag is equal to the value N and "
                    + "the data source field screeningchannel is equal to the value BATCH";


    public static final String CORPORATE_ENTITY_ENT_WC_ADVERSE_MEDIA_FULL =
            "the data source field advmediacheckenabled is equal to the value Y and "
                    + "the data source field delta_record_flag is equal to the value Y and "
                    + "the data source field screeningchannel is equal to the value BATCH";


    public static final String CORPORATE_AGAINST_ENT__WC_PEP_DELTA =
            "the data source field delta_record_flag is equal to the value N and "
                    + "the data source field pepcheckenabled is equal to the value Y and "
                    + "the data source field screeningchannel is equal to the value BATCH and "
                    + "the data source field screeningtype is equal to the value U";

    public static final String CORPORATE_AGAINST_ENT_WC_PEP_FULL =
            "the data source field delta_record_flag is equal to the value Y and "
                    + "the data source field pepcheckenabled is equal to the value Y and "
                    + "the data source field screeningchannel is equal to the value BATCH and "
                    + "the data source field screeningtype is equal to the value U";

    public static final String ENTITY_AGAINST_ENT_B2BC_INTERNAL_LIST_DELTA =
            "the data source field delta_record_flag is equal to the value N and "
                    + "the data source field screeningchannel is equal to the value BATCH";

    public static final String ENTITY_AGAINST_ENT_B2BC_INTERNAL_LIST_FULL =
            "the data source field delta_record_flag is equal to the value Y and "
                    + "the data source field screeningchannel is equal to the value RT"
                    + " or "
                    + "the data source field delta_record_flag is equal to the value Y and "
                    + "the data source field screeningchannel is equal to the value BATCH";


    public static final String ENTITY_AGAINST_ENT_WC_SANCTIONS_DELTA =
            "the data source field delta_record_flag is equal to the value N "
                    + "and the data source field sanctionscheckenabled is equal to the value Y "
                    + "and the data source field screeningchannel is equal to the value BATCH";


    public static final String ENTITY_AGAINST_ENT_WC_SANCTIONS_FULL =
            "the data source field delta_record_flag is equal to the value Y "
                    + "and the data source field sanctionscheckenabled is equal to the value Y "
                    + "and the data source field screeningchannel is equal to the value RT"
                    + " or "
                    + "the data source field delta_record_flag is equal to the value Y "
                    + "and the data source field sanctionscheckenabled is equal to the value Y "
                    + "and the data source field screeningchannel is equal to the value BATCH";


    public static final String ENTITY_AGAINST_IND_B2BC_INTERNAL_LIST_DELTA =
            "the data source field delta_record_flag is equal to the value N "
                    + "and the data source field screeningchannel is equal to the value BATCH";


    public static final String ENTITY_AGAINST_IND_B2BC_INTERNAL_LIST_FULL =
            "the data source field delta_record_flag is equal to the value Y "
                    + "and the data source field screeningchannel is equal to the value BATCH"
                    + " or "
                    + "the data source field delta_record_flag is equal to the value Y "
                    + "and the data source field screeningchannel is equal to the value RT";

    public static final String ENTITY_AGAINST_IND_WC_ADVERSE_MEDIA_DELTA =
            "the data source field advmediacheckenabled is equal to the value Y "
                    + "and the data source field delta_record_flag is equal to the value N "
                    + "and the data source field screeningchannel is equal to the value BATCH";

    public static final String ENTITY_AGAINST_IND_WC_ADVERSE_MEDIA_FULL =
            "the data source field advmediacheckenabled is equal to the value Y "
                    + "and the data source field delta_record_flag is equal to the value Y "
                    + "and the data source field screeningchannel is equal to the value BATCH";

    public static final String ENTITY_AGAINST_IND_WC_PEP_DELTA =
            "the data source field delta_record_flag is equal to the value N "
                    + "and the data source field pepcheckenabled is equal to the value Y "
                    + "and the data source field screeningchannel is equal to the value BATCH "
                    + "and the data source field screeningtype is equal to the value U";

    public static final String ENTITY_AGAINST_IND_WC_PEP_FULL =
            "the data source field delta_record_flag is equal to the value Y "
                    + "and the data source field pepcheckenabled is equal to the value Y "
                    + "and the data source field screeningchannel is equal to the value BATCH "
                    + "and the data source field screeningtype is equal to the value U";

    public static final String ENTITY_AGAINST_IND_WC_SANCTIONS_DELTA =
            "the data source field delta_record_flag is equal to the value N "
                    + "and the data source field sanctionscheckenabled is equal to the value Y "
                    + "and the data source field screeningchannel is equal to the value BATCH "
                    + "and the data source field screeningtype is equal to the value U";

    public static final String ENTITY_AGAINST_IND_WC_SANCTIONS_FULL =
            "the data source field delta_record_flag is equal to the value Y "
                    + "and the data source field sanctionscheckenabled is equal to the value Y "
                    + "and the data source field screeningchannel is equal to the value RT "
                    + "and the data source field screeningtype is equal to the value U"
                    + " or "
                    + "the data source field delta_record_flag is equal to the value Y "
                    + "and the data source field sanctionscheckenabled is equal to the value Y "
                    + "and the data source field screeningchannel is equal to the value BATCH "
                    + "and the data source field screeningtype is equal to the value U";


    public static final String CORPORATE_ENTITY_ENT_WC_ADVERSE_MEDIA_DELTA_LIST_CHECK =
            "Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index ID_Number_B2BC_ENT_AM_Delta has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_idnumber or Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index EXTENDED_Name_B2BC_ENT_AM_Delta has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Passport_Cntry_B2BC_ENT_AM_Delta has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index EXTENDED_Name_B2BC_ENT_AM_Delta has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Nationality_B2BC_ENT_AM_Delta has a(n) Exact Match with the data source field subject_country";


    public static final String CORPORATE_ENTITY_ENT_WC_ADVERSE_MEDIA_FULL_LIST_CHECK =
            "Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index ID_Number_B2BC_ENT_AM_Full has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_idnumber or Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index EXTENDED_Name_B2BC_ENT_AM_Full has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Passport_Cntry_B2BC_ENT_AM_Full has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index EXTENDED_Name_B2BC_ENT_AM_Full has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Nationality_B2BC_ENT_AM_Full has a(n) Exact Match with the data source field subject_country";

    public static final String CORPORATE_AGAINST_ENT__WC_PEP_DELTA_LIST_CHECK =
            "Generate an alert when  there is an entry in the WORLDCHECK list where and the index ID_Number_B2BC_ENT_PEP_Delta has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_idnumber or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Name_B2BC_ENT_PEP_Delta has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Passport_Cntry_B2BC_ENT_PEP_Delta has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Name_B2BC_ENT_PEP_Delta has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Nationality_B2BC_ENT_PEP_Delta has a(n) Exact Match with the data source field subject_country";


    public static final String CORPORATE_AGAINST_ENT_WC_PEP_FULL_LIST_CHECK =
            "Generate an alert when  there is an entry in the WORLDCHECK list where and the index ID_Number_B2BC_ENT_PEP_Full has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_idnumber or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Name_B2BC_ENT_PEP_Full has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Passport_Cntry_B2BC_ENT_PEP_Full has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Name_B2BC_ENT_PEP_Full has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Nationality_B2BC_ENT_PEP_Full has a(n) Exact Match with the data source field subject_country";


    public static final String ENTITY_AGAINST_ENT_B2BC_INTERNAL_LIST_DELTA_LIST_CHECK =
            "Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_CNTRY_B2BC_Delta has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_country or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_ENT_B2BC_Delta has a(n) Fuzzy Match >= 85% with the data source field subject_name or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_ENT_B2BC_Delta has a(n) Fuzzy Match >= 85% with the data source field subject_name or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_CNTRY_B2BC_Delta has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_country";

    public static final String ENTITY_AGAINST_ENT_B2BC_INTERNAL_LIST_FULL_LIST_CHECK =
            "Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_CNTRY_B2BC_Full has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_country or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_ENT_B2BC_Full has a(n) Fuzzy Match >= 85% with the data source field subject_name or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_ENT_B2BC_Full has a(n) Fuzzy Match >= 85% with the data source field subject_name or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_CNTRY_B2BC_Full has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_country";

    public static final String ENTITY_AGAINST_ENT_WC_SANCTIONS_DELTA_LIST_CHECK =
            "Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index ID_Number_B2BC_ENT_SNC_Delta has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_idnumber or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index EXTENDED_Name_B2BC_ENT_SNC_Delta has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Passport_Cntry_B2BC_ENT_SNC_Delta has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index EXTENDED_Name_B2BC_ENT_SNC_Delta has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Nationality_B2BC_ENT_SNC_Delta has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Sanctioned_Countries_B2BC has a(n) Exact Match with the data source field subject_country";


    public static final String ENTITY_AGAINST_ENT_WC_SANCTIONS_FULL_LIST_CHECK =
            "Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index ID_Number_B2BC_ENT_SNC_Full has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_idnumber or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index EXTENDED_Name_B2BC_ENT_SNC_Full has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Passport_Cntry_B2BC_ENT_SNC_Full has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index EXTENDED_Name_B2BC_ENT_SNC_Full has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Nationality_B2BC_ENT_SNC_Full has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Sanctioned_Countries_B2BC has a(n) Exact Match with the data source field subject_country";


    public static final String ENTITY_AGAINST_IND_B2BC_INTERNAL_LIST_DELTA_LIST_CHECK =
            "Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_CNTRY_B2BC_Delta has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_country or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_IND_B2BC_Delta has a(n) Fuzzy Match >= 85% with the data source field subject_name or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_IND_B2BC_Delta has a(n) Fuzzy Match >= 85% with the data source field subject_name or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_CNTRY_B2BC_Delta has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_country";


    public static final String ENTITY_AGAINST_IND_B2BC_INTERNAL_LIST_FULL_LIST_CHECK =
            "Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_CNTRY_B2BC_Full has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_country or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_IND_B2BC_Full has a(n) Fuzzy Match >= 85% with the data source field subject_name or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_IND_B2BC_Full has a(n) Fuzzy Match >= 85% with the data source field subject_name or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_CNTRY_B2BC_Full has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_country";

    public static final String ENTITY_AGAINST_IND_WC_ADVERSE_MEDIA_DELTA_LIST_CHECK =
            "Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index ID_Number_B2BC_IND_AM_Delta has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_idnumber or Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index EXTENDED_Name_B2BC_IND_AM_Delta has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Passport_Cntry_B2BC_IND_AM_Delta has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index EXTENDED_Name_B2BC_IND_AM_Delta has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Nationality_B2BC_IND_AM_Delta has a(n) Exact Match with the data source field subject_country";

    public static final String ENTITY_AGAINST_IND_WC_ADVERSE_MEDIA_FULL_LIST_CHECK =
            "Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index ID_Number_B2BC_IND_AM_Full has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_idnumber or Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index EXTENDED_Name_B2BC_IND_AM_Full has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Passport_Cntry_B2BC_IND_AM_Full has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index EXTENDED_Name_B2BC_IND_AM_Full has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Nationality_B2BC_IND_AM_Full has a(n) Exact Match with the data source field subject_country";


    public static final String ENTITY_AGAINST_IND_WC_PEP_DELTA_LIST_CHECK =
            "Generate an alert when  there is an entry in the WORLDCHECK list where and the index ID_Number_B2BC_IND_PEP_Delta has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_idnumber or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Name_B2BC_IND_PEP_Delta has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Passport_Cntry_B2BC_IND_PEP_Delta has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Name_B2BC_IND_PEP_Delta has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Nationality_B2BC_IND_PEP_Delta has a(n) Exact Match with the data source field subject_country";

    public static final String ENTITY_AGAINST_IND_WC_PEP_FULL_LIST_CHECK =
            "Generate an alert when  there is an entry in the WORLDCHECK list where and the index ID_Number_B2BC_IND_PEP_Full has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_idnumber or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Name_B2BC_IND_PEP_Full has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Passport_Cntry_B2BC_IND_PEP_Full has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Name_B2BC_IND_PEP_Full has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Nationality_B2BC_IND_PEP_Full has a(n) Exact Match with the data source field subject_country";

    public static final String ENTITY_AGAINST_IND_WC_SANCTIONS_DELTA_LIST_CHECK =
            "Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index ID_Number_B2BC_IND_SNC_Delta has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_idnumber or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index EXTENDED_Name_B2BC_IND_SNC_Delta has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Passport_Cntry_B2BC_IND_SNC_Delta has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index EXTENDED_Name_B2BC_IND_SNC_Delta has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Nationality_B2BC_IND_SNC_Delta has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Sanctioned_Countries_B2BC has a(n) Exact Match with the data source field subject_country";

    public static final String ENTITY_AGAINST_IND_WC_SANCTIONS_FULL_LIST_CHECK =
            "Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index ID_Number_B2BC_IND_SNC_Full has a(n) Weighted Fuzzy Match >= 95% with the data source field subject_idnumber or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index EXTENDED_Name_B2BC_IND_SNC_Full has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Passport_Cntry_B2BC_IND_SNC_Full has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index EXTENDED_Name_B2BC_IND_SNC_Full has a(n) Weighted Fuzzy Match >= 90% with the data source field subject_name and the index Nationality_B2BC_IND_SNC_Full has a(n) Exact Match with the data source field subject_country or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Sanctioned_Countries_B2BC has a(n) Exact Match with the data source field subject_country";


    public static final Map<String, String> LIST_CHECKS = Map.ofEntries(
            Map.entry("Corporate Entity against ENT WC Adverse Media - Delta", CORPORATE_ENTITY_ENT_WC_ADVERSE_MEDIA_DELTA_LIST_CHECK),
            Map.entry("Corporate Entity against ENT WC Adverse Media - Full", CORPORATE_ENTITY_ENT_WC_ADVERSE_MEDIA_FULL_LIST_CHECK),
            Map.entry("Corporate Entity against ENT WC PEP - Delta", CORPORATE_AGAINST_ENT__WC_PEP_DELTA_LIST_CHECK),
            Map.entry("Corporate Entity against ENT WC PEP - Full", CORPORATE_AGAINST_ENT_WC_PEP_FULL_LIST_CHECK),
            Map.entry("Entity against ENT B2BC Internal List - Delta", ENTITY_AGAINST_ENT_B2BC_INTERNAL_LIST_DELTA_LIST_CHECK),
            Map.entry("Entity against ENT B2BC Internal List - Full", ENTITY_AGAINST_ENT_B2BC_INTERNAL_LIST_FULL_LIST_CHECK),
            Map.entry("Entity against ENT WC Sanctions - Delta", ENTITY_AGAINST_ENT_WC_SANCTIONS_DELTA_LIST_CHECK),
            Map.entry("Entity against ENT WC Sanctions - Full", ENTITY_AGAINST_ENT_WC_SANCTIONS_FULL_LIST_CHECK),
            Map.entry("Entity against IND B2BC Internal List - Delta", ENTITY_AGAINST_IND_B2BC_INTERNAL_LIST_DELTA_LIST_CHECK),
            Map.entry("Entity against IND B2BC Internal List - Full", ENTITY_AGAINST_IND_B2BC_INTERNAL_LIST_FULL_LIST_CHECK),
            Map.entry("Entity against IND WC Adverse Media - Delta", ENTITY_AGAINST_IND_WC_ADVERSE_MEDIA_DELTA_LIST_CHECK),
            Map.entry("Entity against IND WC Adverse Media - Full", ENTITY_AGAINST_IND_WC_ADVERSE_MEDIA_FULL_LIST_CHECK),
            Map.entry("Entity against IND WC PEP - Delta", ENTITY_AGAINST_IND_WC_PEP_DELTA_LIST_CHECK),
            Map.entry("Entity against IND WC PEP - Full", ENTITY_AGAINST_IND_WC_PEP_FULL_LIST_CHECK),
            Map.entry("Entity against IND WC Sanctions - Delta", ENTITY_AGAINST_IND_WC_SANCTIONS_DELTA_LIST_CHECK),
            Map.entry("Entity against IND WC Sanctions - Full", ENTITY_AGAINST_IND_WC_SANCTIONS_FULL_LIST_CHECK)
    );


    public static final Map<String, String> RULE_TO_CONDITION = Map.ofEntries(
            Map.entry("Corporate Entity against ENT WC Adverse Media - Delta", CORPORATE_ENTITY_ENT_WC_ADVERSE_MEDIA_DELTA_CONDITIONS),
            Map.entry("Corporate Entity against ENT WC Adverse Media - Full", CORPORATE_ENTITY_ENT_WC_ADVERSE_MEDIA_FULL),
            Map.entry("Corporate Entity against ENT WC PEP - Delta", CORPORATE_AGAINST_ENT__WC_PEP_DELTA),
            Map.entry("Corporate Entity against ENT WC PEP - Full", CORPORATE_AGAINST_ENT_WC_PEP_FULL),
            Map.entry("Entity against ENT B2BC Internal List - Delta", ENTITY_AGAINST_ENT_B2BC_INTERNAL_LIST_DELTA),
            Map.entry("Entity against ENT B2BC Internal List - Full", ENTITY_AGAINST_ENT_B2BC_INTERNAL_LIST_FULL),
            Map.entry("Entity against ENT WC Sanctions - Delta", ENTITY_AGAINST_ENT_WC_SANCTIONS_DELTA),
            Map.entry("Entity against ENT WC Sanctions - Full", ENTITY_AGAINST_ENT_WC_SANCTIONS_FULL),
            Map.entry("Entity against IND B2BC Internal List - Delta", ENTITY_AGAINST_IND_B2BC_INTERNAL_LIST_DELTA),
            Map.entry("Entity against IND B2BC Internal List - Full", ENTITY_AGAINST_IND_B2BC_INTERNAL_LIST_FULL),
            Map.entry("Entity against IND WC Adverse Media - Delta", ENTITY_AGAINST_IND_WC_ADVERSE_MEDIA_DELTA),
            Map.entry("Entity against IND WC Adverse Media - Full", ENTITY_AGAINST_IND_WC_ADVERSE_MEDIA_FULL),
            Map.entry("Entity against IND WC PEP - Delta", ENTITY_AGAINST_IND_WC_PEP_DELTA),
            Map.entry("Entity against IND WC PEP - Full", ENTITY_AGAINST_IND_WC_PEP_FULL),
            Map.entry("Entity against IND WC Sanctions - Delta", ENTITY_AGAINST_IND_WC_SANCTIONS_DELTA),
            Map.entry("Entity against IND WC Sanctions - Full", ENTITY_AGAINST_IND_WC_SANCTIONS_FULL)
    );

    public static Map<String, String> getPaymentDetailsHeaderToCaasFieldMap() {
        Map<String, String> headerToJsonField = new HashMap<>();
        headerToJsonField.put("Original Transaction ID", "originalTransactionId");
        headerToJsonField.put("Rescreening Flag", "rescreeningFlag");
        headerToJsonField.put("Action", "action");
        headerToJsonField.put("Version", "version");
        headerToJsonField.put("Network Mode", "networkMode");
        headerToJsonField.put("Status Code", "statusCd");
        headerToJsonField.put("Language Indicator", "languageInd");
        headerToJsonField.put("Origin Transaction ID", "origiTrxId");
        headerToJsonField.put("Transaction Type", "transactionType");
        headerToJsonField.put("Settlement Currency", "settlementCurrency");
        headerToJsonField.put("Base Currency", "baseCurrency");
        headerToJsonField.put("Instructed Currency", "instructedCurrency");
        headerToJsonField.put("Instructed Amount (Major/Decimal)", "instructedAmountMajDec");
        headerToJsonField.put("Settlement Amount (Major/Decimal)", "settlementAmountMajDec");
        headerToJsonField.put("Additional Information", "additionalInfo");
        headerToJsonField.put("Unstructured Information", "unstructuredInfo");
        return headerToJsonField;
    }

    public static Map<String, String> getTabDetailsHeaderToCaasFieldMap() {
        Map<String, String> headerToJsonField = new HashMap<>();
        headerToJsonField.put("Purpose", "purpose");
        headerToJsonField.put("Contra Payment Notes", "contraPaymentNotes");
        headerToJsonField.put("Message Instructions", "messageInstructions");
        headerToJsonField.put("Creditor Agent Instruction", "creditorAgentInstruction");
        headerToJsonField.put("Additional Message Info", "additionalMessageInfo");
        headerToJsonField.put("Source Of Funds", "sourceOfFunds");

        headerToJsonField.put("Purpose Code", "purposeCode");
        headerToJsonField.put("Purpose Description", "purposeDescription");

        headerToJsonField.put("Invoice Number", "invoiceNumber");
        headerToJsonField.put("Invoice Details", "invoiceDetails");
        headerToJsonField.put("PO Number", "poNumber");

        headerToJsonField.put("Entity Type", "entityType");
        headerToJsonField.put("Entity Sub Type", "entitySubType");
        headerToJsonField.put("ID", "id");
        headerToJsonField.put("Registration Number", "registrationNumber");
        headerToJsonField.put("Profile ID", "profileID");
        headerToJsonField.put("Rescreening Flag", "rescreeningFlag");
        headerToJsonField.put("BID", "bid");
        headerToJsonField.put("BIC", "bic");
        headerToJsonField.put("Name", "name");
        headerToJsonField.put("Alternate Name", "nameAndAddress");
        headerToJsonField.put("Nationality", "nationality");
        headerToJsonField.put("Birth Date", "birthDate");
        headerToJsonField.put("Sender Reference Number", "senderReferenceNumber");
        return headerToJsonField;
    }

}