package com.netreveal.support;

import com.netreveal.support.pages.Alert;
import com.util.Config;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;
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
import java.nio.file.StandardCopyOption;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.*;

public class TestDataHandler {

    private static final Logger logger = LogManager.getLogger();
    private static TestDataHandler instance;
    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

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
                : scenarioDataContainer.getMapOfMaps("responseInfo").entrySet()) {
            atTransactionGroupIdList.add(responseInfoEntry.getValue().get("atTransactionGroupId"));
        }
        scenarioDataContainer.putList("atTransactionGroupIdList", atTransactionGroupIdList);
    }

    public boolean areGeneratedAlertsFromRtMessagesSavedInDbAsExpected() throws Exception {
        List<Alert> generatedAlertsDataFromDb = scenarioDataContainer.getAlerts();
        Map<String, Map<String, String>> expectedDataFromXmlRtMessage = scenarioDataContainer
                .getMapOfMaps("rtMessagesDataFromFile");
        boolean result = true;
        if (generatedAlertsDataFromDb.size() == expectedDataFromXmlRtMessage.size()) {
            for (Alert alert : generatedAlertsDataFromDb) {
                String currentSubjectId = alert.getSubjectId();

                String sourceXmlSubjectName = expectedDataFromXmlRtMessage.get(currentSubjectId)
                        .get("subject_name");
                String dbSubjectName = alert.getSubjectName();
                String sourceXmlSubjectTaxNumber = expectedDataFromXmlRtMessage.get(currentSubjectId)
                        .get("subject_tax_number");
                String dbAllMatchData = alert.getAllMatchData();
                String sourceXmlDeltaRecordFlag = expectedDataFromXmlRtMessage.get(currentSubjectId)
                        .get("delta_record_flag");
                String dbCheckName = alert.getCheckName();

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
        List<Alert> generatedAlertsDataFromDb = scenarioDataContainer.getAlerts();

        boolean result = true;
        if (generatedAlertsDataFromDb.size() == sourceXmlCustomersFileData.size()) {
            for (Alert alert : generatedAlertsDataFromDb) {
                String currentSubjectId = alert.getSubjectId();

                String sourceXmlSubjectName = sourceXmlCustomersFileData.get(currentSubjectId)
                        .get("CustomerName");
                String dbSubjectName = alert.getSubjectName();
                String sourceXmlSubjectTaxNumber = sourceXmlCustomersFileData.get(currentSubjectId)
                        .get("TaxNumber");
                String dbAllMatchData = alert.getAllMatchData();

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
        Alert phantomAlertToCompare = simpleSupport.getPhantomAlert();
        String currentSubjectId = phantomAlertToCompare.getSubjectId();
        List<Alert> alertsFromDbList = scenarioDataContainer.getAlerts();
        if (alertsFromDbList.size() == 0) {
            logger.warn("Db alerts list is EMPTY - check if getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDate"
                    + "Specified() was performed properly");
        }
        boolean result = false;
        StringBuilder finalMessage = new StringBuilder();
        for (Alert alertFromDb : alertsFromDbList) {
            int counter = 1;
            String corporateIndividual = getInformationFromSubjectId(currentSubjectId, "individualCorporate");
            if (!result && alertFromDb.getSubjectId().equals(phantomAlertToCompare.getSubjectId())
                    && doesAllMatchDataContainExpectedWatchlistFieldsNames(alertFromDb.getAllMatchData(),
                    alertFromDb.getSubjectId())
                    && alertFromDb.getCheckName().toLowerCase().contains(corporateIndividual.equals("I")
                    ? "individual" : "corporate")) {
                result = phantomAlertToCompare.getSubjectName().equals(alertFromDb.getSubjectName());
                result = phantomAlertToCompare.getMatchScore().equals(alertFromDb.getMatchScore()) && result;
                result = phantomAlertToCompare.getListName().equals(alertFromDb.getListName()) && result;
                result = phantomAlertToCompare.getCheckName().equals(alertFromDb.getCheckName()) && result;
                result = phantomAlertToCompare.getAllMatchData().equals(alertFromDb.getAllMatchData()) && result;
                result = phantomAlertToCompare.getSourceSystem().equals(alertFromDb.getSourceSystem()) && result;

                finalMessage.append("========= For alert [").append(counter).append("] for subject Id: ").append(alertFromDb.getSubjectId()).append(" =========");
                if (!phantomAlertToCompare.getSubjectName().equals(alertFromDb.getSubjectName())) {
                    finalMessage.append("\n<<< subject_name in DB is: \"").append(alertFromDb.getSubjectName()).append("\"\n BUT should be:\n \"").append(phantomAlertToCompare.getSubjectName()).append("\" >>>");
                }
                if (!phantomAlertToCompare.getMatchScore().equals(alertFromDb.getMatchScore())) {
                    finalMessage.append("\n<<< match_score in DB is: \"").append(alertFromDb.getMatchScore()).append("\"\n BUT should be:\n \"").append(phantomAlertToCompare.getMatchScore()).append("\" >>>");
                }
                if (!phantomAlertToCompare.getListName().equals(alertFromDb.getListName())) {
                    finalMessage.append("\n<<< list_name in DB is: \"").append(alertFromDb.getListName()).append("\"\n BUT should be:\n \"").append(phantomAlertToCompare.getListName()).append("\" >>>");
                }
                if (!phantomAlertToCompare.getCheckName().equals(alertFromDb.getCheckName())) {
                    finalMessage.append("\n<<< check_name in DB is: \"").append(alertFromDb.getCheckName()).append("\"\n BUT should be:\n \"").append(phantomAlertToCompare.getCheckName()).append("\" >>>");
                }
                if (!phantomAlertToCompare.getAllMatchData().equals(alertFromDb.getAllMatchData())) {
                    finalMessage.append("\n<<< all_match_data in DB is: \"").append(alertFromDb.getAllMatchData()).append("\"\n BUT should be:\n \"").append(phantomAlertToCompare.getAllMatchData()).append("\" >>>");
                }
                if (!phantomAlertToCompare.getSourceSystem().equals(alertFromDb.getSourceSystem())) {
                    finalMessage.append("\n<<< source_system in DB is: \"").append(alertFromDb.getSourceSystem()).append("\"\n BUT should be: \n\"").append(phantomAlertToCompare.getSourceSystem()).append("\" >>>");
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

    public static String extractTextFromPDF(String filePath) throws IOException {
        PDDocument document = null;
        try {
            File file = new File(filePath);
            document = PDDocument.load(file);
            PDFTextStripper pdfStripper = new PDFTextStripper();
            return pdfStripper.getText(document);
        } finally {
            if (document != null) {
                document.close();
            }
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
}