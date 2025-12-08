package com.netreveal.support.generators;

public record MessageCsvRow(String id, String dsFieldName, String suffix, String hittingValue, String messageType,
                            String xpath, String additionalFieldValue, String additionalXpath, String checkName,
                            String emptyJColumn, String relatedJiraDefects, String xpathId,
                            String realXpath, String filePath, String filename, String present) {
}
