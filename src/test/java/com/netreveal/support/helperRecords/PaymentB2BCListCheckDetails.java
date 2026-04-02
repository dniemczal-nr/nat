package com.netreveal.support.helperRecords;


import java.util.Map;

public class PaymentB2BCListCheckDetails {

    // Detection List Check descriptions
    public static final String PAYMENT_FIELDS_AGAINST_SANCTIONED_COUNTRIES =
            "Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Sanctioned_Countries_B2BC has a(n) Exact Free Text Match with the data source field creditoragentinstruction or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Sanctioned_Countries_B2BC has a(n) Exact Free Text Match with the data source field contrapaymentnotes or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Sanctioned_Countries_B2BC has a(n) Exact Free Text Match with the data source field additionalmessageinfo or Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Sanctioned_Countries_B2BC has a(n) Exact Free Text Match with the data source field messageinstructions";
    public static final String ADDITIONAL_MESSAGE_INFO_B2BC_INTERNAL_LIST =
            "Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_CNTRY_B2BC_Full has a(n) Free Text Match >= 85% with the data source field additionalmessageinfo or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_IND_B2BC_Full has a(n) Free Text Match >= 85% with the data source field additionalmessageinfo or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_ENT_B2BC_Full has a(n) Free Text Match >= 85% with the data source field additionalmessageinfo or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_IND_B2BC_Full has a(n) Free Text Match >= 85% with the data source field additionalmessageinfo or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_ENT_B2BC_Full has a(n) Free Text Match >= 85% with the data source field additionalmessageinfo or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_CNTRY_B2BC_Full has a(n) Free Text Match >= 85% with the data source field additionalmessageinfo";
    public static final String ADDITIONAL_MESSAGE_INFO_WC_ADVERSE_MEDIA =
            "Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index EXTENDED_Name_B2BC_Paymt_AM has a(n) Weighted Fuzzy Match >= 90% with the data source field additionalmessageinfo";
    public static final String ADDITIONAL_MESSAGE_INFO_WC_PEP =
            "Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Name_B2BC_Paymt_PEP has a(n) Weighted Fuzzy Match >= 90% with the data source field additionalmessageinfo";
    public static final String ADDITIONAL_MESSAGE_INFO_WC_SANCTIONS =
            "Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index ADDRESS_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field additionalmessageinfo or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index SSN_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field additionalmessageinfo or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index Passport_Num_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field additionalmessageinfo or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index ID_Number_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field additionalmessageinfo or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index EXTENDED_Name_B2BC_Paymt_SNC has a(n) Free Text Match >= 85% with the data source field additionalmessageinfo";
    public static final String CONTRA_PAYMENT_NOTES_B2BC_INTERNAL_LIST =
            "Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_ENT_B2BC_Full has a(n) Free Text Match >= 85% with the data source field contrapaymentnotes or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_IND_B2BC_Full has a(n) Free Text Wide Match >= 85% with the data source field contrapaymentnotes or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_CNTRY_B2BC_Full has a(n) Free Text Match >= 85% with the data source field contrapaymentnotes or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_ENT_B2BC_Full has a(n) Free Text Match >= 85% with the data source field contrapaymentnotes or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_IND_B2BC_Full has a(n) Free Text Wide Match >= 85% with the data source field contrapaymentnotes or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_CNTRY_B2BC_Full has a(n) Free Text Match >= 85% with the data source field contrapaymentnotes";
    public static final String CONTRA_PAYMENT_NOTES_WC_ADVERSE_MEDIA =
            "Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index EXTENDED_Name_B2BC_Paymt_AM has a(n) Weighted Fuzzy Match >= 90% with the data source field contrapaymentnotes";
    public static final String CONTRA_PAYMENT_NOTES_WC_PEP =
            "Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Name_B2BC_Paymt_PEP has a(n) Weighted Fuzzy Match >= 90% with the data source field contrapaymentnotes";
    public static final String CONTRA_PAYMENT_NOTES_WC_SANCTIONS =
            "Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index ADDRESS_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field contrapaymentnotes or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index SSN_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field contrapaymentnotes or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index Passport_Num_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field contrapaymentnotes or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index ID_Number_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field contrapaymentnotes or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index EXTENDED_Name_B2BC_Paymt_SNC has a(n) Free Text Match >= 85% with the data source field contrapaymentnotes";
    public static final String CREDITO_AGENT_INSTRUCTION_B2BC_INTERNAL_LIST =
            "Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_CNTRY_B2BC_Full has a(n) Free Text Match >= 85% with the data source field creditoragentinstruction or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_IND_B2BC_Full has a(n) Free Text Match >= 85% with the data source field creditoragentinstruction or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_ENT_B2BC_Full has a(n) Free Text Match >= 85% with the data source field creditoragentinstruction or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_IND_B2BC_Full has a(n) Free Text Match >= 85% with the data source field creditoragentinstruction or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_ENT_B2BC_Full has a(n) Free Text Match >= 85% with the data source field creditoragentinstruction or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_CNTRY_B2BC_Full has a(n) Free Text Match >= 85% with the data source field creditoragentinstruction";
    public static final String CREDITO_AGENT_INSTRUCTION_WC_ADVERSE_MEDIA =
            "Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index EXTENDED_Name_B2BC_Paymt_AM has a(n) Weighted Fuzzy Match >= 90% with the data source field creditoragentinstruction";
    public static final String CREDITO_AGENT_INSTRUCTION_WC_PEP =
            "Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Name_B2BC_Paymt_PEP has a(n) Weighted Fuzzy Match >= 90% with the data source field creditoragentinstruction";
    public static final String CREDITO_AGENT_INSTRUCTION_WC_SANCTIONS =
            "Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index SSN_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field creditoragentinstruction or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index ADDRESS_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field creditoragentinstruction or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index EXTENDED_Name_B2BC_Paymt_SNC has a(n) Free Text Match >= 85% with the data source field creditoragentinstruction or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index ID_Number_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field creditoragentinstruction or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index Passport_Num_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field creditoragentinstruction";
    public static final String MESSAGE_INSTRUCTION_B2BC_INTERNAL_LIST =
            "Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_CNTRY_B2BC_Full has a(n) Free Text Match >= 85% with the data source field messageinstructions or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_IND_B2BC_Full has a(n) Free Text Match >= 85% with the data source field messageinstructions or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Full_Name_ENT_B2BC_Full has a(n) Free Text Match >= 85% with the data source field messageinstructions or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_IND_B2BC_Full has a(n) Free Text Match >= 85% with the data source field messageinstructions or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_ENT_B2BC_Full has a(n) Free Text Match >= 85% with the data source field messageinstructions or Generate an alert when  there is an entry in the B2BC Internal List list where and the index Alias_Name_CNTRY_B2BC_Full has a(n) Free Text Match >= 85% with the data source field messageinstructions";
    public static final String MESSAGE_INSTRUCTION_WC_ADVERSE_MEDIA =
            "Generate an alert when  there is an entry in the B2BC ADVERSE MEDIA list where and the index EXTENDED_Name_B2BC_Paymt_AM has a(n) Weighted Fuzzy Match >= 90% with the data source field messageinstructions";
    public static final String MESSAGE_INSTRUCTION_WC_PEP =
            "Generate an alert when  there is an entry in the WORLDCHECK list where and the index EXTENDED_Name_B2BC_Paymt_PEP has a(n) Weighted Fuzzy Match >= 90% with the data source field messageinstructions";
    public static final String MESSAGE_INSTRUCTION_WC_SANCTIONS =
            "Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index ADDRESS_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field messageinstructions or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index SSN_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field messageinstructions or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index Passport_Num_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field messageinstructions or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index ID_Number_B2BC_Paymt_SNC has a(n) Exact Free Text Match with the data source field messageinstructions or Generate an alert when  there is an entry in the B2BC SANCTIONS list where and the index EXTENDED_Name_B2BC_Paymt_SNC has a(n) Free Text Match >= 85% with the data source field messageinstructions";

    // Data source conditions (placeholders, update as per your logic)
    public static final String PAYMENT_FIELDS_AGAINST_SANCTIONED_COUNTRIES_CONDITION =
            "the data source field screeningchannel is equal to the value RT";
    public static final String ADDITIONAL_MESSAGE_INFO_B2BC_INTERNAL_LIST_CONDITION =
            "the data source field screeningchannel is equal to the value RT";
    public static final String ADDITIONAL_MESSAGE_INFO_WC_ADVERSE_MEDIA_CONDITION =
            "the data source field advmediacheckenabled is equal to the value Y and the data source field screeningchannel is equal to the value BATCH";
    public static final String ADDITIONAL_MESSAGE_INFO_WC_PEP_CONDITION =
            "the data source field pepcheckenabled is equal to the value Y and the data source field screeningchannel is equal to the value BATCH";
    public static final String ADDITIONAL_MESSAGE_INFO_WC_SANCTIONS_CONDITION =
            "the data source field sanctionscheckenabled is equal to the value Y and the data source field screeningchannel is equal to the value RT";
    public static final String CONTRA_PAYMENT_NOTES_B2BC_INTERNAL_LIST_CONDITION =
            "the data source field screeningchannel is equal to the value RT";
    public static final String CONTRA_PAYMENT_NOTES_WC_ADVERSE_MEDIA_CONDITION =
            "the data source field advmediacheckenabled is equal to the value Y and the data source field screeningchannel is equal to the value BATCH";
    public static final String CONTRA_PAYMENT_NOTES_WC_PEP_CONDITION =
            "the data source field pepcheckenabled is equal to the value Y and the data source field screeningchannel is equal to the value BATCH";
    public static final String CONTRA_PAYMENT_NOTES_WC_SANCTIONS_CONDITION =
            "the data source field sanctionscheckenabled is equal to the value Y and the data source field screeningchannel is equal to the value RT";
    public static final String CREDITO_AGENT_INSTRUCTION_B2BC_INTERNAL_LIST_CONDITION =
            "the data source field screeningchannel is equal to the value RT";
    public static final String CREDITO_AGENT_INSTRUCTION_WC_ADVERSE_MEDIA_CONDITION =
            "the data source field advmediacheckenabled is equal to the value Y and the data source field screeningchannel is equal to the value BATCH";
    public static final String CREDITO_AGENT_INSTRUCTION_WC_PEP_CONDITION =
            "the data source field pepcheckenabled is equal to the value Y and the data source field screeningchannel is equal to the value BATCH";
    public static final String CREDITO_AGENT_INSTRUCTION_WC_SANCTIONS_CONDITION =
            "the data source field sanctionscheckenabled is equal to the value Y and the data source field screeningchannel is equal to the value RT";
    public static final String MESSAGE_INSTRUCTION_B2BC_INTERNAL_LIST_CONDITION =
            "the data source field screeningchannel is equal to the value RT";
    public static final String MESSAGE_INSTRUCTION_WC_ADVERSE_MEDIA_CONDITION =
            "the data source field advmediacheckenabled is equal to the value Y and the data source field screeningchannel is equal to the value BATCH";
    public static final String MESSAGE_INSTRUCTION_WC_PEP_CONDITION =
            "the data source field pepcheckenabled is equal to the value Y and the data source field screeningchannel is equal to the value BATCH";
    public static final String MESSAGE_INSTRUCTION_WC_SANCTIONS_CONDITION =
            "the data source field sanctionscheckenabled is equal to the value Y and the data source field screeningchannel is equal to the value RT";

    // Map for detection rules
    public static final Map<String, String> PAYMENT_B2BC_LIST_CHECKS = Map.ofEntries(
            Map.entry("Payment fields against Sanctioned Countries", PAYMENT_FIELDS_AGAINST_SANCTIONED_COUNTRIES),
            Map.entry("additionalMessageInfo against B2BC Internal List", ADDITIONAL_MESSAGE_INFO_B2BC_INTERNAL_LIST),
            Map.entry("additionalMessageInfo against WC Adverse Media", ADDITIONAL_MESSAGE_INFO_WC_ADVERSE_MEDIA),
            Map.entry("additionalMessageInfo against WC PEP", ADDITIONAL_MESSAGE_INFO_WC_PEP),
            Map.entry("additionalMessageInfo against WC Sanctions", ADDITIONAL_MESSAGE_INFO_WC_SANCTIONS),
            Map.entry("contraPaymentNotes against B2BC Internal List", CONTRA_PAYMENT_NOTES_B2BC_INTERNAL_LIST),
            Map.entry("contraPaymentNotes against WC Adverse Media", CONTRA_PAYMENT_NOTES_WC_ADVERSE_MEDIA),
            Map.entry("contraPaymentNotes against WC PEP", CONTRA_PAYMENT_NOTES_WC_PEP),
            Map.entry("contraPaymentNotes against WC Sanctions", CONTRA_PAYMENT_NOTES_WC_SANCTIONS),
            Map.entry("creditorAgentInstruction against B2BC Internal List", CREDITO_AGENT_INSTRUCTION_B2BC_INTERNAL_LIST),
            Map.entry("creditorAgentInstruction against WC Adverse Media", CREDITO_AGENT_INSTRUCTION_WC_ADVERSE_MEDIA),
            Map.entry("creditorAgentInstruction against WC PEP", CREDITO_AGENT_INSTRUCTION_WC_PEP),
            Map.entry("creditorAgentInstruction against WC Sanctions", CREDITO_AGENT_INSTRUCTION_WC_SANCTIONS),
            Map.entry("messageInstruction against B2BC Internal List", MESSAGE_INSTRUCTION_B2BC_INTERNAL_LIST),
            Map.entry("messageInstruction against WC Adverse Media", MESSAGE_INSTRUCTION_WC_ADVERSE_MEDIA),
            Map.entry("messageInstruction against WC PEP", MESSAGE_INSTRUCTION_WC_PEP),
            Map.entry("messageInstruction against WC Sanctions", MESSAGE_INSTRUCTION_WC_SANCTIONS)
    );

    // Map for data source conditions
    public static final Map<String, String> PAYMENT_B2BC_DATA_SOURCE_CONDITIONS = Map.ofEntries(
            Map.entry("Payment fields against Sanctioned Countries", PAYMENT_FIELDS_AGAINST_SANCTIONED_COUNTRIES_CONDITION),
            Map.entry("additionalMessageInfo against B2BC Internal List", ADDITIONAL_MESSAGE_INFO_B2BC_INTERNAL_LIST_CONDITION),
            Map.entry("additionalMessageInfo against WC Adverse Media", ADDITIONAL_MESSAGE_INFO_WC_ADVERSE_MEDIA_CONDITION),
            Map.entry("additionalMessageInfo against WC PEP", ADDITIONAL_MESSAGE_INFO_WC_PEP_CONDITION),
            Map.entry("additionalMessageInfo against WC Sanctions", ADDITIONAL_MESSAGE_INFO_WC_SANCTIONS_CONDITION),
            Map.entry("contraPaymentNotes against B2BC Internal List", CONTRA_PAYMENT_NOTES_B2BC_INTERNAL_LIST_CONDITION),
            Map.entry("contraPaymentNotes against WC Adverse Media", CONTRA_PAYMENT_NOTES_WC_ADVERSE_MEDIA_CONDITION),
            Map.entry("contraPaymentNotes against WC PEP", CONTRA_PAYMENT_NOTES_WC_PEP_CONDITION),
            Map.entry("contraPaymentNotes against WC Sanctions", CONTRA_PAYMENT_NOTES_WC_SANCTIONS_CONDITION),
            Map.entry("creditorAgentInstruction against B2BC Internal List", CREDITO_AGENT_INSTRUCTION_B2BC_INTERNAL_LIST_CONDITION),
            Map.entry("creditorAgentInstruction against WC Adverse Media", CREDITO_AGENT_INSTRUCTION_WC_ADVERSE_MEDIA_CONDITION),
            Map.entry("creditorAgentInstruction against WC PEP", CREDITO_AGENT_INSTRUCTION_WC_PEP_CONDITION),
            Map.entry("creditorAgentInstruction against WC Sanctions", CREDITO_AGENT_INSTRUCTION_WC_SANCTIONS_CONDITION),
            Map.entry("messageInstruction against B2BC Internal List", MESSAGE_INSTRUCTION_B2BC_INTERNAL_LIST_CONDITION),
            Map.entry("messageInstruction against WC Adverse Media", MESSAGE_INSTRUCTION_WC_ADVERSE_MEDIA_CONDITION),
            Map.entry("messageInstruction against WC PEP", MESSAGE_INSTRUCTION_WC_PEP_CONDITION),
            Map.entry("messageInstruction against WC Sanctions", MESSAGE_INSTRUCTION_WC_SANCTIONS_CONDITION)
    );
}

