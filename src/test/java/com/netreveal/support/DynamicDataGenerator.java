package com.netreveal.support;

import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

public final class DynamicDataGenerator {

    private static final SecureRandom RANDOM = new SecureRandom();

    private DynamicDataGenerator() {
    }

    public static String generateUniqueSuffix(int length) {
        String base36 = Long.toString(Math.abs(RANDOM.nextLong()), 36).toUpperCase(Locale.ROOT);
        if (base36.length() < length) {
            StringBuilder sb = new StringBuilder(base36);
            while (sb.length() < length) {
                sb.append(Integer.toString(RANDOM.nextInt(36), 36).toUpperCase(Locale.ROOT));
            }
            base36 = sb.toString();
        }
        return base36.substring(0, length);
    }

    public static Map<String, String> generateDynamicVariables() {
        List<Map<String, String>> idCombinations = new ArrayList<>();
        idCombinations.add(createIdCombo("Passport", "Passport", "IRN0192", "US"));
        idCombinations.add(createIdCombo("SSN", "SSN", "AFG0090", "US"));
        idCombinations.add(createIdCombo("Passport", "US Passport", "IRN0192", "US"));
        idCombinations.add(createIdCombo("SSN", "SSN", "54321", "US"));

        Map<String, String> selected = idCombinations.get(RANDOM.nextInt(idCombinations.size()));

        final String uniqueSuffix = generateUniqueSuffix(5);
        final String uniqueSuffix1 = generateUniqueSuffix(5);

        Map<String, String> vars = new HashMap<>();
        vars.put("messageId", "MSG-" + uniqueSuffix);
        vars.put("refId", "REF-" + uniqueSuffix);
        vars.put("profileID", "PROF-" + uniqueSuffix);
        vars.put("paymentId", "PAYID-" + uniqueSuffix);
        vars.put("originalTransactionId", "OTID-" + uniqueSuffix);
        vars.put("transactionCode", "TXNCODE-" + uniqueSuffix);
        vars.put("transactionReference", "TXREF-" + uniqueSuffix);
        vars.put("origiTrxId", "ORGTRREF-" + uniqueSuffix);
        vars.put("invoiceNumber", "INV-" + uniqueSuffix);
        vars.put("invoiceNumber1", "INV-" + uniqueSuffix1);
        vars.put("poNumber", "PO-" + RANDOM.nextInt(10_000));
        vars.put("EID", "EID-" + uniqueSuffix);
        vars.put("EID1", "EID-" + uniqueSuffix1);
        vars.put("PID", "PID-" + uniqueSuffix);
        vars.put("PROFID", "PROFID-" + uniqueSuffix);
        vars.put("walletIdentifier", "WALLET" + (RANDOM.nextInt(9000) + 1000));
        vars.put("senderReferenceNumber", "SENDREF-" + uniqueSuffix);
        vars.put("diplomatId", "DIP-" + uniqueSuffix);
        vars.put("diplomatId1", "DIP-" + uniqueSuffix1);
        vars.put("registrationNumber", "REG-" + uniqueSuffix);
        vars.put("accountId", "ACCID-" + uniqueSuffix);
        vars.put("accountNumber", "ACCN-" + uniqueSuffix);

        vars.put("idType", selected.get("idType"));
        vars.put("idName", selected.get("idName"));
        vars.put("idNumber", selected.get("idNumber"));
        vars.put("idIssuedCountry", selected.get("idIssuedCountry"));
        vars.put("country", selected.get("idIssuedCountry"));

        return vars;
    }

    private static Map<String, String> createIdCombo(String type, String name, String number, String country) {
        Map<String, String> combo = new HashMap<>();
        combo.put("idType", type);
        combo.put("idName", name);
        combo.put("idNumber", number);
        combo.put("idIssuedCountry", country);
        return combo;
    }
}
