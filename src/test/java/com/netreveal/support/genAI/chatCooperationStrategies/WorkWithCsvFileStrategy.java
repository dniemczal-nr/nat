package com.netreveal.support.genAI.chatCooperationStrategies;

import com.netreveal.support.TestDataHandler;

import java.util.LinkedHashMap;

public class WorkWithCsvFileStrategy implements ChatCooperationStrategy {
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

    public void getSpecifiedColumnDataFromRowInUse(String columnName) {
        if (rowData.get(rowIdInUse) != null) {
            if (rowData.get(rowIdInUse).get(columnName) != null) {
                rowData.get(rowIdInUse).get(columnName);
            } else {
                throw new RuntimeException("addSpecifiedColumnDataToRowInUse() -> such column name does NOT exists!");
            }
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

    public void changeOrAddColumnValueRowByRow(LinkedHashMap<String, LinkedHashMap<String, String>> mappedCsvInput,
                                               String columnName) {
        mappedCsvInput.get()
        String fileRowIdName = "CDID";
        LinkedHashMap<String, LinkedHashMap<String, String>> mappedInputCsv
                = testDataHandler.parseFileWithHeadersToMap(
                "./testFiles/forGenAiPurposes/wlmAlertDetection/deltaDetection",
                "WlmDeltaChecks.csv", ";", fileRowIdName);
    }

    //public void processMessageAnd

    @Override
    public void processMessage(String chatMessage, String role) {

    }

    public void saveFinalCsvFile() {

    }
}