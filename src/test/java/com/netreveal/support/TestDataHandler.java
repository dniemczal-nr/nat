package com.netreveal.support;

import com.netreveal.support.pages.AlertCheckEntry;
import com.util.Config;
import jline.internal.Log;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.json.JSONObject;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;
import org.xml.sax.SAXException;

import java.io.*;

import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.function.BiConsumer;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathExpressionException;
import javax.xml.xpath.XPathFactory;

public class TestDataHandler {

    private static final Logger logger = LogManager.getLogger();
    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private SimpleSupport simpleSupport;
    private Utils utils = new Utils();

    private static TestDataHandler instance;

    public static TestDataHandler getInstance() {
        if (instance == null) {
            instance = new TestDataHandler();
        }
        return instance;
    }

    private DatabaseDataHandler getDatabaseDataHandler() {
        return DatabaseDataHandler.getInstance();
    }

    private NodeList getXmlNodesListByTagName(String tagName, Element xmlRootElement) {
        NodeList list = xmlRootElement.getElementsByTagName(tagName);
        if (list.getLength() > 0) {
            return list;
        }
        return null;
    }

    public static <K, V> void processMap(Map<K, V> map, BiConsumer<K, V> worker) {
        for (Map.Entry<K, V> entry : map.entrySet()) {
            worker.accept(entry.getKey(), entry.getValue());
        }
    }

    public static void createFolderIfNotExists(String folderPath) {
        Path path = Paths.get(folderPath);
        try {
            if (Files.notExists(path)) {
                Files.createDirectories(path);
                logger.info("Folder created: " + folderPath);
            } else {
                logger.info("Folder already exists: " + folderPath);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void createNewFile(String outputFilePath, String outputFileName, String content) {
        String fullPath = outputFilePath + "/" + outputFileName;
        try {
            FileWriter myWriter = new FileWriter(fullPath);
            myWriter.write(content);
            myWriter.close();
        } catch (IOException ex) {
            throw new RuntimeException(ex.getMessage());
        }
    }

    public void createNewFile(String outputFilePath, String content) {
        createNewFile(".", outputFilePath, content);
    }

    public Map<String, String> compressAlertCheckEntriesWithSameSubjectIdIntoOneJsonEntry(
            List<AlertCheckEntry> alertCheckEntryList) {
        Map<String, List<AlertCheckEntry>> groupedBySubjectId = alertCheckEntryList.stream()
                .collect(Collectors.groupingBy(AlertCheckEntry::getSubjectId));

        return groupedBySubjectId.entrySet().stream()
                .collect(Collectors.toMap(
                        Map.Entry::getKey,
                        entry -> {
                            List<AlertCheckEntry> entries = entry.getValue();
                            JSONObject subjectJson = new JSONObject();

                            for (int i = 0; i < entries.size(); i++) {
                                AlertCheckEntry checkEntry = entries.get(i);
                                JSONObject entryJson = new JSONObject();
                                entryJson.put("allMatchData", checkEntry.getAllMatchData());
                                entryJson.put("checkName", checkEntry.getCheckName());
                                // Add another fields
                                subjectJson.put("alertCheckEntry_" + (i + 1), entryJson);
                            }
                            return subjectJson.toString();
                        }
                ));
    }

    public LinkedHashMap<String, LinkedHashMap<String, String>> appendValuesFromListToCsvColumnByUniqueId(
            LinkedHashMap<String, LinkedHashMap<String, String>> mappedInputTxt,
            Map<String, String> newValues,
            String columnName,
            String separatorString) {

        for (Map.Entry<String, LinkedHashMap<String, String>> entry : mappedInputTxt.entrySet()) {
            String uniqueRowIdFromInputFile = entry.getKey();
            LinkedHashMap<String, String> columnsMap = entry.getValue();

            String valueToAppend = newValues.getOrDefault(uniqueRowIdFromInputFile, "[empty]");

            if (columnsMap.containsKey(columnName)) {
                String currentValue = columnsMap.get(columnName);
                columnsMap.put(columnName, currentValue + separatorString + valueToAppend);
            } else {
                columnsMap.put(columnName, valueToAppend);
            }
        }
        return mappedInputTxt;
    }


    public LinkedHashMap<String, LinkedHashMap<String, String>> mergeExpectedResultsAndAlertDataFromDbToAnalyze(
            LinkedHashMap<String, LinkedHashMap<String, String>> mappedExpectedResultTxt) {
        Map<String, String> alertCheckEntriesCompressedToJson =
                compressAlertCheckEntriesWithSameSubjectIdIntoOneJsonEntry(
                        scenarioDataContainer.getAlertCheckEntries());
        LinkedHashMap<String, LinkedHashMap<String, String>> updatedMap
                = appendValuesFromListToCsvColumnByUniqueId(
                mappedExpectedResultTxt,
                alertCheckEntriesCompressedToJson,
                "expectedResult",
                " >>> FOUND_ALERT_CHECK_ENTRIES: ");
        return updatedMap;
    }



    public String[] getLineAndRemoveItFromString(String input, int lineNumber) {
        List<String> lines = new ArrayList<>(Arrays.asList(input.split("\n")));
        String removedLine = lines.remove(lineNumber);
        String updatedString = String.join("\n", lines);
        return new String[]{removedLine, updatedString};
    }

    public NodeList readEntityTypeSpecFile(EntityType entityType) {
        try {
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document document = builder.parse(new File(entityType.getSpecFilePath()));
            Element rootElement = document.getDocumentElement();
            return getXmlNodesListByTagName("rfrecordspec", rootElement);
        } catch (ParserConfigurationException | IOException | SAXException e) {
            throw new RuntimeException(e);
        }
    }

    public void renameAllFilesInDirectoryByAddingEnvelopEndOfDayPlusOne(String directoryName) {
        String path = Config.getBatchTestFilesPath() + File.separator + directoryName;
        File directory = new File(path);
        File[] files = directory.listFiles();
        if (files != null) {
            for (File file : files) {
                if (file.isFile()) {
                    String fileName = file.getName();
                    int dotIndex = fileName.lastIndexOf('.');

                    if (dotIndex != -1) {
                        // Extract the base name and extension
                        String baseName = fileName.substring(0, dotIndex);
                        String extension = fileName.substring(dotIndex);

                        // Construct the new file name
                        String newFileName = baseName + scenarioDataContainer.getValue("envelopEndofdayPlusOne")
                                + extension;

                        Path source = file.toPath();
                        Path destination = new File(directory, newFileName).toPath();

                        try {
                            // Rename the file
                            Files.move(source, destination, StandardCopyOption.REPLACE_EXISTING);
                        } catch (IOException e) {
                            e.printStackTrace();
                        }
                    }
                }
            }
        }
    }

    public boolean fileWithNameExistsInDownloadsDirectory(String fileName) {
        String path = Config.getDownloadDirectory() + File.separator + fileName;
        File file = new File(path);
        return file.exists();
    }

    public void renameFileInDownloadsDirectory(String newFileName) {
        String oldFilePath = Config.getDownloadDirectory() + File.separator + "- Detailed View.csv";
        String newFilePath = Config.getDownloadDirectory() + File.separator + newFileName;
        File file = new File(oldFilePath);
        file.renameTo(new File(newFilePath));
    }

    public boolean columnExistsInDownloadedCsvFile(String fileName, String desiredColumn) {
        String path = Config.getDownloadDirectory() + File.separator + fileName;
        try {
            String headerLine = Files.readAllLines(Paths.get(path)).get(0);
            String[] columns = headerLine.split(",");
            return Arrays.asList(columns).contains(desiredColumn);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public void renameAllFilesInDirectoryByRemovingEnvelopEndOfDayPlusOne(String directoryName) {
        String path = Config.getBatchTestFilesPath() + File.separator + directoryName;
        File directory = new File(path);
        File[] files = directory.listFiles();
        if (files != null) {
            for (File file : files) {
                if (file.isFile()) {
                    String fileName = file.getName();
                    String newFileName = fileName.replaceAll("_\\d{8}", "_");
                    if (!fileName.equals(newFileName)) {
                        File newFile = new File(path, newFileName);
                        if (file.renameTo(newFile)) {
                            Log.info("Renamed: " + fileName + " to " + newFileName);
                        } else {
                            Log.info("Failed to rename: " + fileName);
                        }
                    }
                }
            }
        }
    }

    public boolean deleteEnvelopeFileFromLocalBatchDirectory(String directoryName) {
        Path filePath = Paths.get(Config.getBatchTestFilesPath() + File.separator + directoryName,
                "envelope_.zip");
        try {
            return Files.deleteIfExists(filePath);
        } catch (IOException e) {
            System.err.println("An error occurred while trying to delete the file: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteFileFromDownloadDirectory(String fileName) {
        Path filePath = Paths.get(Config.getDownloadDirectory() + File.separator + fileName);
        try {
            return Files.deleteIfExists(filePath);
        } catch (IOException e) {
            System.err.println("An error occurred while trying to delete the file: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteEnvelopeFlagFileFromLocalBatchDirectory(String directoryName) {
        Path filePath = Paths.get(Config.getBatchTestFilesPath() + File.separator + directoryName,
                "envelope_.zip.flag");
        try {
            return Files.deleteIfExists(filePath);
        } catch (IOException e) {
            System.err.println("An error occurred while trying to delete the file: " + e.getMessage());
            return false;
        }
    }

    public void changeTimestampInTransactionsFile(String fileName, String directoryName) {
        String filePath = Config.getBatchTestFilesPath() + File.separator + directoryName + File.separator
                + fileName + "_.txt";
        String newTimestamp = scenarioDataContainer.getValue("envelopEndofdayPlusOne") + "000000";
        try {
            List<String> lines = Files.readAllLines(Paths.get(filePath), StandardCharsets.UTF_8);
            for (int i = 0; i < lines.size(); i++) {
                String line = lines.get(i);
                if (line.length() > 14) {
                    String oldTimestamp = line.substring(0, 14);
                    line = line.replaceFirst(oldTimestamp, newTimestamp);
                    lines.set(i, line);
                }
            }
            Files.write(Paths.get(filePath), lines, StandardCharsets.UTF_8);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void packAllFilesInTheDirectory(String directoryName) throws IOException {
        String zipFileName = "envelope_" + scenarioDataContainer.getValue("envelopEndofdayPlusOne") + ".zip";
        String path = Config.getBatchTestFilesPath() + File.separator + directoryName;
        File directory = new File(path);
        File zipFile = new File(path, zipFileName);
        FileOutputStream fos = new FileOutputStream(zipFile);
        ZipOutputStream zos = new ZipOutputStream(fos);
        File[] files = directory.listFiles();
        if (files != null) {
            for (File file : files) {
                if (file.isFile() && !file.getName().equals(zipFileName)) {
                    FileInputStream fis = new FileInputStream(file);
                    ZipEntry zipEntry = new ZipEntry(file.getName());
                    zos.putNextEntry(zipEntry);

                    byte[] bytes = new byte[1024];
                    int length;
                    while ((length = fis.read(bytes)) >= 0) {
                        zos.write(bytes, 0, length);
                    }
                    fis.close();
                }
            }
            zos.finish();
            zos.closeEntry();
            zos.close();
        }
    }

    public LinkedHashMap<String, String[]> readEntityTypeTestFile(EntityType entityType, String fileName) {
        File file = getEntityTypeTestFile(entityType, fileName);
        LinkedHashMap<String, String[]> resultMap = new LinkedHashMap<>();
        Scanner myReader = null;
        try {
            myReader = new Scanner(file, StandardCharsets.UTF_8);
            int i = 0;
            while (myReader.hasNext()) {
                String[] rowData = myReader.nextLine().split("\\|", -1);
                resultMap.put(String.valueOf(i++), rowData);
            }
            return resultMap;
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public LinkedHashMap<String, LinkedHashMap<String, String>> mapSpecFileColumnNamesWithTestFileData(
            EntityType entityType,
            String fileName) {
        LinkedHashMap<String, LinkedHashMap<String, String>> mappedData = new LinkedHashMap<>();
        NodeList specFileNodeList;
        specFileNodeList = readEntityTypeSpecFile(entityType);
        LinkedHashMap<String, String[]> dataReadFromFile = readEntityTypeTestFile(entityType, fileName);

        for (Map.Entry<String, String[]> singleRowData : dataReadFromFile.entrySet()) {
            String[] rowData = singleRowData.getValue();
            LinkedHashMap<String, String> singleRowMappedData = new LinkedHashMap<>();

            for (int i = 0; i < specFileNodeList.getLength(); i++) {
                singleRowMappedData.put(specFileNodeList.item(i).getAttributes().getNamedItem("fieldname")
                                .getNodeValue(),
                        rowData[i]);
            }
            String entityTypeIdName = entityType.getDefaultTestFileIdName();
            if (entityTypeIdName != null) {
                mappedData.put(singleRowMappedData.get(entityType.getDefaultTestFileIdName()), singleRowMappedData);
            } else {
                logger.error("EntityType Id Name CANNOT be null");
            }
        }
        return mappedData;
    }

    public String getColumnValueFromRowOfTestFile(EntityType entityType, String fileName, String columnName,
                                                  String testFileIdForThisEntityType) {
        return this.mapSpecFileColumnNamesWithTestFileData(entityType, fileName).get(testFileIdForThisEntityType)
                .get(columnName);
    }

    public String buildTestFileRowFromMappedData(LinkedHashMap<String, String> mappedData) {
        try {
            Iterator<Map.Entry<String, String>> iterator = mappedData.entrySet().iterator();
            StringBuilder buildRow = new StringBuilder();
            while (iterator.hasNext()) {
                String value = iterator.next().getValue();
                if (iterator.hasNext()) {
                    buildRow.append(value).append("|");
                } else {
                    buildRow.append(value);
                }
            }
            return buildRow.toString();
        } catch (Exception e) {
            logger.error("An error occurred while building single Test File row.");
            e.printStackTrace();
        }
        return null;
    }

    public void copyTestFileChangingColumnValueInSpecifiedRow(EntityType entityType, String sourceFileName,
                                                              String outputFileName, String columnName,
                                                              String newValue, String testFileIdForThisEntityType) {
        LinkedHashMap<String, LinkedHashMap<String, String>> mappedData
                = this.mapSpecFileColumnNamesWithTestFileData(entityType,
                sourceFileName);
        mappedData.get(testFileIdForThisEntityType).replace(columnName, newValue);

        String content = buildTestFileRowFromMappedData(mappedData.get(testFileIdForThisEntityType));
        createNewTextFile(entityType.getDefaultTestFilesPath(), outputFileName, content);
    }

    public LinkedHashMap<String, String> getRowFromTestFile(int rowNo, EntityType entityType, String sourceFileName) {
        LinkedHashMap<String, String> rowToReturn = null;
        LinkedHashMap<String, LinkedHashMap<String, String>> mappedData
                = this.mapSpecFileColumnNamesWithTestFileData(entityType,
                sourceFileName);
        Iterator<Map.Entry<String, LinkedHashMap<String, String>>> iterator = mappedData.entrySet().iterator();
        int counter = 0;
        while (counter <= rowNo) {
            if (!iterator.hasNext()) {
                logger.info("There is no more rows in the file: '" + sourceFileName + "'");
                return null;
            }
            Map.Entry<String, LinkedHashMap<String, String>> mappedDataEntry = iterator.next();
            rowToReturn = mappedDataEntry.getValue();
            counter++;
        }
        return rowToReturn;
    }

    public String getSingleRowFromTestFileWithChangedColumnValue(LinkedHashMap<String, String> singleRowToChange,
                                                                 String columnName, String newValue) {
        return buildTestFileRowFromMappedData(changeColumnValueInRowAndGetUpdatedOne(singleRowToChange, columnName,
                newValue));
    }

    public LinkedHashMap<String, String> changeColumnValueInRowAndGetUpdatedOne(
            LinkedHashMap<String, String> singleRowToChange, String columnName, String newValue) {
        singleRowToChange.replace(columnName, newValue);
        return singleRowToChange;
    }

    public void copyTestFileChangingAllValuesInSpecifiedColumn(EntityType entityType, String sourceFileName,
                                                               String outputFileName, String columnName,
                                                               String newValue) {
        StringBuilder newFileContent = new StringBuilder();
        int rowNo = 0;
        LinkedHashMap<String, String> currentRowMap = getRowFromTestFile(rowNo, entityType, sourceFileName);
        while (currentRowMap != null) {
            newFileContent.append(getSingleRowFromTestFileWithChangedColumnValue(currentRowMap, columnName, newValue));
            rowNo++;
            currentRowMap = getRowFromTestFile(rowNo, entityType, sourceFileName);
            if (currentRowMap != null) {
                newFileContent.append("\n");
            }
        }
        createNewTextFile(entityType.getDefaultTestFilesPath(), outputFileName, newFileContent.toString());
    }

    public void copyTestFileChangingColumnValuesToThoseInList(EntityType entityType, String sourceFileName,
                                                              String outputFileName, String columnName,
                                                              List<String> newValuesList) {
        StringBuilder newFileContent = new StringBuilder();
        int rowNo = 0;
        LinkedHashMap<String, String> currentRowMap = getRowFromTestFile(rowNo, entityType, sourceFileName);
        while (currentRowMap != null) {
            newFileContent.append(getSingleRowFromTestFileWithChangedColumnValue(currentRowMap, columnName,
                    newValuesList.get(rowNo)));
            rowNo++;
            currentRowMap = getRowFromTestFile(rowNo, entityType, sourceFileName);
            if (currentRowMap != null) {
                newFileContent.append("\n");
            }
        }
        createNewTextFile(entityType.getDefaultTestFilesPath(), outputFileName, newFileContent.toString());
    }

    public List<String> createAndStoreRandomIdsLists(int numberOfIds, EntityType entityType) {
        List<String> randomIdsList = new ArrayList<>();

        while (numberOfIds > 0) {
            randomIdsList.add(entityType.getRandomEntityTypeId());
            numberOfIds--;
        }
        return randomIdsList;
    }

    public boolean doFilesHaveTheSameAmountOfNotEmptyRows(String file1LocalPath, String file2LocalPath) {
        List<String> file1RowList = readLocalFileAndGetNotEmptyRows(file1LocalPath);
        List<String> file2RowList = readLocalFileAndGetNotEmptyRows(file2LocalPath);

        return file1RowList.size() == file2RowList.size();
    }

    public void copyTestFileReplacingCharsetInValueOfSpecifiedColumn(EntityType entityType, String sourceFileName,
                                                                     String outputFileName, String columnName,
                                                                     String valueToBeReplaced, String newValue) {
        StringBuilder newFileContent = new StringBuilder();
        int rowNo = 0;
        LinkedHashMap<String, String> currentRowMap = getRowFromTestFile(rowNo, entityType, sourceFileName);
        while (currentRowMap != null) {
            currentRowMap.replace(columnName, valueToBeReplaced, newValue);
            String singleRow = buildTestFileRowFromMappedData(currentRowMap);
            newFileContent.append(singleRow);
            rowNo++;
            currentRowMap = getRowFromTestFile(rowNo, entityType, sourceFileName);
            if (currentRowMap != null) {
                newFileContent.append("\n");
            }
        }
        createNewTextFile(entityType.getDefaultTestFilesPath(), outputFileName, newFileContent.toString());
    }

    public void copyTestFileReplacingSubstringInValueOfSpecifiedColumn(EntityType entityType, String sourceFileName,
                                                                       String outputFileName, String columnName,
                                                                       int beginIdx, int endIdx, String newValue) {
        StringBuilder newFileContent = new StringBuilder();
        int rowNo = 0;
        LinkedHashMap<String, String> currentRowMap = getRowFromTestFile(rowNo, entityType, sourceFileName);
        while (currentRowMap != null) {
            String currentColumnValue = currentRowMap.get(columnName);
            String newColumnValue = replaceSubstringOfValue(currentColumnValue, beginIdx, endIdx, newValue);
            currentRowMap.replace(columnName, newColumnValue);
            String singleRow = buildTestFileRowFromMappedData(currentRowMap);
            newFileContent.append(singleRow);
            rowNo++;
            currentRowMap = getRowFromTestFile(rowNo, entityType, sourceFileName);
            if (currentRowMap != null) {
                newFileContent.append("\n");
            }
        }
        createNewTextFile(entityType.getDefaultTestFilesPath(), outputFileName, newFileContent.toString());
    }

    public String replaceSubstringOfValue(String value, int beginIndex, int endIndex, String newValue) {
        StringBuilder beginValue = new StringBuilder(value.substring(0, beginIndex));
        StringBuilder endValue = new StringBuilder(value.substring(endIndex, value.length()));
        return beginValue.append(newValue).append(endValue).toString();
    }

    public File getEntityTypeTestFile(EntityType entityType, String fileName) {
        return new File(entityType.getDefaultTestFilesPath() + "/" + fileName);
    }

    public File getBatchTestFile(String directoryName) {
        logger.info("File name: " + "envelope_" + scenarioDataContainer.getValue("envelopEndofdayPlusOne")
                + ".zip");
        return new File(Config.getBatchTestFilesPath() + File.separator + directoryName + File.separator
                + "envelope_" + scenarioDataContainer.getValue("envelopEndofdayPlusOne") + ".zip");
    }

    public File getBatchFlagTestFile(String directoryName) {
        logger.info("File name: " + "envelope_" + scenarioDataContainer.getValue("envelopEndofdayPlusOne")
                + ".zip.flag");
        return new File(Config.getBatchTestFilesPath() + File.separator + directoryName + File.separator
                + "envelope_" + scenarioDataContainer.getValue("envelopEndofdayPlusOne") + ".zip.flag");
    }

    public void replaceSequenceInLocalFile(String localFilePath, String localFileName, String oldSequence,
                                           String newSequence) {
        String localTestFilePath = localFilePath + File.separator + localFileName;
        String fileContent = readLocalFile(localTestFilePath);
        if (fileContent.contains(oldSequence)) {
            fileContent = fileContent.replace(oldSequence, newSequence);
            createNewTextFile(localFilePath, localFileName, fileContent);
        } else {
            logger.warn("replaceSequenceInLocalFile() -> The sequence to be replaced '"
                    + oldSequence + "' was not found in the file. " + "Nothing was replaced.");
        }
    }


    public void renameTestFile(EntityType entityType, String sourceFileName, String newFileName) {
        String fullInputPath = entityType.getDefaultTestFilesPath() + "/" + sourceFileName + ".txt";
        String fullOutputPath = entityType.getDefaultTestFilesPath() + "/" + newFileName + ".txt";
        File file = new File(fullInputPath);
        if (file.renameTo(new File(fullOutputPath))) {
            System.out.println(fullInputPath + " RENAMED TO: " + fullOutputPath);
        }
    }

    public void renameLocalFile(String sourceFilePath, String oldFileName, String newFileName) {
        String fullInputPath = sourceFilePath + "/" + oldFileName;
        String fullOutputPath = sourceFilePath + "/" + newFileName;
        File file = new File(fullInputPath);
        if (file.renameTo(new File(fullOutputPath))) {
            logger.info(fullInputPath + " RENAMED TO: " + fullOutputPath);
        } else {
            logger.error(" <<< File \"" + oldFileName + "\" was NOT renamed >>> ");
            throw new RuntimeException();
        }
    }

    public void copyFile(EntityType entityType, String sourceFileName, String newFileName) {
        String fullInputPath = entityType.getDefaultTestFilesPath() + "/" + sourceFileName;
        String fullOutputPath = entityType.getDefaultTestFilesPath() + "/" + newFileName;
        try {
            Files.copy(new File(fullInputPath).toPath(), new File(fullOutputPath).toPath(),
                    StandardCopyOption.REPLACE_EXISTING);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public void createNewTextFile(String outputFilePath, String outputFileName, String content) {
        String fullPath = outputFilePath + "/" + outputFileName;
        try {
            FileWriter myWriter = new FileWriter(fullPath);
            myWriter.write(content);
            myWriter.close();
        } catch (IOException ex) {
            throw new RuntimeException(ex.getMessage());
        }
    }

    public void createEmptyFlagFile(String directoryName) {
        String fileName = "envelope_" + scenarioDataContainer.getValue("envelopEndofdayPlusOne") + ".zip.flag";
        String directoryPath = Config.getBatchTestFilesPath() + File.separator + directoryName;
        File file = new File(directoryPath, fileName);

        try {
            if (file.createNewFile()) {
                logger.info("File created: " + fileName);
            } else {
                logger.info("File already exists: " + fileName);
            }
        } catch (IOException e) {
            System.err.println("An error occurred while creating the file.");
            e.printStackTrace();
        }
    }

    public void incrementCustomerIdInMessageFile(String fileName) throws IOException {
        String filePath = Config.getRealTimeMessagesFolderPath() + File.separator + fileName;
        incrementData(Paths.get(filePath));
    }

    public void incrementCustomerIdCddDetectionFile(String inputType) throws IOException {
        String fileName;
        switch (inputType.toLowerCase()) {
            case "batch":
                fileName = "CddDetection_batch.csv";
                break;
            case "realtime":
                fileName = "CddDetection_realtime.csv";
                break;
            default:
                throw new IllegalArgumentException("Invalid input type. Please use 'batch' or 'realtime'");
        }
        String filePath = Config.getDetectionTestFilesPath() + File.separator + fileName;
        incrementData(Paths.get(filePath));
    }

    public void incrementIdsInBatchFiles(String directoryName) throws IOException {
        String filePath = Config.getBatchTestFilesPath() + File.separator + directoryName;
        DirectoryStream<Path> directoryStream = Files.newDirectoryStream(Paths.get(filePath));
        for (Path path : directoryStream) {
            if (Files.isRegularFile(path)) {
                incrementData(path);
            }
        }
    }

    public void incrementData(Path path) throws IOException {
        List<String> lines = Files.readAllLines(path);
        List<String> updatedLines = new ArrayList<>();
        Pattern pattern = Pattern.compile("(TA_(.*?)-\\d+)");

        for (String line : lines) {
            Matcher matcher = pattern.matcher(line);
            StringBuffer updatedLine = new StringBuffer();
            while (matcher.find()) {
                String matchedString = matcher.group(1);
                Pattern numberPattern = Pattern.compile("-(\\d+)");
                Matcher numberMatcher = numberPattern.matcher(matchedString);
                if (numberMatcher.find()) {
                    // Get the current number and increment it
                    int number = Integer.parseInt(numberMatcher.group(1));
                    int newNumber = number + 1;

                    // Construct the new string
                    String newString = matchedString.replaceAll("-(\\d+)", "-" + newNumber);

                    // Stricts, because maximum customerId and accountId is 32 and transaction is 40 characters
                    if ((newString.length() > 31 && !(newString.contains("TXN"))) || (newString.length() > 39
                            && newString.contains("TXN"))) {
                        newNumber = 0;
                        newString = matchedString.replaceAll("-(\\d+)", "-" + newNumber);
                        logger.info("Due to exceeding of 32 characters for customer id or account id or 40 characters "
                                + "for transaction id, incremented number has been reseted to 0. "
                                + "Please clean database");
                    }
                    matcher.appendReplacement(updatedLine, newString);
                }
            }
            matcher.appendTail(updatedLine);
            // Add the updated line to the list
            updatedLines.add(updatedLine.toString());
        }
        // Write the updated lines to a new file (or overwrite the existing one)
        Files.write(path, updatedLines);
        logger.info("File " + path.getFileName() + " updated successfully.");
    }

    public String getCustomerIdFromMessageData(String fileName) throws IOException {
        String filePath = Config.getRealTimeMessagesFolderPath() + File.separator + fileName;
        String fileContent = new String(Files.readAllBytes(Paths.get(filePath)));
        Pattern pattern = Pattern.compile("(TA_(.*?)-\\d+)");
        Matcher matcher = pattern.matcher(fileContent);
        if (matcher.find()) {
            return matcher.group(1);
        } else {
            return null;
        }
    }

    public String getIterationNumberFromCustomerIdFromBatchFile(String customerId) {
        int idx = customerId.lastIndexOf('-');
        if (idx != -1 && idx + 1 < customerId.length()) {
            return customerId.substring(idx + 1);
        }
        return null;
    }

    public List<String> getCustomerIdFromBatchFileInRow(String directoryName) throws IOException {
        String directoryPath = Config.getBatchTestFilesPath() + File.separator + directoryName;
        String filePrefix = "CUSTOMERS_";

        // Get the directory file object
        File directory = new File(directoryPath);

        // List all files in the directory
        File[] files = directory.listFiles((dir, name) -> name.startsWith(filePrefix));

        if (files != null && files.length > 0) {
            // Assuming you want the first file that matches the criteria
            File targetFile = files[0];
            String fileContent = new String(Files.readAllBytes(Paths.get(directoryPath + File.separator
                    + targetFile.getName())));
            Pattern pattern = Pattern.compile("(TA_(.*?)-\\d+)");
            Matcher matcher = pattern.matcher(fileContent);
            List<String> customerIdsFromBatchFile = new ArrayList<>();
            while (matcher.find()) {
                customerIdsFromBatchFile.add(matcher.group());
            }
            Set<String> set = new LinkedHashSet<>(customerIdsFromBatchFile);
            List<String> customerIdsFromBatchFileWithoutDuplicates = new ArrayList<>(set);
            return customerIdsFromBatchFileWithoutDuplicates;
        }
        return null;
    }

    public void createNewLocalDirectory(String localPath, String directoryName) {
        File folder = new File(localPath + File.separator + directoryName);
        if (!folder.mkdir()) {
            throw new RuntimeException("Directory '" + folder.getPath() + "' have not been created");
        }
    }

    public String generateRandomCustomerId() {
        int random = (int) (Math.random() * 1000000 + 1);
        return "CUSTEST-" + random;
    }

    public String getNewTestFileName(EntityType entityType, String newDate) {
        return entityType.getDefaultTestFileName().substring(0, entityType.getDefaultTestFileName()
                .indexOf("_") + 1) + newDate + ".txt";
    }

    public void removeEntityTypeFileFromLocalDirectory(EntityType entityType, String fileName) {
        String fullPath = entityType.getDefaultTestFilesPath() + "/" + fileName;
        File fileToRemove = new File(fullPath);
        if (fileToRemove.delete()) {
            System.out.println(fileToRemove.getName() + " - SUCCESSFULLY DELETED");
        } else {
            System.out.println("Failed to delete the file.");
        }
    }

    public void removeFileFromLocalDirectory(String localPath, String fileName) {
        String fullPath = localPath + "/" + fileName;
        File fileToRemove = new File(fullPath);
        if (fileToRemove.delete()) {
            System.out.println(fileToRemove.getName() + " - SUCCESSFULLY DELETED");
        } else {
            System.out.println("Failed to delete the file.");
        }
    }

    public String getElementTextFromXmlByXpath(String xmlData, String xpath) {
        try {
            // Remove BOM to ensure consistency
            xmlData = xmlData.replaceAll("ï»¿", "");

            DocumentBuilderFactory factory =
                    DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            ByteArrayInputStream input = new ByteArrayInputStream(
                    xmlData.getBytes(StandardCharsets.UTF_8));
            Document doc = builder.parse(input);
            XPath xPath = XPathFactory.newInstance().newXPath();
            return (String) xPath.compile(xpath).evaluate(doc, XPathConstants.STRING);

        } catch (ParserConfigurationException | IOException | SAXException | XPathExpressionException e) {
            e.printStackTrace();
        }
        return null;
    }

    public String getCronTriggerSchedule(String cronScheduleConfigFilePath) {
        String xmlContent = readLocalFile(cronScheduleConfigFilePath);
        String expression = getElementTextFromXmlByXpath(xmlContent, "//trigger//parameter[@name='expression']");
        return expression.substring("{expression:-".length(), expression.length() - 1);
    }

    public String getCronTriggerExpressionThatStartsInMinutes(int minutes) {
        String currentDbTime = getDatabaseDataHandler().getAndStoreCurrentTimeFromDb();
        String timeThatWillBeInMinutes = utils.getStringDateChanged(currentDbTime, "yyyy-MM-dd HH:mm",
                "minute", minutes);
        scenarioDataContainer.putValue("newCronDatetime", timeThatWillBeInMinutes);
        String newMinute = utils.getDateFormatted(timeThatWillBeInMinutes, "yyyy-MM-dd HH:mm", "mm");
        String newHour = utils.getDateFormatted(timeThatWillBeInMinutes, "yyyy-MM-dd HH:mm", "HH");
        newMinute = newMinute.startsWith("0") ? newMinute.substring(1) : newMinute;
        newHour = newHour.startsWith("0") ? newHour.substring(1) : newHour;
        String cronExpressionToReturn = "0 " + newMinute + " " + newHour + " * * ? *";
        logger.info("   >>> I set CRON schedule to: '" + cronExpressionToReturn + "' <<<");
        return cronExpressionToReturn;
    }

    public LinkedHashMap<String, LinkedHashMap<String, String>> getAndStoreBatchwatchFileData(String fileName) {
        String fileLocalPath = getSpecifiedTestFilesLocalPath("Batchwatch CUSTOMERS");
        LinkedHashMap<String, LinkedHashMap<String, String>> fileDataMap
                = parseFileWithHeadersToMap(fileLocalPath, fileName, ",", "subject_id");
        scenarioDataContainer.putMapOfMaps("batchwatchFileData", fileDataMap);
        return fileDataMap;
    }

    public LinkedHashMap<String, LinkedHashMap<String, String>> getAndStoreRtMessagesDataFromFile(String fileName) {
        LinkedHashMap<String, LinkedHashMap<String, String>> resultMap = new LinkedHashMap<>();
        try {
            List<String> allLines = Files.readAllLines(Paths.get(Config.getRealTimeMessagesFolderPath()
                    + File.separator + fileName));

            for (String xmlLine : allLines) {
                if (xmlLine != null && !xmlLine.equals("")) {
                    LinkedHashMap<String, String> selectedData = new LinkedHashMap<>();
                    selectedData.put("delta_record_flag",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//delta_record_flag"));
                    selectedData.put("subject_type",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_type"));
                    selectedData.put("organization",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//organization"));
                    selectedData.put("subject_pep_screen",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_pep_screen"));
                    selectedData.put("subject_sanc_screen",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_sanc_screen"));
                    selectedData.put("subject_advm_screen",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_advm_screen"));
                    selectedData.put("subject_id",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_id"));
                    selectedData.put("subject_name",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_name"));
                    selectedData.put("subject_dob",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_dob"));
                    selectedData.put("subject_nationality",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_nationality"));
                    selectedData.put("subject_country_of_origin",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_country_of_origin"));
                    selectedData.put("subject_country_of_residence",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_country_of_residence"));
                    selectedData.put("subject_tax_number",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_tax_number"));
                    selectedData.put("subject_policy_role_type",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_policy_role_type"));
                    selectedData.put("expected_response",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//expected_response"));
                    selectedData.put("subject_national_id",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_national_id"));
                    selectedData.put("subject_passport_id",
                            getElementTextFromXmlByXpath(
                                    getElementTextFromXmlByXpath(
                                            xmlLine, "//Message//Data"), "//txn//subject_passport_id"));

                    resultMap.put(
                            getElementTextFromXmlByXpath(xmlLine, "//Message/Id"), selectedData);
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        scenarioDataContainer.putMapOfMaps("rtMessagesDataFromFile", resultMap);
        return resultMap;
    }

    public boolean isApiResponseOfProcessedRtMessagesAsExpected(
            LinkedHashMap<String, LinkedHashMap<String, String>> expectedResult,
            LinkedHashMap<String, LinkedHashMap<String, String>> realResult) {
        boolean finalResult = true;
        String message = "";
        StringBuilder finalMessage = new StringBuilder();
        for (Map.Entry<String, LinkedHashMap<String, String>> entryOfExpectedResult : expectedResult.entrySet()) {
            String currentKey = entryOfExpectedResult.getKey();
            String expectedValue = entryOfExpectedResult.getValue().get("expected_response");
            String receivedValueForCurrentKey = realResult.get(currentKey).get("hitOrNot");
            if (!expectedValue.equals(receivedValueForCurrentKey)) {
                finalResult = false;
                message = "Response from REST API is not as expected for RT messageId: " + currentKey
                        + " | >>>> expected: \""
                        + expectedValue + "\" BUT is \"" + receivedValueForCurrentKey + "\" <<<<";
            } else {
                finalResult = true;
                message = "Response from REST API is as expected for RT messageId: " + currentKey
                        + " >>>> \"" + receivedValueForCurrentKey + "\" <<<<"
                        + " | the NEXT STEP is to verify the alert data in DB.";
            }
            logInfoAndBuildFinalMessage(new StringBuilder(message), null, finalMessage);
        }
        scenarioDataContainer.appendToTestFinalMessage(finalMessage);
        return finalResult;
    }

    public void getAndStoreListOfAtTransactionGroupIdsFromResponseInfo() {
        List<String> atTransactionGroupIdList = new ArrayList<>();
        for (Map.Entry<String, LinkedHashMap<String, String>> responseInfoEntry
                : scenarioDataContainer.getMapOfMaps("responseInfo").entrySet()) {
            atTransactionGroupIdList.add(responseInfoEntry.getValue().get("atTransactionGroupId"));
        }
        scenarioDataContainer.putList("atTransactionGroupIdList", atTransactionGroupIdList);
    }

    public void getAndStoreListOfHitOrNoHitFromResponseInfo() {
        List<String> hitOrNotList = new ArrayList<>();
        List<String> codeList = new ArrayList<>();
        for (Map.Entry<String, LinkedHashMap<String, String>> responseInfoEntry
                : scenarioDataContainer.getMapOfMaps("responseInfo").entrySet()) {
            hitOrNotList.add(responseInfoEntry.getValue().get("hitOrNot"));
            codeList.add(responseInfoEntry.getValue().get("code"));
        }
        scenarioDataContainer.putList("hitOrNotList", hitOrNotList);
        scenarioDataContainer.putList("code", codeList);
    }

    public boolean areGeneratedAlertsFromRtMessagesSavedInDbAsExpected() throws Exception {
        List<AlertCheckEntry> generatedAlertsDataFromDb = scenarioDataContainer.getAlertCheckEntries();
        Map<String, LinkedHashMap<String, String>> expectedDataFromXmlRtMessage = scenarioDataContainer
                .getMapOfMaps("rtMessagesDataFromFile");
        boolean result = true;
        if (generatedAlertsDataFromDb.size() == expectedDataFromXmlRtMessage.size()) {
            for (AlertCheckEntry alertCheckEntry : generatedAlertsDataFromDb) {
                String currentSubjectId = alertCheckEntry.getSubjectId();

                String sourceXmlSubjectName = expectedDataFromXmlRtMessage.get(currentSubjectId)
                        .get("subject_name");
                String dbSubjectName = alertCheckEntry.getSubjectName();
                String sourceXmlSubjectTaxNumber = expectedDataFromXmlRtMessage.get(currentSubjectId)
                        .get("subject_tax_number");
                String dbAllMatchData = alertCheckEntry.getAllMatchData();
                String sourceXmlDeltaRecordFlag = expectedDataFromXmlRtMessage.get(currentSubjectId)
                        .get("delta_record_flag");
                String dbCheckName = alertCheckEntry.getCheckName();

                result = sourceXmlSubjectName.equals(dbSubjectName) && result;
                result = dbAllMatchData.contains(sourceXmlSubjectTaxNumber) && result;
                result = ((sourceXmlDeltaRecordFlag.equalsIgnoreCase("Y")
                        && dbCheckName.toLowerCase().contains("delta"))
                        || (sourceXmlDeltaRecordFlag.equalsIgnoreCase("N")
                        && !dbCheckName.toLowerCase().contains("delta"))) && result;
            }
        } else {
            logger.error("List of alerts from DB has different size than amount of RT messages in XML file");
            throw new Exception("List of alerts from DB has different size than amount of RT messages in XML file");
        }
        return result;
    }

    public List<String> getListOfCustomersIdsFromCustomersFile(String customerFileName) {
        LinkedHashMap<String, LinkedHashMap<String, String>> customersFileData
                = mapSpecFileColumnNamesWithTestFileData(EntityType.CUSTOMER,
                customerFileName);
        List<String> subjectIdList = new ArrayList<>();
        for (Map.Entry<String, LinkedHashMap<String, String>> row : customersFileData.entrySet()) {
            subjectIdList.add(row.getValue().get(EntityType.CUSTOMER.getDefaultTestFileIdName()));
        }
        return subjectIdList;
    }

    public List<String> getListOfCustomersIdsFromStoredBatchwatchCustomersFile() {
        List<String> subjectIdList = new ArrayList<>();
        LinkedHashMap<String, LinkedHashMap<String, String>> batchwatchCustomersFileData
                = scenarioDataContainer.getMapOfMaps("batchwatchFileData");
        for (Map.Entry<String, LinkedHashMap<String, String>> row : batchwatchCustomersFileData.entrySet()) {
            subjectIdList.add(row.getValue().get("subject_id"));
        }
        return subjectIdList;
    }

    public List<String> getListOfCustomersIdsFromCustomerFile(String customerFileName) {
        LinkedHashMap<String, LinkedHashMap<String, String>> customersFileData
                = mapSpecFileColumnNamesWithTestFileData(EntityType.CUSTOMER,
                customerFileName);
        List<String> subjectIdList = new ArrayList<>();
        for (Map.Entry<String, LinkedHashMap<String, String>> row : customersFileData.entrySet()) {
            subjectIdList.add(row.getValue().get(EntityType.CUSTOMER.getDefaultTestFileIdName()));
        }
        return subjectIdList;
    }

    public List<String> getListOfCustomersIdsFromRtMessagesXmlFile(String rtMessagesFileName) {
        LinkedHashMap<String, LinkedHashMap<String, String>> rtMessagesMap
                = getAndStoreRtMessagesDataFromFile(rtMessagesFileName);
        List<String> customersIdsList = new ArrayList<>();
        for (Map.Entry<String, LinkedHashMap<String, String>> rtMessageEntry : rtMessagesMap.entrySet()) {
            customersIdsList.add(rtMessageEntry.getValue().get("subject_id"));
        }
        return customersIdsList;
    }

    public List<String> getListOfCustomersIdsFromRtMessagesXmlFile(
            LinkedHashMap<String, LinkedHashMap<String, String>> rtMessagesMap) {
        List<String> customersIdsList = new ArrayList<>();
        for (Map.Entry<String, LinkedHashMap<String, String>> rtMessageEntry : rtMessagesMap.entrySet()) {
            customersIdsList.add(rtMessageEntry.getValue().get("subject_id"));
        }
        return customersIdsList;
    }

    public boolean areGeneratedAlertsInBatchProcessSavedInDbAsExpected(String customerFileName, String s) {
        LinkedHashMap<String, LinkedHashMap<String, String>> sourceXmlCustomersFileData
                = mapSpecFileColumnNamesWithTestFileData(EntityType.CUSTOMER,
                customerFileName);
        List<AlertCheckEntry> generatedAlertsDataFromDb = scenarioDataContainer.getAlertCheckEntries();

        boolean result = true;
        if (generatedAlertsDataFromDb.size() == sourceXmlCustomersFileData.size()) {
            for (AlertCheckEntry alertCheckEntry : generatedAlertsDataFromDb) {
                String currentSubjectId = alertCheckEntry.getSubjectId();

                String sourceXmlSubjectName = sourceXmlCustomersFileData.get(currentSubjectId)
                        .get("CustomerName");
                String dbSubjectName = alertCheckEntry.getSubjectName();
                String sourceXmlSubjectTaxNumber = sourceXmlCustomersFileData.get(currentSubjectId)
                        .get("TaxNumber");
                String dbAllMatchData = alertCheckEntry.getAllMatchData();

                result = sourceXmlSubjectName.equals(dbSubjectName) && result;
                result = dbAllMatchData.contains(sourceXmlSubjectTaxNumber) && result;
            }
        } else {
            logger.error("List of alerts from DB has different size than amount of RT messages in XML file");
        }
        return result;
    }

    public String getInformationFromSubjectId(String subjectId, String infoName) {
        String[] extractedFromSubjectIdInfoList = subjectId.split("_");
        if (subjectId.length() >= 24) {
            String prefix = extractedFromSubjectIdInfoList[0];
            String individualCorporate = extractedFromSubjectIdInfoList[1];
            String matchReason = extractedFromSubjectIdInfoList[2];
            String watchlistFieldsCodes = extractedFromSubjectIdInfoList[3];
            String watchlistId = extractedFromSubjectIdInfoList[4];

            switch (infoName) {
                case "prefix":
                    return prefix;
                case "individualCorporate":
                    return individualCorporate;
                case "matchReason":
                    return matchReason;
                case "watchlistFieldsCodes":
                    return watchlistFieldsCodes;
                case "watchlistId":
                    return watchlistId;
                default:
                    logger.warn("No SUCH info to be returned from SubjectId");
            }
        } else {
            logger.warn("SubjectId is TOO SHORT");
        }
        return null;
    }

    public String translateWatchlistFieldCodeToFieldName(String code) {
        switch (code) {
            case "NAM":
                return "subject_name";
            case "DOB":
                return "subject_dob";
            case "NAT":
                return "subject_nationality";
            case "ORI":
                return "subject_country_of_origin";
            case "RES":
                return "subject_country_of_residence";
            case "NID":
                return "subject_national_id";
            case "PID":
                return "subject_passport_id";
            case "TAX":
                return "subject_tax_number";
            case "SSN":
                return "subject_tax_number";//same as for TAX, discussed with Blazej - not a bug
            case "NAA":
            case "XXX":
                return null;
            default:
                String message = "'" + code + "' - no such watchlist field code to translate.";
                logger.error(message);
                throw new RuntimeException(message);
        }
    }

    public String translateWatchlistFieldCodeToCheckReasonName(String code) {
        switch (code) {
            case "NAM":
                return "Name";
            case "DOB":
                return "DoB";
            case "NAT":
                return "Citizenship";
            case "ORI":
                return "Citizenship";
            case "RES":
                return "Location";
            case "NID":
                return "National ID";
            case "PID":
                return "Passport";
            case "TAX":
                return "Tax ID";
            case "SSN":
                return "SSN";//same as for TAX, discussed with Blazej - not a bug
            case "NAA":
            case "XXX":
                return null;
            default:
                String message = "'" + code + "' - no such watchlist field code to translate.";
                logger.error(message);
                throw new RuntimeException(message);
        }
    }

    public String translateMatchReasonCodeToAbbrevFromMatchReason(String code) {
        switch (code) {
            case "PEPA2":
            case "PEPIA":
            case "PEPU2":
            case "PEPI2":
            case "PEPI4":
            case "PEPU4":
            case "PEPA4":
            case "PEPE4":
            case "PEPAA":
            case "PEPUA":
            case "PEPE":
            case "PEPI":
            case "PEPA":
            case "PEPU":
            case "PEPD":
            case "PEPEA":
                return "(PEP)";
            case "SANCT":
                return "(SNC)";
            case "ADVMC":
            case "ADVMK":
            case "ADVMS":
            case "ADVMD":
                return "(AM)";
            case "NAA":
            case "XXX":
                return null;
            default:
                String message = "'" + code + "' - no such Match Reason code to translate.";
                logger.error(message);
                throw new RuntimeException(message);
        }
    }

    public String translateCountryCodeToCountryName(String countryCode) {
        LinkedHashMap<String, String> countryCodesAndNamesMap
                = getDatabaseDataHandler().getMapOfCountryCodesAndNamesFromDb();
        String result = countryCodesAndNamesMap.get(countryCode);
        return result != null ? result : "Country for country code '" + countryCode + "' not found. The code does not "
                + "exist in country table in DB or there is query syntax error. Check Console Output log.";
    }

    public List<String> extractWatchlistFieldNamesFromSubjectId(String subjectId) {
        String watchlistFieldsCodes = getInformationFromSubjectId(subjectId, "watchlistFieldsCodes");
        List<String> codesTranslated = new ArrayList<>();
        String value1 = translateWatchlistFieldCodeToFieldName(watchlistFieldsCodes.substring(0, 3));
        String value2 = translateWatchlistFieldCodeToFieldName(watchlistFieldsCodes.substring(3, 6));
        String value3 = translateWatchlistFieldCodeToFieldName(watchlistFieldsCodes.substring(6));
        if (value1 != null) {
            codesTranslated.add(value1);
        }
        if (value2 != null) {
            codesTranslated.add(value2);
        }
        if (value3 != null) {
            codesTranslated.add(value3);
        }
        return codesTranslated;
    }

    public List<String> extractMatchReasonNamesFromSubjectId(String subjectId) {
        String watchlistFieldsCodes = getInformationFromSubjectId(subjectId, "watchlistFieldsCodes");
        List<String> codesTranslated = new ArrayList<>();
        String value1 = translateWatchlistFieldCodeToCheckReasonName(watchlistFieldsCodes.substring(0, 3));
        String value2 = translateWatchlistFieldCodeToCheckReasonName(watchlistFieldsCodes.substring(3, 6));
        String value3 = translateWatchlistFieldCodeToCheckReasonName(watchlistFieldsCodes.substring(6));
        if (value1 != null) {
            codesTranslated.add(value1);
        }
        if (value2 != null) {
            codesTranslated.add(value2);
        }
        if (value3 != null) {
            codesTranslated.add(value3);
        }
        return codesTranslated;
    }

    public boolean doesAllMatchDataContainExpectedWatchlistFieldsNames(String allMatchData, String subjectId) {
        List<String> extractedFieldsNames = extractWatchlistFieldNamesFromSubjectId(subjectId);
        boolean result = true;
        for (String fieldName : extractedFieldsNames) {
            result = allMatchData.contains(fieldName) && result;
        }
        if (extractedFieldsNames.size() == 0) {
            logger.warn("List of watchlist fields to be verified in 'All match data' is empty");
        }
        return result;
    }

    public List<String> doesMatchReasonContainExpectedWatchlistFieldsNames(String matchReason, String subjectId) {
        List<String> extractedMatchReasonNames = extractMatchReasonNamesFromSubjectId(subjectId);
        StringBuilder finalMessage = new StringBuilder();
        String expectedMatchReason = "";
        for (String matchReasonName : extractedMatchReasonNames) {
            expectedMatchReason += matchReasonName + "+";
        }
        String matchReasonNameCode = getInformationFromSubjectId(subjectId, "matchReason");
        expectedMatchReason = utils.removeLastSequenceOccurrence(expectedMatchReason, "\\+");
        String reasonNameAbbrev = translateMatchReasonCodeToAbbrevFromMatchReason(matchReasonNameCode);
        expectedMatchReason += " " + reasonNameAbbrev;
        boolean result;
        if (extractedMatchReasonNames.size() == 1 && extractedMatchReasonNames.get(0).equals("Name")) {
            expectedMatchReason = "Name only.*" + reasonNameAbbrev;
            expectedMatchReason = expectedMatchReason.replace("(", "\\(");
            expectedMatchReason = expectedMatchReason.replace(")", "\\)");
            result = Pattern.matches(expectedMatchReason, matchReason);
        } else {
            result = matchReason.contains(expectedMatchReason);
        }
        if (!result) {
            finalMessage.append(" >>>").append(" BAD NEWS - 'Match Reason' does not "
                    + " contain: '").append(expectedMatchReason).append("'\n");
        }
        if (extractedMatchReasonNames.size() == 0) {
            logger.warn("List of watchlist fields to be verified in 'Match Reason' is empty");
        }
        List<String> resultList = new ArrayList<>();
        resultList.add(Boolean.toString(result));
        resultList.add(finalMessage.toString());
        return resultList;
    }

    public String readLocalFile(String localFilePath) {
        try {
            InputStream inputStream = new FileInputStream(localFilePath);
            return readFile(inputStream);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public String readFile(InputStream inputStream) throws IOException {
        Scanner s = new Scanner(inputStream);
        StringBuilder result = new StringBuilder();
        try {
            while (s.hasNextLine()) {
                result.append(s.nextLine());
                if (s.hasNextLine()) {
                    result.append("\n");
                }
            }
            inputStream.close();
            return result.toString();
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public List<String> readLocalFileAndGetNotEmptyRows(String localFilePath) {
        InputStream inputStream = null;
        List<String> rowsList = new ArrayList<>();
        try {
            inputStream = new FileInputStream(localFilePath);
            Scanner s = new Scanner(inputStream);
            while (s.hasNextLine()) {
                String row = s.nextLine();
                if (!row.equals("")) {
                    rowsList.add(row);
                }
            }
            inputStream.close();
            return rowsList;
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public boolean haveTxtFilesSameContent(File file1, File file2) {
        return readLocalFile(file1.getPath()).equals(readLocalFile(file2.getPath()));
    }

    public List<AlertCheckEntry> extractListOfAlertChecksWithSameSubjectId(List<AlertCheckEntry> alertsList,
                                                                           String subjectId) {
        List<AlertCheckEntry> alertCheckEntryChecksWithSameSubjectId = new ArrayList<>();
        for (AlertCheckEntry alertCheckEntry : alertsList) {
            if (alertCheckEntry.getSubjectId().equals(subjectId)) {
                alertCheckEntryChecksWithSameSubjectId.add(alertCheckEntry);
            }
        }
        return alertCheckEntryChecksWithSameSubjectId;
    }

    public void removeAllAlertsWithSubjectIdFromList(List<AlertCheckEntry> list, String subjectId) {
        for (int i = 0; i < list.size(); i++) {
            if (list.get(i).getSubjectId().equals(subjectId)) {
                list.remove(i);
            }
        }
    }

    public List<String> doesAllMatchDataContainExpectedValuesFromCustomerFile(String allMatchData,
                                                                              Map<String, String> mappedRowFromFile,
                                                                              String subjectId) {
        List<String> extractedFieldsNames = extractWatchlistFieldNamesFromSubjectId(subjectId);
        List<String> resultList = new ArrayList<>();
        StringBuilder finalMessage = new StringBuilder();
        String result = "true";
        for (String watchlistFieldName : extractedFieldsNames) {
            String fileColumnName = translateWatchlistFieldNameToCustomerColumnName(watchlistFieldName);
            String valueFromFile = mappedRowFromFile.get(fileColumnName);
            if (fileColumnName.equals("CountryOfResidence") || fileColumnName.equals("CountryOfOrigin")
                    || fileColumnName.equals("NationalityCode")) {
                valueFromFile = translateCountryCodeToCountryName(valueFromFile);
            }
            if (fileColumnName.equals("DateOfBirth")) {
                valueFromFile = valueFromFile.substring(0, 4) + "/" + valueFromFile.substring(4, 6)
                        + "/" + valueFromFile.substring(6);
            }
            String valueInAllMatchDataFormat = watchlistFieldName + " = <cm>" + valueFromFile + "</cm>";
            if (!allMatchData.contains(valueInAllMatchDataFormat)) {
                finalMessage.append(" >>> '").append(watchlistFieldName).append(" - BAD value in 'All match data'.")
                        .append(" The value from CUSTOMERS file is: '")
                        .append(valueFromFile).append("'\n");
                result = "false";
            } else {
                finalMessage.append(" >>> '").append(watchlistFieldName).append("' IS CORRECT.\n");
            }
        }
        resultList.add(result);
        resultList.add(finalMessage.toString());
        return resultList;
    }

    public List<String> doesAllMatchDataContainExpectedValuesFromCustomerBatchwatchFile(
            String allMatchData,
            Map<String, String> mappedRowFromFile,
            String subjectId) {
        List<String> extractedFieldsNames = extractWatchlistFieldNamesFromSubjectId(subjectId);
        List<String> resultList = new ArrayList<>();
        StringBuilder finalMessage = new StringBuilder();
        String result = "true";
        for (String watchlistFieldName : extractedFieldsNames) {
            String fileColumnName = watchlistFieldName;
            String valueFromFile = mappedRowFromFile.get(fileColumnName);
            String valueInAllMatchDataFormat = watchlistFieldName + " = <cm>" + valueFromFile + "</cm>";
            if (!allMatchData.contains(valueInAllMatchDataFormat)) {
                finalMessage.append(" >>> '").append(watchlistFieldName).append(" - BAD value in 'All match data'.")
                        .append(" The value from CUSTOMERS BATCHWATCH file is: '")
                        .append(valueFromFile).append("'\n");
                result = "false";
            } else {
                finalMessage.append(" >>> '").append(watchlistFieldName).append("' IS CORRECT.\n");
            }
        }
        resultList.add(result);
        resultList.add(finalMessage.toString());
        return resultList;
    }

    public List<String> doesAllMatchDataContainExpectedValuesFromRtMessagesFile(String allMatchData,
                                                                                Map<String, String> rowXmlData,
                                                                                String subjectId) {
        List<String> extractedFieldsNames = extractWatchlistFieldNamesFromSubjectId(subjectId);
        List<String> resultList = new ArrayList<>();
        StringBuilder finalMessage = new StringBuilder();
        String result = "true";
        for (String watchlistFieldName : extractedFieldsNames) {
            String valueFromFile = rowXmlData.get(watchlistFieldName);
            String valueInAllMatchDataFormat = watchlistFieldName + " = <cm>" + valueFromFile + "</cm>";
            if (!allMatchData.contains(valueInAllMatchDataFormat)) {
                finalMessage.append(" >>> '").append(watchlistFieldName).append(" - BAD value in 'All match data'.")
                        .append(" The value from RT messages file is: '")
                        .append(valueFromFile).append("'\n");
                result = "false";
            } else {
                finalMessage.append(" >>> '").append(watchlistFieldName).append("' IS CORRECT.\n");
            }
        }
        resultList.add(result);
        resultList.add(finalMessage.toString());
        return resultList;
    }

    public String translateWatchlistFieldNameToCustomerColumnName(String watchlistFieldName) {
        switch (watchlistFieldName) {
            case "subject_name":
                return "CustomerName";
            case "subject_dob":
                return "DateOfBirth";
            case "subject_nationality":
                return "NationalityCode";
            case "subject_country_of_origin":
                return "CountryOfOrigin";
            case "subject_country_of_residence":
                return "CountryOfResidence";
            case "subject_national_id":
                return "NationalId";
            case "subject_passport_id":
                return "PassportId";
            case "subject_tax_number":
                return "TaxNumber";
            default:
                return null;
        }
    }

    public LinkedHashMap<String, String> verifyDbDataOfAllGeneratedBatchAlerts(String fileName) throws Exception {
        StringBuilder message = new StringBuilder("===== VERIFICATION OF DB DATA FOR BATCH ALERTS GENERATED ON "
                + readLocalFile(Config.getCustomerTestFilesPath() + File.separator
                + "lastCustomersPutDate.txt"));
        String localMessage = "";
        message = new StringBuilder(message.toString().replace("\n", "") + " =====" + "\n");
        message.append("The conditions we want to meet for each alert: \n"
                + "  1. 'All match data' contains every check field embedded in subjectID and it has the same value"
                + " as in the source CUSTOMER file \n"
                + "  2. 'Watchlist Index' is consistent with the embedded one in subjectID\n"
                + "  3. 'Check name' is consistent with the embedded one in subjectID (for I-Individual, C-Corporate)\n"
                + "  4. If subjectID contains 'NAA', we expect that 'Check Name' contains phrase 'against global' "
                + "sanctions native aliases'\n"
                + "5. 'Match Reason' is consistent with the embedded one in subjectID\n"
                + "6. If SubjectId starts with '995' we expect that alert will not be generated\n");
        StringBuilder finalMessage = new StringBuilder();
        logInfoAndBuildFinalMessage(message, null, finalMessage);

        LinkedHashMap<String, LinkedHashMap<String, String>> fileDataWithColumnNames
                = mapSpecFileColumnNamesWithTestFileData(EntityType.CUSTOMER, fileName);
        List<String> subjectIdListFromFileUploadedByBatch = getListOfCustomersIdsFromCustomersFile(fileName);
        List<AlertCheckEntry> alertsDataFromDb = new ArrayList<>(scenarioDataContainer.getAlertCheckEntries());
        List<String> alreadyVerifiedSubjectIds = new ArrayList<>();
        boolean verificationResult = true;
        List<AlertCheckEntry> alertCheckEntriesWithSameSubjectId;

        for (String currentSubjectId : subjectIdListFromFileUploadedByBatch) {
            List<String> currentAllMatchDataList = new ArrayList<>();
            List<String> currentWatchlistIdList = new ArrayList<>();
            List<String> currentCheckNameList = new ArrayList<>();
            logInfoAndBuildFinalMessage(new StringBuilder("\n --- Subject ID: \"" + currentSubjectId
                    + "\" - checking the associated BATCH alert ---"), null, finalMessage);
            finalMessage.append("\n---\n");
            String messageFromAllMatchDataCheck = "";
            String messageFromMatchReasonCheck = "";

            if (!alreadyVerifiedSubjectIds.contains(currentSubjectId)) {
                alreadyVerifiedSubjectIds.add(currentSubjectId);
                alertCheckEntriesWithSameSubjectId = extractListOfAlertChecksWithSameSubjectId(alertsDataFromDb,
                        currentSubjectId);

                if (!currentSubjectId.startsWith("995")) {
                    if (alertCheckEntriesWithSameSubjectId.size() > 0) {
                        Iterator<AlertCheckEntry> iterator = alertCheckEntriesWithSameSubjectId.iterator();
                        while (iterator.hasNext()) {
                            AlertCheckEntry nextAlertCheckEntry = iterator.next();
                            String corporateIndividual = getInformationFromSubjectId(currentSubjectId,
                                    "individualCorporate");

                            if (!doesAllMatchDataContainExpectedWatchlistFieldsNames(
                                    nextAlertCheckEntry.getAllMatchData(), nextAlertCheckEntry.getSubjectId())
                                    || !nextAlertCheckEntry.getCheckName().toLowerCase()
                                    .contains(corporateIndividual.equals("I") ? "individual" : "entity")) {
                                if (getInformationFromSubjectId(currentSubjectId, "watchlistFieldsCodes")
                                        .contains("NAA")) {
                                    if (!nextAlertCheckEntry.getCheckName().toLowerCase().contains(
                                            "against global sanctions native aliases")) {
                                        localMessage = "FAIL - 'Check name' for this entry does not"
                                                + " contain the phrase: 'against global sanctions native aliases'";
                                        nextAlertCheckEntry.setTestStatus(localMessage);
                                        iterator.remove();
                                        currentAllMatchDataList.add(nextAlertCheckEntry.getAllMatchData());
                                        currentCheckNameList.add(nextAlertCheckEntry.getCheckName());
                                        logInfoAndBuildFinalMessage(new StringBuilder(
                                                        "'Check name' for this entry does not contain the phrase:"
                                                                + " 'against global sanctions native aliases'"),
                                                null, finalMessage);
                                    }
                                } else {
                                    localMessage = "IGNORED - 'All match data' does not contain expected Watchlist "
                                            + "field names OR 'Check name' is not relevant (Individual/Corporate)";
                                    nextAlertCheckEntry.setTestStatus(localMessage);
                                    iterator.remove();
                                    currentAllMatchDataList.add(nextAlertCheckEntry.getAllMatchData());
                                    currentCheckNameList.add(nextAlertCheckEntry.getCheckName());
                                }
                            }
                        }
                        boolean areAllMatchDataNamesOrCheckNameCorrect = alertCheckEntriesWithSameSubjectId.size() > 0;
                        boolean areValuesInAllMatchDataSameAsInFile = true;
                        boolean isMatchReasonValueAsExpected = true;
                        boolean isWatchlistIndexValueAsExpected = true;

                        if (alertCheckEntriesWithSameSubjectId.size() >= 1) {
                            String expectedWatchlistId = getInformationFromSubjectId(currentSubjectId, "watchlistId");
                            iterator = alertCheckEntriesWithSameSubjectId.iterator();
                            while (iterator.hasNext()) {
                                AlertCheckEntry nextAlertCheckEntry = iterator.next();
                                String watchlistIdFromAlert = utils.addZeroPrefixToGetTargetLength(
                                        nextAlertCheckEntry.getWatchlistIndex(), 7);
                                if (!watchlistIdFromAlert.equals(expectedWatchlistId)) {
                                    localMessage = "FAIL - 'watchlistId' in this database entry does not match "
                                            + "the value in the 'SubjectId'";
                                    nextAlertCheckEntry.setTestStatus(localMessage);
                                    iterator.remove();
                                    currentWatchlistIdList.add(watchlistIdFromAlert);
                                }
                            }
                            isWatchlistIndexValueAsExpected = alertCheckEntriesWithSameSubjectId.size() > 0;
                        }

                        if (alertCheckEntriesWithSameSubjectId.size() >= 1) {
                            iterator = alertCheckEntriesWithSameSubjectId.iterator();
                            while (iterator.hasNext()) {
                                AlertCheckEntry nextAlertCheckEntry = iterator.next();
                                List<String> resultOfAllMatchDataCheck
                                        = doesAllMatchDataContainExpectedValuesFromCustomerFile(
                                        nextAlertCheckEntry.getAllMatchData(),
                                        fileDataWithColumnNames.get(currentSubjectId), currentSubjectId);
                                boolean allMatchDataResult = Boolean.parseBoolean(resultOfAllMatchDataCheck.get(0));
                                messageFromAllMatchDataCheck = resultOfAllMatchDataCheck.get(1);
                                if (!allMatchDataResult) {
                                    localMessage = "FAIL - The values in 'All match data' do not match the values "
                                            + "in the input test file.";
                                    nextAlertCheckEntry.setTestStatus(localMessage);
                                    iterator.remove();
                                    currentAllMatchDataList.add(nextAlertCheckEntry.getAllMatchData());
                                }
                            }
                            areValuesInAllMatchDataSameAsInFile = alertCheckEntriesWithSameSubjectId.size() > 0;
                        }

                        if (alertCheckEntriesWithSameSubjectId.size() >= 1) {
                            iterator = alertCheckEntriesWithSameSubjectId.iterator();
                            while (iterator.hasNext()) {
                                AlertCheckEntry nextAlertCheckEntry = iterator.next();
                                List<String> resultOfReasonNameCheck
                                        = doesMatchReasonContainExpectedWatchlistFieldsNames(
                                        nextAlertCheckEntry.getMatchReason(),
                                        currentSubjectId);
                                boolean reasonNameResult = Boolean.parseBoolean(resultOfReasonNameCheck.get(0));
                                messageFromMatchReasonCheck = resultOfReasonNameCheck.get(1);
                                if (!reasonNameResult) {
                                    localMessage = "FAIL - 'Match Reason' does not contain expected values";
                                    nextAlertCheckEntry.setTestStatus(localMessage);
                                    iterator.remove();
                                }
                            }
                            isMatchReasonValueAsExpected = alertCheckEntriesWithSameSubjectId.size() > 0;
                        }

                        if (alertCheckEntriesWithSameSubjectId.size() > 1) {
                            iterator = alertCheckEntriesWithSameSubjectId.iterator();
                            while (iterator.hasNext()) {
                                AlertCheckEntry nextAlertCheckEntry = iterator.next();
                                Map<AlertCheckEntry, String> differences
                                        = compareAlertCheckFromListWithOtherOnesFromSameList(nextAlertCheckEntry,
                                        alertCheckEntriesWithSameSubjectId,
                                        "Check Name");
                                if (differences.size() > 0) {
                                    for (Map.Entry<AlertCheckEntry, String> singleDiff : differences.entrySet()) {
                                        if (singleDiff.getValue().equals(" SIC")) {
                                            localMessage = "IGNORED - 'SIC' in 'Check name' is the only thing that sets"
                                                    + " this entry apart from another. The other one has "
                                                    + "been marked as a SUCCESS";
                                            nextAlertCheckEntry.setTestStatus(localMessage);
                                            alertCheckEntriesWithSameSubjectId.remove(singleDiff.getKey());
                                        }
                                    }
                                }
                            }
                        }

                        if (alertCheckEntriesWithSameSubjectId.size() == 1) {
                            alertCheckEntriesWithSameSubjectId.get(0).setTestStatus("SUCCESS");
                            logInfoAndBuildFinalMessage(new StringBuilder("     OK! "), null,
                                    finalMessage);
                        } else if (alertCheckEntriesWithSameSubjectId.size() == 0) {
                            //all things that possibly caused the 0
                            if (!areAllMatchDataNamesOrCheckNameCorrect) {
                                currentAllMatchDataList.add("- Found 'Check name' entries: ");
                                currentAllMatchDataList.addAll(currentCheckNameList);
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> 'All Match Data' OR "
                                                + "'Check Name' does NOT meet requirements."
                                                + "\n- Found 'All match data' entries:\n"),
                                        currentAllMatchDataList, finalMessage);
                                verificationResult = false;
                            }
                            if (!areValuesInAllMatchDataSameAsInFile) {
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> Any BATCH alert"
                                                + " associated with the subjectID has not 'All match data' values "
                                                + "as in CUSTOMERS file. \n- Message from 'All match data' check: \n"
                                                + messageFromAllMatchDataCheck + "\n"
                                                + "- Found 'All match data' entries:\n"),
                                        currentAllMatchDataList, finalMessage);
                                verificationResult = false;
                            }
                            if (!isMatchReasonValueAsExpected) {
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> Any BATCH alert"
                                                + " associated with the subjectID has not 'Reason name' value "
                                                + "that meets requirements. \n- Message from 'Reason name' check: \n"
                                                + messageFromMatchReasonCheck + "\n"
                                                + "- Found 'All match data' entries:\n"),
                                        currentAllMatchDataList, finalMessage);
                                verificationResult = false;
                            }
                            if (!isWatchlistIndexValueAsExpected) {
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> Any BATCH alert "
                                                + "associated with the subjectID does not match expected "
                                                + "'Watchlist Index' value embedded in the subjectId \n"
                                                + "- Found 'Watchlist Index' values for the SubjectId:\n"),
                                        currentWatchlistIdList,
                                        finalMessage);
                                verificationResult = false;
                            }
                        } else {
                            boolean areThereCnmAndNonCnmValues = AlertCheckEntry
                                    .doesAnyAlertCheckEntryOnListContainValueInField(
                                            alertCheckEntriesWithSameSubjectId, "Match Reason", "CNM")
                                    && AlertCheckEntry.doesAnyAlertCheckEntryOnListContainValueInField(
                                    alertCheckEntriesWithSameSubjectId, "Match Reason", "only (");

                            if (alertCheckEntriesWithSameSubjectId.size() == 2 && areThereCnmAndNonCnmValues) {
                                localMessage = "SUCCESS - 2 ENTRIES MEET CONDITIONS";
                            } else {
                                localMessage = "NOT ONLY THIS ENTRY MEETS THE TEST CONDITIONS";
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> ATTENTION >>> There is more than "
                                        + "one DB entry that meets preconditions for the alert associated with the  "
                                        + "SubjectId. Further verification of the alert aborted.\n(The SQL query "
                                        + " below returned too much entries for the SubjectId)\n"
                                        + scenarioDataContainer.getValue("justUsedSqlQuery")), null, finalMessage);
                                verificationResult = false;
                            }
                            for (AlertCheckEntry alertCheckEntry : alertCheckEntriesWithSameSubjectId) {
                                alertCheckEntry.setTestStatus(localMessage);
                            }
                        }
                    } else {
                        logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> Any BATCH alert associated "
                                + " with the subjectID does NOT exist in DB for analyzed date.\n"
                                + "(The SQL query below have not returned such alert)\n"
                                + scenarioDataContainer.getValue("justUsedSqlQuery")), null, finalMessage);
                        verificationResult = false;
                    }
                } else {
                    if (alertCheckEntriesWithSameSubjectId.size() > 0) {
                        localMessage = "This Alert Check Entry should NOT exist. Its SubjectId starts with '995'";
                        for (AlertCheckEntry alertCheckEntry : alertCheckEntriesWithSameSubjectId) {
                            alertCheckEntry.setTestStatus(localMessage);
                        }
                        logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> " + localMessage + "\n"
                                + "(The SQL query below have returned such alert)\n"
                                + scenarioDataContainer.getValue("justUsedSqlQuery")), null, finalMessage);
                        verificationResult = false;
                    } else {
                        logInfoAndBuildFinalMessage(new StringBuilder("     OK!    - subjectId starts with '995' "
                                + "and any Alert Check Entry does not exist in DB"), null, finalMessage);
                    }
                }
            }
        }
        LinkedHashMap<String, String> result = new LinkedHashMap<>();
        result.put("verificationResult", Boolean.toString(verificationResult));
        result.put("finalMessage", finalMessage.toString());
        return result;
    }

    public LinkedHashMap<String, String> verifyDbDataOfAllGeneratedBatchwatchAlerts() throws Exception {
        StringBuilder message = new StringBuilder("===== VERIFICATION OF DB DATA FOR BATCHWATCH ALERTS GENERATED ON "
                + readLocalFile(Config.getBatchwatchCustomerTestFilesPath() + File.separator
                + "lastBatchwatchCustomersPutDate.txt"));
        String localMessage = "";
        message = new StringBuilder(message.toString().replace("\n", "") + " =====" + "\n");
        message.append("The conditions we want to meet for each alert: \n"
                + "  1. 'All match data' contains every check field embedded in subjectID and it has the same value"
                + " as in the source CUSTOMER file \n"
                + "  2. 'Watchlist Index' is consistent with the embedded one in subjectID\n"
                + "  3. 'Check name' is consistent with the embedded one in subjectID (for I-Individual, C-Corporate)\n"
                + "  4. If subjectID contains 'NAA', we expect that 'Check Name' contains phrase 'against global "
                + "sanctions native aliases'\n"
                + "5. 'Match Reason' is consistent with the embedded one in subjectID\n"
                + "6. If SubjectId starts with '995' we expect that alert will not be generated\n");
        StringBuilder finalMessage = new StringBuilder();
        logInfoAndBuildFinalMessage(message, null, finalMessage);

        Map<String, LinkedHashMap<String, String>> fileDataWithColumnNames
                = scenarioDataContainer.getMapOfMaps("batchwatchFileData");
        List<String> subjectIdListFromFileUploadedByBatchwatch
                = getListOfCustomersIdsFromStoredBatchwatchCustomersFile();
        List<AlertCheckEntry> alertsDataFromDb = new ArrayList<>(scenarioDataContainer.getAlertCheckEntries());
        List<String> alreadyVerifiedSubjectIds = new ArrayList<>();
        boolean verificationResult = true;
        List<AlertCheckEntry> alertCheckEntriesWithSameSubjectId;

        for (String currentSubjectId : subjectIdListFromFileUploadedByBatchwatch) {
            List<String> currentAllMatchDataList = new ArrayList<>();
            List<String> currentWatchlistIdList = new ArrayList<>();
            List<String> currentCheckNameList = new ArrayList<>();
            logInfoAndBuildFinalMessage(new StringBuilder("\n --- Subject ID: \"" + currentSubjectId
                    + "\" - checking the associated BATCHWATCH alert ---"), null, finalMessage);
            finalMessage.append("\n---\n");
            String messageFromAllMatchDataCheck = "";
            String messageFromMatchReasonCheck = "";

            if (!alreadyVerifiedSubjectIds.contains(currentSubjectId)) {
                alreadyVerifiedSubjectIds.add(currentSubjectId);
                alertCheckEntriesWithSameSubjectId = extractListOfAlertChecksWithSameSubjectId(alertsDataFromDb,
                        currentSubjectId);
                if (!currentSubjectId.startsWith("995")) {
                    if (alertCheckEntriesWithSameSubjectId.size() > 0) {
                        Iterator<AlertCheckEntry> iterator = alertCheckEntriesWithSameSubjectId.iterator();
                        while (iterator.hasNext()) {
                            AlertCheckEntry nextAlertCheckEntry = iterator.next();
                            String corporateIndividual = getInformationFromSubjectId(currentSubjectId,
                                    "individualCorporate");

                            if (!doesAllMatchDataContainExpectedWatchlistFieldsNames(
                                    nextAlertCheckEntry.getAllMatchData(),
                                    nextAlertCheckEntry.getSubjectId())
                                    || !nextAlertCheckEntry.getCheckName().toLowerCase()
                                    .contains(corporateIndividual.equals("I") ? "individual" : "entity")) {
                                if (getInformationFromSubjectId(currentSubjectId, "watchlistFieldsCodes")
                                        .contains("NAA")) {
                                    if (!nextAlertCheckEntry.getCheckName().toLowerCase().contains(
                                            "against global sanctions native aliases")) {
                                        localMessage = "FAIL - 'Check name' for this entry does not"
                                                + " contain the phrase: 'against global sanctions native aliases'";
                                        nextAlertCheckEntry.setTestStatus(localMessage);
                                        iterator.remove();
                                        currentAllMatchDataList.add(nextAlertCheckEntry.getAllMatchData());
                                        currentCheckNameList.add(nextAlertCheckEntry.getCheckName());
                                        logInfoAndBuildFinalMessage(new StringBuilder(
                                                        "'Check name' for this entry does not contain "
                                                                + "the phrase: 'against global "
                                                                + "sanctions native aliases'"),
                                                null, finalMessage);
                                    }
                                } else {
                                    localMessage = "IGNORED - 'All match data' does not contain expected Watchlist "
                                            + "field names OR 'Check name' is not relevant (Individual/Corporate)";
                                    nextAlertCheckEntry.setTestStatus(localMessage);
                                    iterator.remove();
                                    currentAllMatchDataList.add(nextAlertCheckEntry.getAllMatchData());
                                    currentCheckNameList.add(nextAlertCheckEntry.getCheckName());
                                }
                            }
                        }
                        boolean areAllMatchDataNamesOrCheckNameCorrect = alertCheckEntriesWithSameSubjectId.size() > 0;
                        boolean areValuesInAllMatchDataSameAsInFile = true;
                        boolean isMatchReasonValueAsExpected = true;
                        boolean isWatchlistIndexValueAsExpected = true;

                        if (alertCheckEntriesWithSameSubjectId.size() >= 1) {
                            String expectedWatchlistId = getInformationFromSubjectId(currentSubjectId, "watchlistId");
                            iterator = alertCheckEntriesWithSameSubjectId.iterator();
                            while (iterator.hasNext()) {
                                AlertCheckEntry nextAlertCheckEntry = iterator.next();
                                String watchlistIdFromAlert = utils.addZeroPrefixToGetTargetLength(
                                        nextAlertCheckEntry.getWatchlistIndex(), 7);
                                if (!watchlistIdFromAlert.equals(expectedWatchlistId)) {
                                    localMessage = "FAIL - 'watchlistId' in this database entry does not match "
                                            + "the value in the 'SubjectId'";
                                    nextAlertCheckEntry.setTestStatus(localMessage);
                                    iterator.remove();
                                    currentWatchlistIdList.add(watchlistIdFromAlert);
                                }
                            }
                            isWatchlistIndexValueAsExpected = alertCheckEntriesWithSameSubjectId.size() > 0;
                        }

                        if (alertCheckEntriesWithSameSubjectId.size() >= 1) {
                            iterator = alertCheckEntriesWithSameSubjectId.iterator();
                            while (iterator.hasNext()) {
                                AlertCheckEntry nextAlertCheckEntry = iterator.next();
                                List<String> resultOfAllMatchDataCheck
                                        = doesAllMatchDataContainExpectedValuesFromCustomerBatchwatchFile(
                                        nextAlertCheckEntry.getAllMatchData(),
                                        fileDataWithColumnNames.get(currentSubjectId),
                                        currentSubjectId);
                                boolean allMatchDataResult = Boolean.parseBoolean(resultOfAllMatchDataCheck.get(0));
                                messageFromAllMatchDataCheck = resultOfAllMatchDataCheck.get(1);
                                if (!allMatchDataResult) {
                                    localMessage = "FAIL - The values in 'All match data' do not match the values "
                                            + "in the input test file.";
                                    nextAlertCheckEntry.setTestStatus(localMessage);
                                    iterator.remove();
                                    currentAllMatchDataList.add(nextAlertCheckEntry.getAllMatchData());
                                }
                            }
                            areValuesInAllMatchDataSameAsInFile = alertCheckEntriesWithSameSubjectId.size() > 0;
                        }

                        if (alertCheckEntriesWithSameSubjectId.size() >= 1) {
                            iterator = alertCheckEntriesWithSameSubjectId.iterator();
                            while (iterator.hasNext()) {
                                AlertCheckEntry nextAlertCheckEntry = iterator.next();
                                List<String> resultOfReasonNameCheck
                                        = doesMatchReasonContainExpectedWatchlistFieldsNames(
                                        nextAlertCheckEntry.getMatchReason(), currentSubjectId);
                                boolean reasonNameResult = Boolean.parseBoolean(resultOfReasonNameCheck.get(0));
                                messageFromMatchReasonCheck = resultOfReasonNameCheck.get(1);
                                if (!reasonNameResult) {
                                    localMessage = "FAIL - 'Reason Name' does not contain expected values";
                                    nextAlertCheckEntry.setTestStatus(localMessage);
                                    iterator.remove();
                                }
                            }
                            isMatchReasonValueAsExpected = alertCheckEntriesWithSameSubjectId.size() > 0;
                        }

                        if (alertCheckEntriesWithSameSubjectId.size() > 1) {
                            iterator = alertCheckEntriesWithSameSubjectId.iterator();
                            while (iterator.hasNext()) {
                                AlertCheckEntry nextAlertCheckEntry = iterator.next();
                                Map<AlertCheckEntry, String> differences
                                        = compareAlertCheckFromListWithOtherOnesFromSameList(nextAlertCheckEntry,
                                        alertCheckEntriesWithSameSubjectId, "Check Name");
                                if (differences.size() > 0) {
                                    for (Map.Entry<AlertCheckEntry, String> singleDiff : differences.entrySet()) {
                                        if (singleDiff.getValue().equals(" SIC")) {
                                            localMessage = "IGNORED - 'SIC' in 'Check name' is the only thing "
                                                    + "that sets this entry apart from another. The other one "
                                                    + "has been marked as a SUCCESS";
                                            nextAlertCheckEntry.setTestStatus(localMessage);
                                            alertCheckEntriesWithSameSubjectId.remove(singleDiff.getKey());
                                        }
                                    }
                                }
                            }
                        }

                        if (alertCheckEntriesWithSameSubjectId.size() == 1) {
                            alertCheckEntriesWithSameSubjectId.get(0).setTestStatus("SUCCESS");
                            logInfoAndBuildFinalMessage(new StringBuilder("     OK! "), null,
                                    finalMessage);
                        } else if (alertCheckEntriesWithSameSubjectId.size() == 0) {
                            //all things that possibly caused the 0
                            if (!areAllMatchDataNamesOrCheckNameCorrect) {
                                currentAllMatchDataList.add("- Found 'Check name' entries: ");
                                currentAllMatchDataList.addAll(currentCheckNameList);
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> 'All Match Data' OR "
                                                + "'Check Name' does NOT meet requirements."
                                                + "\n- Found 'All match data' entries:\n"),
                                        currentAllMatchDataList, finalMessage);
                                verificationResult = false;
                            }
                            if (!areValuesInAllMatchDataSameAsInFile) {
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> Any BATCHWATCH alert"
                                                + " associated with the subjectID has not 'All match data' values "
                                                + "as in CUSTOMERS BATCHWATCH file. \n- Message from 'All match data' "
                                                + "check: \n" + messageFromAllMatchDataCheck + "\n"
                                                + "- Found 'All match data' entries:\n"),
                                        currentAllMatchDataList, finalMessage);
                                verificationResult = false;
                            }
                            if (!isMatchReasonValueAsExpected) {
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> Any BATCH alert"
                                                + " associated with the subjectID has not 'Reason name' value "
                                                + "that meets requirements. \n- Message from 'Reason name' check: \n"
                                                + messageFromMatchReasonCheck + "\n"
                                                + "- Found 'All match data' entries:\n"),
                                        currentAllMatchDataList, finalMessage);
                                verificationResult = false;
                            }
                            if (!isWatchlistIndexValueAsExpected) {
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> "
                                                + "Any BATCHWATCH alert associated with the subjectID does not "
                                                + "match expected 'Watchlist Index' value embedded in the subjectId \n"
                                                + "- Found 'Watchlist Index' values for the SubjectId:\n"),
                                        currentWatchlistIdList,
                                        finalMessage);
                                verificationResult = false;
                            }
                        } else {
                            boolean areThereCnmAndNonCnmValues = AlertCheckEntry
                                    .doesAnyAlertCheckEntryOnListContainValueInField(
                                            alertCheckEntriesWithSameSubjectId, "Match Reason", "CNM")
                                    && AlertCheckEntry.doesAnyAlertCheckEntryOnListContainValueInField(
                                    alertCheckEntriesWithSameSubjectId, "Match Reason", "only (");

                            if (alertCheckEntriesWithSameSubjectId.size() == 2 && areThereCnmAndNonCnmValues) {
                                localMessage = "SUCCESS - 2 ENTRIES MEET CONDITIONS";
                            } else {
                                localMessage = "NOT ONLY THIS ENTRY MEETS THE TEST CONDITIONS";
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> ATTENTION >>> There is more than "
                                        + "one DB entry that meets preconditions for the alert associated with the  "
                                        + "SubjectId. Further verification of the alert aborted.\n(The SQL query "
                                        + " below returned too much entries for the SubjectId)\n"
                                        + scenarioDataContainer.getValue("justUsedSqlQuery")), null, finalMessage);
                                verificationResult = false;
                            }
                            for (AlertCheckEntry alertCheckEntry : alertCheckEntriesWithSameSubjectId) {
                                alertCheckEntry.setTestStatus(localMessage);
                            }
                        }
                    } else {
                        logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> Any BATCHWATCH alert "
                                + "associated with the subjectID does NOT exist in DB for analyzed date.\n"
                                + "(The SQL query below have not returned such alert)\n"
                                + scenarioDataContainer.getValue("justUsedSqlQuery")), null, finalMessage);
                        verificationResult = false;
                    }
                } else {
                    if (alertCheckEntriesWithSameSubjectId.size() > 0) {
                        localMessage = "This Alert Check Entry should NOT exist. Its SubjectId starts with '995'";
                        for (AlertCheckEntry alertCheckEntry : alertCheckEntriesWithSameSubjectId) {
                            alertCheckEntry.setTestStatus(localMessage);
                        }
                        logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> " + localMessage + "\n"
                                + "(The SQL query below have returned such alert)\n"
                                + scenarioDataContainer.getValue("justUsedSqlQuery")), null, finalMessage);
                        verificationResult = false;
                    } else {
                        logInfoAndBuildFinalMessage(new StringBuilder("     OK!    - subjectId starts with '995' "
                                + "and any Alert Check Entry does not exist in DB"), null, finalMessage);
                    }
                }
            }
        }
        LinkedHashMap<String, String> result = new LinkedHashMap<>();
        result.put("verificationResult", Boolean.toString(verificationResult));
        result.put("finalMessage", finalMessage.toString());
        return result;
    }

    public void logErrorAndBuildFinalMessage(StringBuilder message, List<String> listOfAdditionalData,
                                             StringBuilder finalMessage) {
        if (listOfAdditionalData != null) {
            for (String currentAdditionalData : listOfAdditionalData) {
                message.append(currentAdditionalData).append("\n");
            }
        }
        logger.error(message);
        finalMessage.append(message).append("\n");
    }

    public void logInfoAndBuildFinalMessage(StringBuilder message, List<String> listOfAdditionalData,
                                            StringBuilder finalMessage) {
        if (listOfAdditionalData != null) {
            for (String currentAdditionalData : listOfAdditionalData) {
                message.append(currentAdditionalData).append("\n");
            }
        }
        logger.info(message);
        finalMessage.append(message).append("\n");
    }

    public void logWarnAndBuildFinalMessage(StringBuilder message, List<String> listOfAdditionalData,
                                            StringBuilder finalMessage) {
        if (listOfAdditionalData != null) {
            for (String currentAdditionalData : listOfAdditionalData) {
                message.append(currentAdditionalData).append("\n");
            }
        }
        logger.warn(message);
        finalMessage.append(message).append("\n");
    }

    public String getMapKeysAsCsvHeaderRow(Map<String, String> map, String separator) {
        StringBuilder headerRow = new StringBuilder();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            headerRow.append(entry.getKey()).append(separator);
        }
        return utils.removeLastSequenceOccurrence(headerRow.toString(), separator);
    }

    public String getMapValuesAsCsvRow(Map<String, String> map, String separator) {
        StringBuilder valuesRow = new StringBuilder();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            valuesRow.append(entry.getValue()).append(separator);
        }
        return utils.removeLastSequenceOccurrence(valuesRow.toString(), separator);
    }

    public String getAlertListAsCsvContent(List<AlertCheckEntry> alertCheckEntryList, String separator) {
        if (alertCheckEntryList.size() > 0) {
            ArrayList<String> contentList = new ArrayList<>();
            contentList.add(getMapKeysAsCsvHeaderRow(alertCheckEntryList.get(0).getAlertCheckEntryDataAsMap(),
                    separator));
            for (AlertCheckEntry alertCheckEntry : alertCheckEntryList) {
                contentList.add(getMapValuesAsCsvRow(alertCheckEntry.getAlertCheckEntryDataAsMap(), separator));
            }
            return utils.getListAsSingleMultilineValue(contentList);
        } else {
            return null;
        }
    }

    public String insertOrderRowToCsvContent(String content, String separator, boolean headersExist,
                                             String nameOfOrderColumn) {
        content = content.trim();
        String newLineChar = "\n";
        int rowsNumber = countPhraseOccurrencesInText(content, newLineChar) + 1;
        ArrayList<String> rows;

        if (headersExist) {
            content = nameOfOrderColumn + separator + content;
            rows = utils.generateNumberList(1, rowsNumber - 1);
            for (String rowNo : rows) {
                content = utils.replaceNthPhraseOccurrence(content, newLineChar, Integer.parseInt(rowNo),
                        newLineChar + rowNo + separator);
            }
        } else {
            content = "1" + separator + content;
            rows = utils.generateNumberList(2, rowsNumber);
            for (String rowNo : rows) {
                content = utils.replaceNthPhraseOccurrence(content, newLineChar, Integer.parseInt(rowNo),
                        newLineChar + rowNo + separator);
            }
        }
        return content;
    }

    public static int countPhraseOccurrencesInText(String text, String phrase) {
        int counter = 0;
        int index = text.indexOf(phrase);

        while (index != -1) {
            counter++;
            index = text.indexOf(phrase, index + 1);
        }

        return counter;
    }

    public LinkedHashMap<String, LinkedHashMap<String, String>> setParsedFileColumnsOrderTo(
            String[] headersNewOrder, LinkedHashMap<String, LinkedHashMap<String, String>> fileParsedToMap) {
        for (Map.Entry<String, LinkedHashMap<String, String>> entry : fileParsedToMap.entrySet()) {
            LinkedHashMap<String, String> newOrderedRow = new LinkedHashMap<>();
            for (String header : headersNewOrder) {
                newOrderedRow.put(header, entry.getValue().get(header));
            }
            fileParsedToMap.put(entry.getKey(), newOrderedRow);
        }
        return fileParsedToMap;
    }

    public void setFileColumnsOrderTo(String localPath, String fileName, String separator, String fileRowIdName,
                                      String[] headersNewOrder) {
        LinkedHashMap<String, LinkedHashMap<String, String>> fileParsedToMap =
                parseFileWithHeadersToMap(localPath, fileName, separator, fileRowIdName);
        LinkedHashMap<String, LinkedHashMap<String, String>> newFileMapWithOrderedKeys = setParsedFileColumnsOrderTo(
                headersNewOrder, fileParsedToMap);
        String newFileContent = createCsvFileContentFromMappedData(newFileMapWithOrderedKeys, separator, true);
        createNewTextFile(localPath, fileName, newFileContent);
    }

    public String createCsvFileContentFromMappedData(
            LinkedHashMap<String, LinkedHashMap<String, String>> mappedFileData, String separator,
            boolean withHeadersRow) {
        ArrayList<String> finalFileContent = new ArrayList<>();
        if (withHeadersRow) {
            String headersRow = getMapKeysAsCsvHeaderRow(utils.getFirstEntry(mappedFileData).getValue(), separator);
            finalFileContent.add(headersRow);
        }
        for (Map.Entry<String, LinkedHashMap<String, String>> entry : mappedFileData.entrySet()) {
            String csvValuesRow = getMapValuesAsCsvRow(entry.getValue(), separator);
            finalFileContent.add(csvValuesRow);
        }
        return utils.getListAsSingleMultilineValue(finalFileContent);
    }

    public Map<AlertCheckEntry, String> compareAlertCheckFromListWithOtherOnesFromSameList(AlertCheckEntry
                                                                                                   alertCheckEntry,
                                                                                           List<AlertCheckEntry>
                                                                                                   alertCheckEntryList,
                                                                                           String alertFieldToCompare) {
        String difference;
        Map<AlertCheckEntry, String> differences = new HashMap<>();
        String fieldValueOfAlert = null;
        String fieldValueOfAlertFromList = null;
        for (AlertCheckEntry alertCheckEntryFromList : alertCheckEntryList) {
            if (alertCheckEntry != alertCheckEntryFromList) {
                switch (alertFieldToCompare) {
                    case "Check Name":
                        fieldValueOfAlert = alertCheckEntry.getCheckName();
                        fieldValueOfAlertFromList = alertCheckEntryFromList.getCheckName();
                        break;
                    case "AlertCheckEntry Id":
                        break;
                    case "Status":
                        break;
                    case "Number Of Matches":
                        break;
                    case "Type/SubType":
                        break;
                    case "Action In AuditLog":
                        break;
                    case "Action Not In AuditLog":
                        break;
                    case "Match Score":
                        break;
                    case "Subject Name":
                        break;
                    case "Subject Id":
                        break;
                    case "List Name":
                        break;
                    case "All Match Data":
                        break;
                    case "Source System":
                        break;
                    default:
                        logger.error("NO SUCH ALERT FIELD");
                        break;
                }
                assert fieldValueOfAlert != null;
                difference = compareStringsAndGetDifferenceAsSubtractionResult(fieldValueOfAlert,
                        fieldValueOfAlertFromList);
                if (!difference.equals("")) {
                    if (fieldValueOfAlert.length() < fieldValueOfAlertFromList.length()) {
                        differences.put(alertCheckEntryFromList, difference);
                    } else {
                        differences.put(alertCheckEntry, difference);
                    }
                }
            }
        }
        return differences;
    }

    public String compareStringsAndGetDifferenceAsSubtractionResult(String s1, String s2) {
        String subtractionResult = "-1";
        if (s1.contains(s2)) {
            subtractionResult = s1.substring(0, s1.indexOf(s2))
                    + s1.substring(s1.indexOf(s2) + s2.length(), s1.indexOf(s2) + s1.length());
        } else if (s2.contains(s1)) {
            subtractionResult = s2.substring(0, s2.indexOf(s1))
                    + s2.substring(s2.indexOf(s1) + s1.length(), s2.indexOf(s1) + s2.length());
        }
        return subtractionResult;
    }

    public boolean verifyDbDataOfAllGeneratedRealTimeAlerts(String fileName) throws Exception {
        StringBuilder message = new StringBuilder("===== VERIFICATION OF DB DATA FOR REAL TIME ALERTS GENERATED from "
                + "file '" + fileName + "' =====");
        String localMessage = "";
        message.append("The conditions we want to meet for each alert: \n"
                + "  1. 'All match data' contains every check field embedded in subjectID and each has the same value"
                + " as in the source Real Time Messages xml file \n"
                + "  2. 'Watchlist Index' is consistent with the embedded one in subjectID\n"
                + "  3. 'Check name' is consistent with the embedded one in subjectID (for I-Individual, C-Corporate)\n"
                + "  4. If subjectID contains 'NAA', we expect that 'Check Name' contains phrase 'against global "
                + "sanctions native aliases'\n"
                + "5. 'Match Reason' is consistent with the embedded one in subjectID\n"
                + "6. If SubjectId starts with '995' we expect that alert will not be generated\n");
        StringBuilder finalMessage = new StringBuilder();
        logInfoAndBuildFinalMessage(message, null, finalMessage);

        LinkedHashMap<String, LinkedHashMap<String, String>> rtMessagesFileData = scenarioDataContainer.getMapOfMaps(
                "rtMessagesDataFromFile");
        List<String> subjectIdListFromRtMessagesFile = getListOfCustomersIdsFromRtMessagesXmlFile(rtMessagesFileData);
        List<AlertCheckEntry> alertsDataFromDb = new ArrayList<>(scenarioDataContainer.getAlertCheckEntries());
        List<String> alreadyVerifiedSubjectIds = new ArrayList<>();
        boolean verificationResult = true;
        List<AlertCheckEntry> alertCheckEntriesWithSameSubjectId;

        for (String currentSubjectId : subjectIdListFromRtMessagesFile) {
            List<String> currentAllMatchDataList = new ArrayList<>();
            List<String> currentWatchlistIdList = new ArrayList<>();
            List<String> currentCheckNameList = new ArrayList<>();
            logInfoAndBuildFinalMessage(new StringBuilder("\n --- Subject ID: \"" + currentSubjectId
                    + "\" - checking the associated RT alert ---"), null, finalMessage);
            finalMessage.append("\n---\n");
            String messageFromAllMatchDataCheck = "";
            String messageFromMatchReasonCheck = "";

            if (!alreadyVerifiedSubjectIds.contains(currentSubjectId)) {
                alreadyVerifiedSubjectIds.add(currentSubjectId);
                alertCheckEntriesWithSameSubjectId = extractListOfAlertChecksWithSameSubjectId(alertsDataFromDb,
                        currentSubjectId);
                if (!currentSubjectId.startsWith("995")) {
                    if (alertCheckEntriesWithSameSubjectId.size() > 0) {
                        Iterator<AlertCheckEntry> iterator = alertCheckEntriesWithSameSubjectId.iterator();
                        while (iterator.hasNext()) {
                            AlertCheckEntry nextAlertCheckEntry = iterator.next();
                            String corporateIndividual = getInformationFromSubjectId(currentSubjectId,
                                    "individualCorporate");

                            if (!doesAllMatchDataContainExpectedWatchlistFieldsNames(
                                    nextAlertCheckEntry.getAllMatchData(),
                                    nextAlertCheckEntry.getSubjectId())
                                    || !nextAlertCheckEntry.getCheckName().toLowerCase()
                                    .contains(corporateIndividual.equals("I") ? "individual" : "entity")) {
                                if (getInformationFromSubjectId(currentSubjectId, "watchlistFieldsCodes")
                                        .contains("NAA")) {
                                    if (!nextAlertCheckEntry.getCheckName().toLowerCase().contains(
                                            "against global sanctions native aliases")) {
                                        localMessage = "FAIL - 'Check name' for this entry does not"
                                                + " contain the phrase: 'against global sanctions native aliases'";
                                        nextAlertCheckEntry.setTestStatus(localMessage);
                                        iterator.remove();
                                        currentAllMatchDataList.add(nextAlertCheckEntry.getAllMatchData());
                                        currentCheckNameList.add(nextAlertCheckEntry.getCheckName());
                                        logInfoAndBuildFinalMessage(new StringBuilder(localMessage), null,
                                                finalMessage);
                                    }
                                } else {
                                    localMessage = "IGNORED - 'All match data' does not contain expected "
                                            + "Watchlist field names OR 'Check name' is not relevant "
                                            + "(Individual/Corporate)";
                                    nextAlertCheckEntry.setTestStatus(localMessage);
                                    iterator.remove();
                                    currentAllMatchDataList.add(nextAlertCheckEntry.getAllMatchData());
                                    currentCheckNameList.add(nextAlertCheckEntry.getCheckName());
                                }
                            }
                        }
                        boolean areAllMatchDataNamesOrCheckNameCorrect = alertCheckEntriesWithSameSubjectId.size() > 0;
                        boolean areValuesInAllMatchDataSameAsInFile = true;
                        boolean isMatchReasonValueAsExpected = true;
                        boolean isWatchlistIndexValueAsExpected = true;

                        if (alertCheckEntriesWithSameSubjectId.size() >= 1) {
                            String expectedWatchlistId = getInformationFromSubjectId(currentSubjectId, "watchlistId");
                            iterator = alertCheckEntriesWithSameSubjectId.iterator();
                            while (iterator.hasNext()) {
                                AlertCheckEntry nextAlertCheckEntry = iterator.next();
                                String watchlistIdFromAlert = utils.addZeroPrefixToGetTargetLength(
                                        nextAlertCheckEntry.getWatchlistIndex(), 7);
                                if (!watchlistIdFromAlert.equals(expectedWatchlistId)) {
                                    localMessage = "FAIL - 'watchlistId' in this database entry does not match "
                                            + "the value in the 'SubjectId'";
                                    nextAlertCheckEntry.setTestStatus(localMessage);
                                    iterator.remove();
                                    currentWatchlistIdList.add(watchlistIdFromAlert);
                                }
                            }
                            isWatchlistIndexValueAsExpected = alertCheckEntriesWithSameSubjectId.size() > 0;
                        }

                        if (alertCheckEntriesWithSameSubjectId.size() >= 1) {
                            iterator = alertCheckEntriesWithSameSubjectId.iterator();
                            while (iterator.hasNext()) {
                                AlertCheckEntry nextAlertCheckEntry = iterator.next();
                                List<String> resultOfAllMatchDataCheck
                                        = doesAllMatchDataContainExpectedValuesFromRtMessagesFile(
                                        nextAlertCheckEntry.getAllMatchData(), rtMessagesFileData.get(currentSubjectId),
                                        currentSubjectId);
                                boolean allMatchDataResult = Boolean.parseBoolean(resultOfAllMatchDataCheck.get(0));
                                messageFromAllMatchDataCheck = resultOfAllMatchDataCheck.get(1);
                                if (!allMatchDataResult) {
                                    localMessage = "FAIL - The values in 'All match data' do not match the values "
                                            + "in the input test file.";
                                    nextAlertCheckEntry.setTestStatus(localMessage);
                                    iterator.remove();
                                    currentAllMatchDataList.add(nextAlertCheckEntry.getAllMatchData());
                                }
                            }
                            areValuesInAllMatchDataSameAsInFile = alertCheckEntriesWithSameSubjectId.size() > 0;
                        }

                        if (alertCheckEntriesWithSameSubjectId.size() >= 1) {
                            iterator = alertCheckEntriesWithSameSubjectId.iterator();
                            while (iterator.hasNext()) {
                                AlertCheckEntry nextAlertCheckEntry = iterator.next();
                                List<String> resultOfReasonNameCheck
                                        = doesMatchReasonContainExpectedWatchlistFieldsNames(
                                        nextAlertCheckEntry.getMatchReason(), currentSubjectId);
                                boolean reasonNameResult = Boolean.parseBoolean(resultOfReasonNameCheck.get(0));
                                messageFromMatchReasonCheck = resultOfReasonNameCheck.get(1);
                                if (!reasonNameResult) {
                                    localMessage = "FAIL - 'Reason Name' does not contain expected values";
                                    nextAlertCheckEntry.setTestStatus(localMessage);
                                    iterator.remove();
                                }
                            }
                            isMatchReasonValueAsExpected = alertCheckEntriesWithSameSubjectId.size() > 0;
                        }

                        if (alertCheckEntriesWithSameSubjectId.size() > 1) {
                            iterator = alertCheckEntriesWithSameSubjectId.iterator();
                            while (iterator.hasNext()) {
                                AlertCheckEntry nextAlertCheckEntry = iterator.next();
                                Map<AlertCheckEntry, String> differences
                                        = compareAlertCheckFromListWithOtherOnesFromSameList(nextAlertCheckEntry,
                                        alertCheckEntriesWithSameSubjectId, "Check Name");
                                if (differences.size() > 0) {
                                    for (Map.Entry<AlertCheckEntry, String> singleDiff : differences.entrySet()) {
                                        if (singleDiff.getValue().equals(" SIC")) {
                                            localMessage = "IGNORED - 'SIC' in 'Check name' is the only thing "
                                                    + "that sets this entry apart from another. The other one "
                                                    + "has been marked as a SUCCESS";
                                            nextAlertCheckEntry.setTestStatus(localMessage);
                                            alertCheckEntriesWithSameSubjectId.remove(singleDiff.getKey());
                                        }
                                    }
                                }
                            }
                        }

                        if (alertCheckEntriesWithSameSubjectId.size() == 1) {
                            alertCheckEntriesWithSameSubjectId.get(0).setTestStatus("SUCCESS");
                            logInfoAndBuildFinalMessage(new StringBuilder("     OK! "), null,
                                    finalMessage);
                        } else if (alertCheckEntriesWithSameSubjectId.size() == 0) {
                            //all things that possibly caused the 0
                            if (!areAllMatchDataNamesOrCheckNameCorrect) {
                                currentAllMatchDataList.add("- Found 'Check name' entries: ");
                                currentAllMatchDataList.addAll(currentCheckNameList);
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> 'All Match Data' OR "
                                                + "'Check Name' does NOT meet requirements."
                                                + "\n- Found 'All match data' entries:\n"),
                                        currentAllMatchDataList, finalMessage);
                                verificationResult = false;
                            }
                            if (!areValuesInAllMatchDataSameAsInFile) {

                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> Any RT alert"
                                                + " associated with the subjectID has not 'All match data' values "
                                                + "as in CUSTOMERS file. \n- Message from 'All match data' check: \n"
                                                + messageFromAllMatchDataCheck + "\n"
                                                + "- Found 'All match data' entries:\n"),
                                        currentAllMatchDataList, finalMessage);
                                verificationResult = false;
                            }
                            if (!isMatchReasonValueAsExpected) {
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> Any BATCH alert"
                                                + " associated with the subjectID has not 'Reason name' value "
                                                + "that meets requirements. \n- Message from 'Reason name' check: \n"
                                                + messageFromMatchReasonCheck + "\n"
                                                + "- Found 'All match data' entries:\n"),
                                        currentAllMatchDataList, finalMessage);
                                verificationResult = false;
                            }
                            if (!isWatchlistIndexValueAsExpected) {
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> Any RT alert "
                                                + "associated with the subjectID does not match expected "
                                                + "'Watchlist Index' value embedded in the subjectId \n"
                                                + "- Found 'Watchlist Index' values for the SubjectId:\n"),
                                        currentWatchlistIdList,
                                        finalMessage);
                                verificationResult = false;
                            }
                        } else {
                            boolean areThereCnmAndNonCnmValues = AlertCheckEntry
                                    .doesAnyAlertCheckEntryOnListContainValueInField(
                                            alertCheckEntriesWithSameSubjectId, "Match Reason", "CNM")
                                    && AlertCheckEntry.doesAnyAlertCheckEntryOnListContainValueInField(
                                    alertCheckEntriesWithSameSubjectId, "Match Reason", "only (");

                            if (alertCheckEntriesWithSameSubjectId.size() == 2 && areThereCnmAndNonCnmValues) {
                                localMessage = "SUCCESS - 2 ENTRIES MEET CONDITIONS";
                            } else {
                                localMessage = "NOT ONLY THIS ENTRY MEETS THE TEST CONDITIONS";
                                logErrorAndBuildFinalMessage(new StringBuilder("  >>> ATTENTION >>> There is more than "
                                        + "one DB entry that meets preconditions for the alert associated with the  "
                                        + "SubjectId. Further verification of the alert aborted.\n(The SQL query "
                                        + " below returned too much entries for the SubjectId)\n"
                                        + scenarioDataContainer.getValue("justUsedSqlQuery")), null, finalMessage);
                                verificationResult = false;
                            }
                            for (AlertCheckEntry alertCheckEntry : alertCheckEntriesWithSameSubjectId) {
                                alertCheckEntry.setTestStatus(localMessage);
                            }
                        }
                    } else {
                        logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> Any RT alert associated with"
                                + " the subjectID does NOT exist in DB for this test run.\n"
                                + "(The SQL query below have not returned such alert)\n"
                                + scenarioDataContainer.getValue("justUsedSqlQuery")), null, finalMessage);
                        verificationResult = false;
                    }
                } else {
                    if (alertCheckEntriesWithSameSubjectId.size() > 0) {
                        localMessage = "This Alert Check Entry should NOT exist. Its SubjectId starts with '995'";
                        for (AlertCheckEntry alertCheckEntry : alertCheckEntriesWithSameSubjectId) {
                            alertCheckEntry.setTestStatus(localMessage);
                        }
                        logErrorAndBuildFinalMessage(new StringBuilder("  >>> BAD NEWS >>> " + localMessage + "\n"
                                + "(The SQL query below have returned such alert)\n"
                                + scenarioDataContainer.getValue("justUsedSqlQuery")), null, finalMessage);
                        verificationResult = false;
                    } else {
                        logInfoAndBuildFinalMessage(new StringBuilder("     OK!    - subjectId starts with '995' "
                                + "and any Alert Check Entry does not exist in DB"), null, finalMessage);
                    }
                }
            }
        }
        scenarioDataContainer.appendToTestFinalMessage(finalMessage);
        return verificationResult;
    }

    public boolean isExpectedAlertDataAndDataFromDbConsistent(List<Map<String, String>> listOfFieldMaps) {
        simpleSupport = new SimpleSupport();
        simpleSupport.setPhantomAlert(listOfFieldMaps);
        AlertCheckEntry phantomAlertToCompareCheckEntry = simpleSupport.getPhantomAlert();
        String currentSubjectId = phantomAlertToCompareCheckEntry.getSubjectId();
        List<AlertCheckEntry> alertsFromDbList = scenarioDataContainer.getAlertCheckEntries();
        if (alertsFromDbList.size() == 0) {
            logger.warn("Db alerts list is EMPTY - check if getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDate"
                    + "Specified() was performed properly");
        }
        boolean result = false;
        String finalMessage = "";
        for (AlertCheckEntry alertCheckEntryFromDb : alertsFromDbList) {
            int counter = 1;
            String corporateIndividual = getInformationFromSubjectId(currentSubjectId, "individualCorporate");
            if (!result && alertCheckEntryFromDb.getSubjectId().equals(phantomAlertToCompareCheckEntry.getSubjectId())
                    && doesAllMatchDataContainExpectedWatchlistFieldsNames(alertCheckEntryFromDb.getAllMatchData(),
                    alertCheckEntryFromDb.getSubjectId())
                    && alertCheckEntryFromDb.getCheckName().toLowerCase().contains(corporateIndividual.equals("I")
                    ? "individual" : "corporate")) {
                result = phantomAlertToCompareCheckEntry.getSubjectName().equals(alertCheckEntryFromDb
                        .getSubjectName());
                result = phantomAlertToCompareCheckEntry.getMatchScore().equals(alertCheckEntryFromDb.getMatchScore())
                        && result;
                result = phantomAlertToCompareCheckEntry.getListName().equals(alertCheckEntryFromDb.getListName())
                        && result;
                result = phantomAlertToCompareCheckEntry.getCheckName().equals(alertCheckEntryFromDb.getCheckName())
                        && result;
                result = phantomAlertToCompareCheckEntry.getAllMatchData().equals(alertCheckEntryFromDb
                        .getAllMatchData()) && result;
                result = phantomAlertToCompareCheckEntry.getSourceSystem().equals(alertCheckEntryFromDb
                        .getSourceSystem()) && result;

                finalMessage = finalMessage + "========= For alert [" + counter++ + "] for subject Id: "
                        + alertCheckEntryFromDb.getSubjectId() + " =========";
                if (!phantomAlertToCompareCheckEntry.getSubjectName().equals(alertCheckEntryFromDb.getSubjectName())) {
                    finalMessage = finalMessage + "\n<<< subject_name in DB is: \""
                            + alertCheckEntryFromDb.getSubjectName()
                            + "\"\n BUT should be:\n \"" + phantomAlertToCompareCheckEntry.getSubjectName() + "\" >>>";
                }
                if (!phantomAlertToCompareCheckEntry.getMatchScore().equals(alertCheckEntryFromDb.getMatchScore())) {
                    finalMessage = finalMessage + "\n<<< match_score in DB is: \""
                            + alertCheckEntryFromDb.getMatchScore()
                            + "\"\n BUT should be:\n \"" + phantomAlertToCompareCheckEntry.getMatchScore() + "\" >>>";
                }
                if (!phantomAlertToCompareCheckEntry.getListName().equals(alertCheckEntryFromDb.getListName())) {
                    finalMessage = finalMessage + "\n<<< list_name in DB is: \"" + alertCheckEntryFromDb.getListName()
                            + "\"\n BUT should be:\n \"" + phantomAlertToCompareCheckEntry.getListName() + "\" >>>";
                }
                if (!phantomAlertToCompareCheckEntry.getCheckName().equals(alertCheckEntryFromDb.getCheckName())) {
                    finalMessage = finalMessage + "\n<<< check_name in DB is: \"" + alertCheckEntryFromDb.getCheckName()
                            + "\"\n BUT should be:\n \"" + phantomAlertToCompareCheckEntry.getCheckName() + "\" >>>";
                }
                if (!phantomAlertToCompareCheckEntry.getAllMatchData().equals(alertCheckEntryFromDb
                        .getAllMatchData())) {
                    finalMessage = finalMessage + "\n<<< all_match_data in DB is: \""
                            + alertCheckEntryFromDb.getAllMatchData()
                            + "\"\n BUT should be:\n \"" + phantomAlertToCompareCheckEntry.getAllMatchData() + "\" >>>";
                }
                if (!phantomAlertToCompareCheckEntry.getSourceSystem().equals(alertCheckEntryFromDb
                        .getSourceSystem())) {
                    finalMessage = finalMessage + "\n<<< source_system in DB is: \""
                            + alertCheckEntryFromDb.getSourceSystem()
                            + "\"\n BUT should be: \n\"" + phantomAlertToCompareCheckEntry.getSourceSystem() + "\" >>>";
                }
            }
        }
        if (!result) {
            logger.warn(finalMessage);
            scenarioDataContainer.putValue("finalMessage", finalMessage);
        }
        return result;
    }

    public boolean isLastQaBuildDateAfterLastPutCustomersByBatch() {
        String lastQaBuildDate = scenarioDataContainer.getValue("dateOfLastQaBuild");
        String lastCustomersPutDate = readLocalFile(Config.getCustomerTestFilesPath() + File.separator
                + "lastCustomersPutDate.txt");
        return utils.compareTwoStringDates(lastCustomersPutDate, "yyyy-MM-dd hh:mm",
                lastQaBuildDate, "yyyy-MM-dd hh:mm") < 0;
    }

    public void mergeExistingFileWithNewContent(String filePath, String fileName, String contentToAdd) {
        String path = filePath + File.separator + fileName;
        StringBuilder content = new StringBuilder(readLocalFile(path));
        content.append("\n").append(contentToAdd);
        createNewTextFile(filePath, fileName, content.toString());
    }

    public String changeSomeCharsInSubjectIdToMakeItDifferent(String subjectId, String regex) {
        char currentLetter = subjectId.charAt(3);
        try {
            String nextLetter = utils.getNextAlphabetLetterFromSpecifiedRange(currentLetter, regex);
            if (nextLetter.matches(regex)) {
                subjectId = replaceSubstringOfValue(subjectId, 3, 4, nextLetter);
            } else if (String.valueOf(currentLetter).matches("[0-9]")) {
                int newValue = Integer.parseInt(String.valueOf(currentLetter)) + 1;
                if (newValue < 10) {
                    subjectId = replaceSubstringOfValue(subjectId, 3, 4,
                            Integer.toString(newValue));
                } else {
                    throw new RuntimeException("Cannot change the subjectId: " + subjectId
                            + " -> list of available replacement chars for the SubjectId has reached "
                            + "the end.");
                }
            }
        } catch (Exception e) {
            if (e.getMessage().contains("no next letter in specified range")) {
                subjectId = replaceSubstringOfValue(subjectId, 3, 4, "0");
            } else {
                throw new RuntimeException(e);
            }
        }
        return subjectId;
    }

    public String changeNumberInSubjectId(String subjectId) {
        int currentNumber = Integer.parseInt(subjectId.substring(4, 6));
        int nextNumber = currentNumber + 1 <= 99 ? currentNumber + 1 : -1;
        if (nextNumber == -1) {
            throw new RuntimeException("Next number consists of more than 2 digits");
        }
        try {
            subjectId = replaceSubstringOfValue(subjectId, 4, 6, String.valueOf(
                    nextNumber < 10 ? "0" + nextNumber : nextNumber));
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        return subjectId;
    }

    public void changeSubjectsIdsInCustomerFileIfWereAlreadyUsed(String customerTestFileName, String
            fileWithUsedIds)
            throws Exception {
        String customersPath = Config.getCustomerTestFilesPath();
        List<String> listOfIdsToVerify = getListOfCustomersIdsFromCustomersFile(customerTestFileName);
        String alreadyUsedIds = readLocalFile(customersPath + File.separator + fileWithUsedIds);

        if (listOfIdsToVerify.size() > 0) {
            List<String> finalFileContent = new ArrayList<>();

            for (int i = 0; i < listOfIdsToVerify.size(); i++) {
                String subjectIdForPotentialUpdate = listOfIdsToVerify.get(i);
                String currentLetterFromId = String.valueOf(subjectIdForPotentialUpdate.charAt(3));
                while (alreadyUsedIds.contains(subjectIdForPotentialUpdate) || currentLetterFromId.equals("A")) {
                    subjectIdForPotentialUpdate = changeSomeCharsInSubjectIdToMakeItDifferent(
                            subjectIdForPotentialUpdate, "[M-Z]");
                    currentLetterFromId = String.valueOf(subjectIdForPotentialUpdate.charAt(3));
                }

                LinkedHashMap<String, String> singleRow = getRowFromTestFile(i, EntityType.CUSTOMER,
                        customerTestFileName);
                singleRow = changeColumnValueInRowAndGetUpdatedOne(singleRow, "CustomerSourceUniqueId",
                        subjectIdForPotentialUpdate);
                singleRow = changeColumnValueInRowAndGetUpdatedOne(singleRow, "CustomerSourceRefId",
                        subjectIdForPotentialUpdate);
                String singleRowAfterPotentialUpdate = buildTestFileRowFromMappedData(singleRow);
                finalFileContent.add(singleRowAfterPotentialUpdate);
                if (!listOfIdsToVerify.get(i).equals(subjectIdForPotentialUpdate)) {
                    logger.info(">>> SubjectId: '" + listOfIdsToVerify.get(i) + "' from file: '" + customerTestFileName
                            + "'was already used and has been UPDATED to: '" + subjectIdForPotentialUpdate + "' <<<");
                }
            }
            createNewTextFile(customersPath, customerTestFileName,
                    utils.getListAsSingleMultilineValue(finalFileContent));
        } else {
            logger.error(" >>> File: '" + customerTestFileName + "' is EMPTY <<<");
            throw new Exception(" >>> File: ' + customerTestFileName + ' is EMPTY <<< ");
        }
    }

    public String getSpecifiedTestFilesLocalPath(String localTestFilesName) {
        switch (localTestFilesName) {
            case "CUSTOMERS":
                return Config.getCustomerTestFilesPath();
            case "SQL queries":
                return Config.getSqlQueriesFolderPath();
            case "Batchwatch CUSTOMERS":
                return Config.getBatchwatchCustomerTestFilesPath();
            case "WATCHLIST":
                return Config.getWatchlistTestFilesPath();
            case "Batch Alerts History":
                return Config.getBatchAlertsHistoryFilesPath();
            case "Batchwatch Alerts History":
                return Config.getBatchwatchAlertsHistoryFilesPath();
            case "RT Alerts History":
                return Config.getRtAlertsHistoryFilesPath();
            case "Screenshots":
                return Config.getScreenshotsFilesPath();
            case "Environment Dependent Data":
                return Config.getEnvironmentDependentDataFolderPath();
            case "Environment":
                return Config.getEnvironmentFolderPath();
            case "Temporary data":
                return Config.getTemporaryDataFolderPath();
            case "Insurance AML Detection":
                return Config.getInsuranceAmlDetectionFilesPath();
            default:
                return null;
        }
    }

    public void writeToConsoleZurichGroupsNames() {
        String[] list = {
                "ES_S_SAB", "SG_S_PRE", "ME_S_GEMS", "MX_SIVI_UL", "MX_SABE_UL", "ZN_SR_SF", "GB_SR_GW"
        };

        for (String name : list) {
            System.out.println(name + "_CMPLNC_PRD");
            System.out.println(name + "_CMPLNC_STG");
            System.out.println(name + "_CMPLNC_UAT");
            System.out.println(name + "_INVSTGTR_PRD");
            System.out.println(name + "_INVSTGTR_STG");
            System.out.println(name + "_INVSTGTR_UAT");
        }
    }

    public void removeZurichGroupsNames() {
        String[] list = {"FI_P_ZHA",
                "FI_P_ZHD",
                "FI_P_ZHC",
                "NO_P_ZHA",
                "NO_P_ZHD",
                "NO_P_ZHC",
                "US_Ath_Mon",
                "US_FNWL_LC",
                "US_FNWL_CN",
                "US_FNWL_DR",
                "US_FASTD",
                "US_FNWL_IU",
                "US_FNWL_NB",
                "US_FNWL_DM",
                "US_FNWL_MM",
                "US_FNWL_SC",
                "AR_QBE_S",
                "HK_S_KN_P",
                "HK_KN_SC",
                "HK_KN_SC_P",
                "IM_SIN_ALT",
                "IM_SIN_RB",
                "GB_PL_TR",
                "DE_S_BNP",
                "MX_SABE_UL",
                "MX_SIVI_UL"};

        for (String name : list) {
            replaceSequenceInLocalFile(Config.getGroupsTestFilesFolderPath(), "zurichExpectedGroupsNames.txt",
                    name + "_CMPLNC_PRD", "");
            replaceSequenceInLocalFile(Config.getGroupsTestFilesFolderPath(), "zurichExpectedGroupsNames.txt",
                    name + "_CMPLNC_STG", "");
            replaceSequenceInLocalFile(Config.getGroupsTestFilesFolderPath(), "zurichExpectedGroupsNames.txt",
                    name + "_CMPLNC_UAT", "");
            replaceSequenceInLocalFile(Config.getGroupsTestFilesFolderPath(), "zurichExpectedGroupsNames.txt",
                    name + "_INVSTGTR_PRD", "");
            replaceSequenceInLocalFile(Config.getGroupsTestFilesFolderPath(), "zurichExpectedGroupsNames.txt",
                    name + "_INVSTGTR_STG", "");
            replaceSequenceInLocalFile(Config.getGroupsTestFilesFolderPath(), "zurichExpectedGroupsNames.txt",
                    name + "_INVSTGTR_UAT", "");
        }
    }

    public LinkedHashMap<String, LinkedHashMap<String, String>> parseFileWithHeadersToMap(String localPath,
                                                                                          String fileName,
                                                                                          String separator,
                                                                                          String fileRowIdName) {
        String fullPath = localPath + File.separator + fileName;
        File file = new File(fullPath);
        LinkedHashMap<String, LinkedHashMap<String, String>> resultMap = new LinkedHashMap<>();
        LinkedHashMap<String, String> singleRow;
        List<String> columnNamesList = new ArrayList<>();
        Scanner myReader;
        try {
            myReader = new Scanner(file, StandardCharsets.UTF_8);
            int i = 0;
            while (myReader.hasNext()) {
                String[] rowData = myReader.nextLine().split(separator, -1);
                if (i == 0) {
                    columnNamesList = List.of(rowData);
                } else {
                    singleRow = matchColumnNamesWithValues(columnNamesList, rowData);
                    resultMap.put(singleRow.get(fileRowIdName), singleRow);
                }
                i++;
            }
            return resultMap;
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public LinkedHashMap<String, String> matchColumnNamesWithValues(List<String> columnNameList, String[]
            valuesArray) {
        LinkedHashMap<String, String> resultMap = null;
        if (columnNameList.size() == valuesArray.length) {
            resultMap = new LinkedHashMap<>();
            for (int v = 0; v < columnNameList.size(); v++) {
                resultMap.put(columnNameList.get(v), valuesArray[v]);
            }
        } else {
            throw new RuntimeException(" Current subjectId: " + valuesArray[0] + " -> The size of the passed list of "
                    + "column names is different from the passed number of values.");
        }
        return resultMap;
    }

    public boolean doesLocalFileOrFolderExist(String localPath) {
        File fileOrFolder = new File(localPath);
        return fileOrFolder.exists();
    }

    public void copyExplicitFile(String sourceFilePath, String outputPath) {
        try {
            Files.copy(new File(sourceFilePath).toPath(), new File(outputPath).toPath(),
                    StandardCopyOption.REPLACE_EXISTING);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }
}