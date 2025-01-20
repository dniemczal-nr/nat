package com.netreveal.support.genAI.chatCooperationStrategies;

import com.netreveal.support.TestDataHandler;
import com.netreveal.support.Utils;

import java.util.LinkedHashMap;
import java.util.function.BiConsumer;

/**
 * This strategy is designed to work with CSV files. It gets data from a CSV file, passes it to chat,
 * chat processes the data, and then writes the processed data back to the CSV file. This is designed to work with one
 * file at a time. To work on multiple files, just use multiple instances of this strategy.
 *
 * @author Bartosz Galazka (Poznan Office)
 */
public class WorkWithTxtFileStrategy extends ChatCooperationStrategy {
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private LinkedHashMap<String, LinkedHashMap<String, String>> mappedTxtInput = new LinkedHashMap<>();
    private LinkedHashMap<String, String> currentRowData = new LinkedHashMap<>();
    private String currentlyAnalyzedColumnName = null;
    private String newColumnNameToAdd = null;
    private String currentPrompt = null;

    private String rowIdInUse;

    /**
     * Use this method first to set CSV data to work within this object.
     * This is necessary before calling any other methods in this class.
     *
     * @param mappedTxtInput - A LinkedHashMap returned by e.g. parseFileWithHeadersToMap() in TestDataHandler class.
     */
    public void setMappedTxtInput(LinkedHashMap<String, LinkedHashMap<String, String>> mappedTxtInput) {
        this.mappedTxtInput = mappedTxtInput;
    }

    //w innej klasie zmieniam csv-ke wejsciową na mapę i z niej biore jeden row -> przekazuje do strategy tutaj -> tutaj operuje
    // na tym row - tutaj moge brac dowolną wartosc kolumny i przetwarzac jako message dla lub od czata,
    // doklejac nowe kolumny powstale z odpowiedzi czata i jej obrobki

    private void addOrOverrideRowDataInMappedTxt(String rowId, LinkedHashMap<String, String> newRowData) {
        mappedTxtInput.put(rowId, newRowData);
    }

    private void addOrOverrideColumnDataInRowInUse(String columnName, String columnValue) {
        currentRowData.put(columnName, columnValue);
    }

    private String getSpecifiedColumnDataFromRowInUse(String columnName) {
        if (currentRowData.get(columnName) != null) {
            return currentRowData.get(columnName);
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
     * @param message    - task message to be sent to chat
     * @param columnName - name of the column to be used in the task
     */
    private String getColumnValueAndProcessWithChat(String message, String columnName) {
        String columnValue = getSpecifiedColumnDataFromRowInUse(columnName);
        UserMessage userMessage = new UserMessage();
        userMessage.setTaskMessageWhatToDoWithTheValue(message, columnValue);
        return genAiChat.sendMessageAndGetResponse(userMessage.getFullTaskMessage()).trim();
    }

    /**
     * Analyze specified column value from currently processed row
     * with chat assistance and add a new column based on the analysis to the row.
     */
    private void analyzeColumnAndAddNewColumnInRow(String columnNameToAnalyse,
                                                   String newColumnName,
                                                   String taskPrompt) {
        String newColumnValue = getColumnValueAndProcessWithChat(taskPrompt, columnNameToAnalyse);
        if (!currentRowData.containsKey(newColumnName)) {
            currentRowData.put(newColumnName, newColumnValue);
        }
    }

    /**
     * With this method you define column name of the CSV which values will be used for chat analysis to give you
     * some response which you will want to add to new column in the CSV. To set up what is the new column name,
     * use {@link #setNewColumnNameToAdd}
     */
    public void setColumnNameToAnalyzeWithChat(String currentlyAnalyzedColumnName) {
        this.currentlyAnalyzedColumnName = currentlyAnalyzedColumnName;
    }

    /**
     * See {@link #setColumnNameToAnalyzeWithChat} description.
     */
    public void setNewColumnNameToAdd(String newColumnNameToAdd) {
        this.newColumnNameToAdd = newColumnNameToAdd;
    }

    /**
     * Sets the current prompt for the chat to provide instructions
     * on how to proceed with the tasks defined in the available methods.
     * It can be used simply as "what to do with others params". Logic how other params
     * are combined with the prompt is handled by the method itself.
     */
    public void setCurrentPrompt(String currentPrompt) {
        this.currentPrompt = currentPrompt;
    }

    public void setContextForGenAiChat(String currentContext) {
        genAiChat.setChatNewContextOrHistoryFilePath(currentContext, "");
    }

    public void setContextForGenAiChatFromFile(String chatHistoryFilePath) throws RuntimeException {
        if (Utils.doesFileExist(chatHistoryFilePath)) {
            genAiChat.setChatNewContextOrHistoryFilePath("", chatHistoryFilePath);
        } else {
            throw new RuntimeException("setContextForGenAiChatFromFile() -> File does not exist: "
                    + chatHistoryFilePath);
        }
    }

    /**
     * This method analyses all values in specified column of the CSV
     * and adds a new column with value being result of the chat analysis.
     * To use it, first, you need to use perform methods {@link #setColumnNameToAnalyzeWithChat},
     * {@link #setNewColumnNameToAdd} and {@link #setCurrentPrompt}
     */
    public void addColumnBasedOnChatAnalysisOfAnotherOne(String key, LinkedHashMap<String, String> value) {
        rowIdInUse = key;
        currentRowData = value;
        analyzeColumnAndAddNewColumnInRow(currentlyAnalyzedColumnName, newColumnNameToAdd, currentPrompt);
    }

    /**
     * Universal method to perform any task with every row in the CSV file.
     * IMPORTANT: if you want to
     *
     * @param worker decides which task you want to do with the CSV file. Worker means
     *               method that fulfills the contract of being a BiConsumer interface.
     *               An example of implemented workers method:
     *               {@link #addColumnBasedOnChatAnalysisOfAnotherOne}
     */
    //nie bedzie wiecej typów wewnatrz BiConsumera, bo csv ma stałą strukturę
    // - tzn row id oraz mapa z <kolumna, wartosc>
    public void readTxtMappedDataRowByRowAndDoSomething(BiConsumer<String, LinkedHashMap<String, String>> worker) {
        TestDataHandler.processMap(mappedTxtInput, worker);
    }
}