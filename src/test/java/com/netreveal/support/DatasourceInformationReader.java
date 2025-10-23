package com.netreveal.support;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class DatasourceInformationReader {
    private static final Logger logger = LogManager.getLogger();
    private static final String DATASOURCE_INFO_FILE = "testFiles/mxpaths/swift_mx_messages/datasource_informations.txt";
    
    /**
     * Reads datasource_informations.txt and returns a list of required fields for given message type
     * A field can have info about having bictransformer. Then We'll insert three modified fields instead of that one.
     * @param messageType message type (e.g. "camt.027", "pacs.008")
     * @return Map of field names and their expected values
     */
    public static Map<String, List<String>> getRequiredFieldsForMessageType(String messageType) {
        String content = FileReaderSupport.read(DATASOURCE_INFO_FILE);
        Map<String, List<String>> fields = new HashMap<>();
        
        String[] parts;
        for (String line : content.split("\n")) {
            parts = line.trim().split("\\|");
            if (parts.length >= 3 && parts[0].trim().equals(messageType)) {
                String fieldName = parts[1].trim();
                String fieldValue = parts[2].trim();
                if (parts.length >= 5 && Boolean.getBoolean(parts[4])) {
                    // Add all bics
                    if (fieldValue.length() != 11) {
                        logger.error("Bic incorrect: {}", fieldValue);
                        throw new AssertionError("Bic11 has different length than expected.");
                    }

                    // Adding values for bic11, bic8 and iso2
                    List<String> values = fields.getOrDefault(fieldName + "_bic11", new ArrayList<>());
                    values.add(fieldValue);
                    fields.put(fieldName + "_bic11", values);

                    String bic8 = fieldValue.substring(0, 8);
                    values = fields.getOrDefault(fieldName + "_bic8", new ArrayList<>());
                    values.add(bic8);
                    fields.put(fieldName + "_bic8", values);

                    String iso2 = fieldValue.substring(4,6);
                    values = fields.getOrDefault(fieldName + "_iso2", new ArrayList<>());
                    values.add(iso2);
                    fields.put(fieldName + "_iso2", values);
                } else {
                    List<String> values = fields.getOrDefault(fieldName, new ArrayList<>());
                    values.add(fieldValue);
                    fields.put(fieldName, values);
                }
            }
        }
        
        logger.debug("Found {} fields for message type {}", fields.size(), messageType);
        return fields;
    }
    
    /**
     * Extracts message type from filename
     * Example: "camt027.xml" -> "camt.027"
     * removes path, extension and adds dot before last three digits
     */
    public static String getMessageTypeFromFilename(String filename) {
        String baseName = filename.replaceAll("^.*[\\/]", "");
        baseName = baseName.replaceAll("(?i)\\.xml$", "");
        baseName = baseName.replaceFirst("^([a-zA-Z]+)(\\d{3})$", "$1.$2");
        return baseName;
    }
}