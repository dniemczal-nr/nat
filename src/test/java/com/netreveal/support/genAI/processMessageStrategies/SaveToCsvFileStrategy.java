package com.netreveal.support.genAI.processMessageStrategies;

import com.netreveal.support.TestDataHandler;

import java.util.LinkedHashMap;

public class SaveToCsvFileStrategy implements ChatMessageProcessingStrategy {
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private LinkedHashMap<String, LinkedHashMap<String, String>> rowData = new LinkedHashMap<>();
    private String rowIdInUse;

    //w innej klasie czytam csv-ke wejsciową z niej biore jeden row -> przekazuje do strategy tutaj -> tutaj operuje
    // na tym row - tutaj moge brac dowolną wartosc kolumny i przetwarzac jako message dla lub od czata,
    // doklejac nowe kolumny powstale z odpowiedzi czata i jej obrobki
    public void addRowIdInUseToWorkOn(String rowId) {
        this.rowData.put(rowId, new LinkedHashMap<>());
    }

    public void addSpecifiedColumnDataToRowInUse(String columnName, String columnValue) {
        if (rowData.get(rowIdInUse) != null) {
            rowData.get(rowIdInUse).put(columnName, columnValue);
        } else {
            throw new RuntimeException("addSpecifiedColumnDataToRowInUse() -> such row ID does NOT exists!");
        }
    }

    public void setRowToWorkOnNow(String rowIdInUse) {
        this.rowIdInUse = rowIdInUse;
    }

    public void printRowData() {
        for (String key : rowData.keySet()) {
            System.out.println("Column: " + key + ", Data: " + rowData.get(key));
        }
    }

    public static String removeLineBreaks(String input) {
        if (input == null) {
            logger.warn("removeLineBreaks() -> No passed input");
            return null;
        }
        return input.replace("\n", "").replace("\r", "");
    }


    public static String addCharacterBeforeNewline(String input, String characterToAdd) {
        if (input == null || input.isEmpty()) {
            return input;
        }
        StringBuilder modifiedString = new StringBuilder();
        modifiedString.append(characterToAdd);

        for (int i = 0; i < input.length(); i++) {
            char currentChar = input.charAt(i);
            if (currentChar == '\n' && i != input.length() - 1) {
                modifiedString.append(currentChar).append(characterToAdd);
            } else {
                modifiedString.append(currentChar);
            }
        }
        return modifiedString.toString();
    }

    @Override
    public void processMessage(String chatMessage, String role) {
        //responseListToSaveInCsv.
    }

    public void saveFinalCsvFile() {

    }
}