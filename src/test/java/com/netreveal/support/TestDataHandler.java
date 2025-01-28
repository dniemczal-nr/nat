package com.netreveal.support;

import com.netreveal.support.pages.AlertCheckEntry;
import com.util.Config;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.json.JSONObject;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;
import org.xml.sax.SAXException;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathExpressionException;
import javax.xml.xpath.XPathFactory;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.util.*;
import java.util.function.BiConsumer;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

/**
 * This class should gives methods to process any test data. Mostly it is to work with txt files and data.
 * In the future it should be separated into classes specialised in operations on txt, csv, custom formats like
 * and any format you need NetReveal CUSTOMERS.
 *
 * @author Bartosz Galazka (Poznan Office)
 */
public class TestDataHandler {

    private static final Logger logger = LogManager.getLogger();
    private static TestDataHandler instance;
    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    private DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();

    Utils utils = new Utils();

    public static TestDataHandler getInstance() {
        if (instance == null) {
            instance = new TestDataHandler();
        }
        return instance;
    }

    private NodeList getXmlNodesListByTagName(Element xmlRootElement) {
        NodeList list = xmlRootElement.getElementsByTagName("rfrecordspec");
        if (list.getLength() > 0) {
            return list;
        }
        return null;
    }

    public NodeList readEntityTypeSpecFile(EntityType entityType) {
        try {
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document document = builder.parse(new File(entityType.getSpecFilePath()));
            Element rootElement = document.getDocumentElement();
            return getXmlNodesListByTagName(rootElement);
        } catch (ParserConfigurationException | IOException | SAXException e) {
            throw new RuntimeException(e);
        }
    }

    public String guessDateFormat(String dateString) {
        SimpleDateFormat format12Hour = new SimpleDateFormat("MM/dd/yyyy, hh:mm:ss a");
        SimpleDateFormat format24Hour = new SimpleDateFormat("dd/MM/yyyy, HH:mm:ss");
        try {
            boolean containsAmPm = dateString.toLowerCase().contains("am") || dateString.toLowerCase().contains("pm");
            if (containsAmPm) {
                format12Hour.parse(dateString);
                return "MM/dd/yyyy, hh:mm:ss a";
            } else {
                format24Hour.parse(dateString);
                return "dd/MM/yyyy, HH:mm:ss";
            }
        } catch (ParseException e) {
            logger.error("Cannot recognize date format for: " + dateString);
            return null;
        }
    }

    public Date getDateForUser(String userLogin) {
        String userTimeZone = databaseDataHandler.getUserTimeZone(userLogin);
        logger.info(">>> Logged user timezone: " + userTimeZone);
        return getCurrentDateTimeInTimeZone(userTimeZone);
    }

    public Date getCurrentDateTimeInTimeZone(String timeZoneString) {
        try {
            ZoneId zoneId = ZoneId.of(timeZoneString);
            ZonedDateTime zonedDateTime = ZonedDateTime.now(zoneId);
            Calendar calendar = Calendar.getInstance();
            calendar.set(Calendar.YEAR, zonedDateTime.getYear());
            calendar.set(Calendar.MONTH, zonedDateTime.getMonthValue() - 1); // Calendar używa 0-based miesięcy
            calendar.set(Calendar.DAY_OF_MONTH, zonedDateTime.getDayOfMonth());
            calendar.set(Calendar.HOUR_OF_DAY, zonedDateTime.getHour());
            calendar.set(Calendar.MINUTE, zonedDateTime.getMinute());
            calendar.set(Calendar.SECOND, zonedDateTime.getSecond());
            calendar.set(Calendar.MILLISECOND, zonedDateTime.getNano() / 1_000_000);
            return calendar.getTime();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public LinkedHashMap<String, String[]> readEntityTypeTestFile(EntityType entityType, String fileName) {
        File file = getEntityTypeTestFile(entityType, fileName);
        LinkedHashMap<String, String[]> resultMap = new LinkedHashMap<>();
        Scanner myReader;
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
                logger.error("EntityType Id Name CANNOT be null.");
            }
        }
        return mappedData;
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

    public LinkedHashMap<String, String> getRowFromTestFile(int rowNo, EntityType entityType, String sourceFileName) {
        LinkedHashMap<String, String> rowToReturn = null;
        LinkedHashMap<String, LinkedHashMap<String, String>> mappedData
                = this.mapSpecFileColumnNamesWithTestFileData(entityType,
                sourceFileName);
        Iterator<Map.Entry<String, LinkedHashMap<String, String>>> iterator = mappedData.entrySet().iterator();
        int counter = 0;
        while (counter <= rowNo) {
            if (!iterator.hasNext()) {
                logger.info("There are no more rows in the file: '" + sourceFileName + "'");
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
        createNewFile(entityType.getDefaultTestFilesPath(), outputFileName, newFileContent.toString());
    }

    public File getEntityTypeTestFile(EntityType entityType, String fileName) {
        return new File(entityType.getDefaultTestFilesPath() + "/" + fileName);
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

    public void copyExplicitFile(String sourceFilePath, String outputPath) {
        try {
            Files.copy(new File(sourceFilePath).toPath(), new File(outputPath).toPath(),
                    StandardCopyOption.REPLACE_EXISTING);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public void createNewFile(String outputFilePath, String content) {
        createNewFile(".", outputFilePath, content);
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

    @SuppressWarnings("MismatchedQueryAndUpdateOfStringBuilder")
    public String getElementTextFromXmlByXpath(String xmlData, String xpath) {
        try {
            DocumentBuilderFactory factory =
                    DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();

            StringBuilder xmlStringBuilder = new StringBuilder();
            xmlStringBuilder.append("<?xml version = \"1.0\"?> <class> </class>");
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

    public List<String> isApiResponseOfProcessedRtMessagesAsExpected(Map<String, Map<String, String>> expectedResult,
                                                                     Map<String, Map<String, String>> realResult) {
        boolean finalResult = true;
        StringBuilder finalMessage = new StringBuilder();
        for (Map.Entry<String, Map<String, String>> entryOfExpectedResult : expectedResult.entrySet()) {
            String currentKey = entryOfExpectedResult.getKey();
            String expectedValue = entryOfExpectedResult.getValue().get("expected_response");
            String receivedValueForCurrentKey = realResult.get(currentKey).get("hitOrNot");
            if (!expectedValue.equals(receivedValueForCurrentKey)) {
                finalResult = false;
                String message = "Response from REST API is not as expected for RT messageId: " + currentKey
                        + " | >>>> expected: \""
                        + expectedValue + "\" BUT is \"" + receivedValueForCurrentKey + "\" <<<<";
                finalMessage.append("\n").append(message);
                logger.info(message);
            }
        }
        List<String> result = new ArrayList<>();
        result.add(finalMessage.toString());
        result.add(String.valueOf(finalResult));
        return result;
    }

    public void getAndStoreListOfAtTransactionGroupIdsFromResponseInfo() {
        List<String> atTransactionGroupIdList = new ArrayList<>();
        for (Map.Entry<String, Map<String, String>> responseInfoEntry
                : scenarioDataContainer.getMapFromTwoLevelMapsContainer("responseInfo").entrySet()) {
            atTransactionGroupIdList.add(responseInfoEntry.getValue().get("atTransactionGroupId"));
        }
        scenarioDataContainer.putList("atTransactionGroupIdList", atTransactionGroupIdList);
    }

    public boolean areGeneratedAlertsFromRtMessagesSavedInDbAsExpected() throws Exception {
        List<AlertCheckEntry> generatedAlertsDataFromDb = scenarioDataContainer.getAlertCheckEntries();
        Map<String, Map<String, String>> expectedDataFromXmlRtMessage = scenarioDataContainer
                .getMapFromTwoLevelMapsContainer("rtMessagesDataFromFile");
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

    public boolean areGeneratedAlertsInBatchProcessSavedInDbAsExpected(String customerFileName) {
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
            String dataSet = extractedFromSubjectIdInfoList[2];
            String watchlistFieldsCodes = extractedFromSubjectIdInfoList[3];
            String watchlistId = extractedFromSubjectIdInfoList[4];

            switch (infoName) {
                case "prefix" -> {
                    return prefix;
                }
                case "individualCorporate" -> {
                    return individualCorporate;
                }
                case "dataSet" -> {
                    return dataSet;
                }
                case "watchlistFieldsCodes" -> {
                    return watchlistFieldsCodes;
                }
                case "watchlistId" -> {
                    return watchlistId;
                }
                default -> logger.warn("No SUCH info to be returned from SubjectId");
            }
        } else {
            logger.warn("SubjectId is TOO SHORT");
        }
        return null;
    }

    public String getCaseStatusCode(String caseStatusName) {
        return switch (caseStatusName) {
            case "Under Investigation L2" -> "S_WLM_CA_056";
            case "Pending RFI" -> "S_WLM_CA_057";
            case "Block Proposed L2" -> "S_WLM_CA_058";
            case "Released L2" -> "S_WLM_CA_059";
            case "Block Investigation L3" -> "S_WLM_CA_060";
            case "Case QA" -> "S_WLM_CA_061";
            case "To Be Escalated To L3" -> "S_WLM_CA_062";
            case "Under Investigation L3" -> "S_WLM_CA_063";
            case "Released L3" -> "S_WLM_CA_064";
            case "Case QA L3" -> "S_WLM_CA_066";
            default -> {
                String message = "'" + caseStatusName + "' - no such status.";
                logger.error(message);
                throw new RuntimeException(message);
            }
        };
    }

    public String translateWatchlistFieldCodeToFieldName(String code) {
        switch (code) {
            case "NAM" -> {
                return "subject_name";
            }
            case "DOB" -> {
                return "subject_dob";
            }
            case "NAT" -> {
                return "subject_nationality";
            }
            case "ORI" -> {
                return "subject_country_of_origin";
            }
            case "RES" -> {
                return "subject_country_of_residence";
            }
            case "NID" -> {
                return "subject_national_id";
            }
            case "PID" -> {
                return "subject_passport_id";
            }
            case "TAX" -> {
                return "subject_tax_number";
            }
            case "SSN" -> {
                return "subject_tax_number";//same as for TAX, discussed with Blazej - not a bug
            }
            case "NAA", "XXX" -> {
                return null;
            }
            default -> {
                String message = "'" + code + "' - no such watchlist field code to translate.";
                logger.error(message);
                throw new RuntimeException(message);
            }
        }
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

    public String readLocalFile(String localFilePath) {
        InputStream inputStream;
        try {
            StringBuilder result = new StringBuilder();
            inputStream = new FileInputStream(localFilePath);
            Scanner s = new Scanner(inputStream);
            while (s.hasNextLine()) {
                result.append(s.nextLine()).append("\n");
            }
            inputStream.close();
            return result.toString().equals("") ? "" : result.toString();
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public List<String> readLocalFileAndGetNotEmptyRows(String localFilePath) {
        InputStream inputStream;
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

    public boolean isExpectedAlertDataAndDataFromDbConsistent(List<Map<String, String>> listOfFieldMaps) {
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setPhantomAlert(listOfFieldMaps);
        AlertCheckEntry phantomAlertToCompareCheckEntry = simpleSupport.getPhantomAlert();
        String currentSubjectId = phantomAlertToCompareCheckEntry.getSubjectId();
        List<AlertCheckEntry> alertsFromDbList = scenarioDataContainer.getAlertCheckEntries();
        if (alertsFromDbList.size() == 0) {
            logger.warn("Db alerts list is EMPTY - check if getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDate"
                    + "Specified() was performed properly");
        }
        boolean result = false;
        StringBuilder finalMessage = new StringBuilder();
        for (AlertCheckEntry alertCheckEntryFromDb : alertsFromDbList) {
            int counter = 1;
            String corporateIndividual = getInformationFromSubjectId(currentSubjectId, "individualCorporate");
            if (!result && alertCheckEntryFromDb.getSubjectId().equals(phantomAlertToCompareCheckEntry.getSubjectId())
                    && doesAllMatchDataContainExpectedWatchlistFieldsNames(alertCheckEntryFromDb.getAllMatchData(),
                    alertCheckEntryFromDb.getSubjectId())
                    && alertCheckEntryFromDb.getCheckName().toLowerCase().contains(corporateIndividual.equals("I")
                    ? "individual" : "corporate")) {
                result = phantomAlertToCompareCheckEntry.getSubjectName().equals(alertCheckEntryFromDb.getSubjectName());
                result = phantomAlertToCompareCheckEntry.getMatchScore().equals(alertCheckEntryFromDb.getMatchScore()) && result;
                result = phantomAlertToCompareCheckEntry.getListName().equals(alertCheckEntryFromDb.getListName()) && result;
                result = phantomAlertToCompareCheckEntry.getCheckName().equals(alertCheckEntryFromDb.getCheckName()) && result;
                result = phantomAlertToCompareCheckEntry.getAllMatchData().equals(alertCheckEntryFromDb.getAllMatchData()) && result;
                result = phantomAlertToCompareCheckEntry.getSourceSystem().equals(alertCheckEntryFromDb.getSourceSystem()) && result;

                finalMessage.append("========= For alert [").append(counter).append("] for subject Id: ").append(alertCheckEntryFromDb.getSubjectId()).append(" =========");
                if (!phantomAlertToCompareCheckEntry.getSubjectName().equals(alertCheckEntryFromDb.getSubjectName())) {
                    finalMessage.append("\n<<< subject_name in DB is: \"").append(alertCheckEntryFromDb.getSubjectName()).append("\"\n BUT should be:\n \"").append(phantomAlertToCompareCheckEntry.getSubjectName()).append("\" >>>");
                }
                if (!phantomAlertToCompareCheckEntry.getMatchScore().equals(alertCheckEntryFromDb.getMatchScore())) {
                    finalMessage.append("\n<<< match_score in DB is: \"").append(alertCheckEntryFromDb.getMatchScore()).append("\"\n BUT should be:\n \"").append(phantomAlertToCompareCheckEntry.getMatchScore()).append("\" >>>");
                }
                if (!phantomAlertToCompareCheckEntry.getListName().equals(alertCheckEntryFromDb.getListName())) {
                    finalMessage.append("\n<<< list_name in DB is: \"").append(alertCheckEntryFromDb.getListName()).append("\"\n BUT should be:\n \"").append(phantomAlertToCompareCheckEntry.getListName()).append("\" >>>");
                }
                if (!phantomAlertToCompareCheckEntry.getCheckName().equals(alertCheckEntryFromDb.getCheckName())) {
                    finalMessage.append("\n<<< check_name in DB is: \"").append(alertCheckEntryFromDb.getCheckName()).append("\"\n BUT should be:\n \"").append(phantomAlertToCompareCheckEntry.getCheckName()).append("\" >>>");
                }
                if (!phantomAlertToCompareCheckEntry.getAllMatchData().equals(alertCheckEntryFromDb.getAllMatchData())) {
                    finalMessage.append("\n<<< all_match_data in DB is: \"").append(alertCheckEntryFromDb.getAllMatchData()).append("\"\n BUT should be:\n \"").append(phantomAlertToCompareCheckEntry.getAllMatchData()).append("\" >>>");
                }
                if (!phantomAlertToCompareCheckEntry.getSourceSystem().equals(alertCheckEntryFromDb.getSourceSystem())) {
                    finalMessage.append("\n<<< source_system in DB is: \"").append(alertCheckEntryFromDb.getSourceSystem()).append("\"\n BUT should be: \n\"").append(phantomAlertToCompareCheckEntry.getSourceSystem()).append("\" >>>");
                }
            }
        }
        if (!result) {
            logger.warn(finalMessage.toString());
            scenarioDataContainer.putValue("finalMessage", finalMessage.toString());
        }
        return result;
    }

    public String getSpecifiedTestFilesLocalPath(String localTestFilesName) {
        return switch (localTestFilesName) {
            case "CUSTOMERS" -> Config.getCustomerTestFilesPath();
            case "Batch Alerts History" -> Config.getBatchAlertsHistoryFilesPath();
            case "SQL queries" -> Config.getSqlQueriesFolderPath();
            case "Batchwatch CUSTOMERS" -> Config.getBatchwatchCustomerTestFilesPath();
            case "Delta Detection" -> Config.getDeltaDetectionFolderPath();
            default -> null;
        };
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


    public String[] getLineAndRemoveItFromString(String input, int lineNumber) {
        List<String> lines = new ArrayList<>(Arrays.asList(input.split("\n")));
        String removedLine = lines.remove(lineNumber);
        String updatedString = String.join("\n", lines);
        return new String[]{removedLine, updatedString};
    }

    public List<String> getListOfCustomerIdsFromCustomerFile() {
        return null; // TODO
    }

    @SuppressWarnings("unused")
    public String getColumnValueFromTestFileRow(String newTestFileName) {
        return null; // TODO
    }

    public void copyTestFileRowChangingColumnValueInSpecifiedRow() {

    }

    public void getAndStoreExpectedRtMessagesResultsFromFile() {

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

    public ArrayList<String> extractColumnValuesAsOrderedList(String filePath, String columnName, String separator)
            throws IOException {
        ArrayList<String> columnValues = new ArrayList<>();
        BufferedReader reader = new BufferedReader(new FileReader(filePath));

        String line;
        boolean header = true;
        int columnIndex = -1;

        while ((line = reader.readLine()) != null) {
            String[] columns = line.split(separator);

            if (header) {
                header = false;
                for (int i = 0; i < columns.length; i++) {
                    if (columns[i].trim().equals(columnName)) {
                        columnIndex = i;
                        break;
                    }
                }
                continue;
            }

            if (columnIndex != -1 && columns.length > columnIndex) {
                columnValues.add(columns[columnIndex].trim());
            }
        }

        reader.close();
        return columnValues;
    }

    public LinkedHashMap<String, String> verifyNewDbDataOfAllGeneratedBatchAlerts(
            String customersFileName, String expectedResultsFileName) throws Exception {

        LinkedHashMap<String, LinkedHashMap<String, String>> mappedExpectedResults = parseFileWithHeadersToMap(
                Config.getCustomerTestFilesPath(), expectedResultsFileName, "|", "SubjectId");
        LinkedHashMap<String, LinkedHashMap<String, String>> mappedCustomersFile
                = mapSpecFileColumnNamesWithTestFileData(EntityType.CUSTOMER, customersFileName);
        boolean doExpectedResultsAndCustomersFileHaveSameSubjectIds
                = utils.doMapsHaveSameKeysInOrder(mappedExpectedResults, mappedCustomersFile);
        List<AlertCheckEntry> alertsDataFromDb = new ArrayList<>(scenarioDataContainer.getAlertCheckEntries());

        if (doExpectedResultsAndCustomersFileHaveSameSubjectIds) {
            //iteruję rownolegle po wierszach expected results i CUSTOMERS
            for (Map.Entry<String, LinkedHashMap<String, String>> singleRowEntry : mappedExpectedResults.entrySet()) {
                String subjectIdFromExpectedResults = singleRowEntry.getKey();
                LinkedHashMap<String, String> expResultsFileSingleRowData = singleRowEntry.getValue();
                String expectedResult = expResultsFileSingleRowData.get("expectedResult");

                for (Map.Entry<String, LinkedHashMap<String, String>> singleCustomerRowEntry
                        : mappedCustomersFile.entrySet()) {
                    //dorob uzycie metody  utils.doAllSubMapsContainKey()
                    // zeby sprawdzic ze wiersz w customers wgl zawiera pola z oczekwianych resultatow.
                    // ->Ustalic nazewnictwo kolumn tj matchowanie nazw pól checkow w DB z nazwami w CUSTOMERS
                    // zrobic spis co bylo do zrobienia i przemyslenia w tym wszystkim co robie w tej metodzie


                    //tu mam slowny wynik oczekwiany dostepny dla tego wiersza, mam dostepne wszystkie pola
                    //CUSTOMERS dla tego wiersza i tu bede: sprawdzal jakich pol dotyczy expectedResult, wyciagal
                    // wartosci tych pol z CUSTOMERs i sprawdzal czy alert dotyczy tych pol.
                    // Potrzebuje tu juz wyciagnac teraz dane z DB. Czyli wiele wpisow to bedzie dla jednego alertu
                    //- stad wczesniej robilem sito.
                    // To teraz trzeba tu wziac wszystkie wpisy dot. tego subjectId na warsztat
                    // i ich wszystkie all checks - i sprawdzic czy są zgodne. Najlatwiej chatem? Czyli w exp result mam
                    //np. A*"pole DOB oraz NAME ma sie pokrywac z wartoscią w CUSTOMERS". Inaczej mowiac - chacie mowie
                    //Ci A*, zobacz czy wsrod wpisow B*(wylistowane checki) znajduje sie choc jeden ktory caly spelnia
                    //te warunki i powiedz zwroc ktory to
                }
            }

        } else {
            throw new RuntimeException("File with expected results does not contain same SubjectIds and their order as"
                    + "source CUSTOMERS file");
        }

        StringBuilder message = new StringBuilder("===== VERIFICATION TEST OF DB DATA FOR BATCH ALERTS GENERATED ON "
                + readLocalFile(Config.getCustomerTestFilesPath() + File.separator
                + "lastCustomersPutDate.txt"));
        String localMessage = "";
        message = new StringBuilder(message.toString().replace("\n", "") + " =====" + "\n");
        message.append("The conditions we want to meet for each alert: \n"
                + "  1. 'All match data' contains every check field embedded in subjectID and it has the same value");
        StringBuilder finalMessage = new StringBuilder();
        logInfoAndBuildFinalMessage(message, null, finalMessage);

        boolean verificationResult = true;
        List<AlertCheckEntry> alertCheckEntriesWithSameSubjectId;

        List<String> subjectIdListFromFileUploadedByBatch = getListOfCustomersIdsFromCustomersFile(customersFileName);
        List<String> alreadyVerifiedSubjectIds = new ArrayList<>();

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
                                        mappedCustomersFile.get(currentSubjectId), currentSubjectId);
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

    public String translateCountryCodeToCountryName(String countryCode) {
        LinkedHashMap<String, String> countryCodesAndNamesMap
                = databaseDataHandler.getMapOfCountryCodesAndNamesFromDb();
        String result = countryCodesAndNamesMap.get(countryCode);
        return result != null ? result : "Country for country code '" + countryCode + "' not found. The code does not "
                + "exist in country table in DB or there is query syntax error. Check Console Output log.";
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

    /**
     * Modifies the given map by appending values to the specified column.
     *
     * @param mappedInputTxt  A map where keys are {@code uniqueRowIdFromInputFile}, and values are nested maps
     *                        with the column name as the key and the column value as the value.
     * @param newValues       A map containing values to append; keys correspond to uniqueRowIdFromInputFile.
     * @param columnName      The name of the column to which values from {@code newValues} will be appended.
     * @param separatorString The separator to use between the current column value and the value from {@code newValues}.
     * @return The updated {@code mappedInputTxt} map.
     */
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
                                // Dodaj inne pola
                                subjectJson.put("alertCheckEntry_" + (i + 1), entryJson);
                            }
                            return subjectJson.toString();
                        }
                ));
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

    public void setFileColumnsToNewOrder(String localPath, String fileName, String separator, String fileRowIdName,
                                         String[] headersNewOrder) {
        LinkedHashMap<String, LinkedHashMap<String, String>> fileParsedToMap =
                parseFileWithHeadersToMap(localPath, fileName, separator, fileRowIdName);
        LinkedHashMap<String, LinkedHashMap<String, String>> newFileMapWithOrderedKeys = setParsedFileColumnsToNewOrder(
                headersNewOrder, fileParsedToMap);
        String newFileContent = createCsvFileContentFromMappedData(newFileMapWithOrderedKeys, separator, true);
        createNewFile(localPath, fileName, newFileContent);
    }

    public LinkedHashMap<String, LinkedHashMap<String, String>> setParsedFileColumnsToNewOrder(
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

    public LinkedHashMap<String, LinkedHashMap<String, String>> parseFileWithHeadersToMap(String localPath,
                                                                                          String fileName,
                                                                                          String separator,
                                                                                          String fileRowIdName) {
        separator = separator.equals("|") ? "\\|" : separator;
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

    public String createCsvFileContentFromMappedData(
            LinkedHashMap<String, LinkedHashMap<String, String>> mappedFileData, String separator,
            boolean withHeadersRow) {
        ArrayList<String> finalFileContent = new ArrayList<>();
        if (withHeadersRow) {
            String headersRow = getMapKeysAsCsvHeaderRow(utils.getFirstMapEntry(mappedFileData).getValue(), separator);
            finalFileContent.add(headersRow);
        }
        for (Map.Entry<String, LinkedHashMap<String, String>> entry : mappedFileData.entrySet()) {
            String csvValuesRow = getMapValuesAsCsvRow(entry.getValue(), separator);
            finalFileContent.add(csvValuesRow);
        }
        return utils.getListAsSingleMultilineValue(finalFileContent);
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

    /**
     * Converts an existing text file to a new csv file with a specified delimiter.
     *
     * @param inputDirectory  The directory where the input file is located.
     * @param inputFileName   The name of the existing input file.
     * @param outputDirectory The directory where the output file will be created.
     * @param outputFileName  The name of the new file to be created.
     * @param delimiter       The delimiter to be used in the output file.
     * @author Bartosz Galazka (Poznan Office)
     */
    public static void convertFileToCsv(String inputDirectory, String inputFileName,
                                        String outputDirectory, String outputFileName, String delimiter) {
        try {
            Path inputFilePath = Paths.get(inputDirectory, inputFileName);
            List<String> lines = Files.readAllLines(inputFilePath);
            Path outputFilePath = Paths.get(outputDirectory, outputFileName);

            try (BufferedWriter writer = new BufferedWriter(new FileWriter(outputFilePath.toFile()))) {
                for (String line : lines) {
                    String[] fields = line.split("\\s+");
                    writer.write(String.join(delimiter, fields));
                    writer.newLine();
                }
                logger.info("File successfully converted: " + outputFilePath);
            }

        } catch (IOException e) {
            logger.info("Error processing the file: " + e.getMessage());
        }
    }

    public static <K, V> void processMap(Map<K, V> map, BiConsumer<K, V> worker) {
        for (Map.Entry<K, V> entry : map.entrySet()) {
            worker.accept(entry.getKey(), entry.getValue());
        }
    }
}