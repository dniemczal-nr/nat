package com.netreveal.support.genAI.chatCooperationStrategies;

import com.netreveal.support.TestDataHandler;

import java.util.LinkedHashMap;

/**
 * This strategy is designed to work with CSV files. It gets data from a CSV file, passes it to chat,
 * chat processes the data, and then writes the processed data back to the CSV file. This is designed to work with one
 * file at a time. To work on multiple files, just use multiple instances of this strategy.
 *
 * @author Bartosz Galazka (Poznan Office)
 */
public class WorkWithCsvFileStrategy extends ChatCooperationStrategy {
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private LinkedHashMap<String, LinkedHashMap<String, String>> mappedCsvInput = new LinkedHashMap<>();
    private LinkedHashMap<String, String> currentRowData = new LinkedHashMap<>();
    private String rowIdInUse;

    /**
     * Use this method first to set CSV data to work within this object.
     * This is necessary before calling any other methods in this class.
     *
     * @param mappedCsvInput - A LinkedHashMap returned by e.g. parseFileWithHeadersToMap() in TestDataHandler class.
     */
    public void setMappedCsvInput(LinkedHashMap<String, LinkedHashMap<String, String>> mappedCsvInput) {
        this.mappedCsvInput = mappedCsvInput;
    }

    //w innej klasie zmieniam csv-ke wejsciową na mapę i z niej biore jeden row -> przekazuje do strategy tutaj -> tutaj operuje
    // na tym row - tutaj moge brac dowolną wartosc kolumny i przetwarzac jako message dla lub od czata,
    // doklejac nowe kolumny powstale z odpowiedzi czata i jej obrobki

    private void addOrOverrideRowDataInMappedCsv(String rowId, LinkedHashMap<String, String> newRowData) {
        mappedCsvInput.put(rowId, newRowData);
    }

    private void addOrOverrideColumnDataInRowInUse(String columnName, String columnValue) {
        currentRowData.put(columnName, columnValue);
    }

    private String getSpecifiedColumnDataFromRowInUse(String columnName) {
        if (currentRowData.get(columnName) != null) {
            return currentRowData.get(rowIdInUse);
        } else {
            throw new RuntimeException("getSpecifiedColumnDataFromRowInUse() -> such column name does NOT exists!");
        }
    }

    public void printRowData() {
        for (String key : currentRowData.keySet()) {
            System.out.println("Column: " + key + ", Data: " + currentRowData.get(key));
        }
    }

    private static String removeLineBreaks(String input) {
        if (input == null) {
            logger.warn("removeLineBreaks() -> No passed input");
            return null;
        }
        return input.replace("\n", "").replace("\r", "");
    }

    private static String addCharacterBeforeNewline(String input, String characterToAdd) {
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

    /**
     * Method to ask chat to make something with our column
     * if you pass some history file path in @param historyFilePath
     * context will be ignored. If file does not exist then @param context will be taken into account.
     *
     * @param context         - context of the request
     * @param historyFilePath - path to the history file
     * @param message         - task message to be sent to chat
     * @param columnName      - name of the column to be used in the task
     */
    private String getColumnValueAndProcessWithChat(,
                                                    String message, String columnName) {
        String columnValue = getSpecifiedColumnDataFromRowInUse(columnName);
        UserMessage userMessage = new UserMessage();
        userMessage.setTaskMessageWhatToDoWithTheValue(message, columnValue);
        return genAiChat.sendMessageAndGetResponse(context, userMessage.getFullTaskMessage(),
                historyFilePath);
    }

    /**
     * Analyze a column value from currently processed row
     * with chat assistance and add a new column based on the analysis to the row.
     */
    public void analyzeColumnAndAddNewColumn(String columnNameToAnalyse,
                                             String newColumnName,
                                             String taskPrompt) {
        getColumnValueAndProcessWithChat(columnNameToAnalyse, taskPrompt);
    }

    public void changeOrAddColumnValueRowByRow(
            String columnName) {
        boolean columnExists = mappedCsvInput.entrySet().iterator().next().getValue().get(columnName) != null;

        if (columnExists) {

        }
    }

    public void saveFinalCsvFile() {

    }
}