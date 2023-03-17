package com.netreveal.support;

import com.netreveal.support.pages.Alert;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;
import org.xml.sax.SAXException;

import java.io.*;

import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.*;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathExpressionException;
import javax.xml.xpath.XPathFactory;

//FORBEASTCORE
public class TestDataHandler {

    private static final Logger logger = LogManager.getLogger();
    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    private NodeList getXmlNodesListByTagName(String tagName, Element xmlRootElement) {
        NodeList list = xmlRootElement.getElementsByTagName(tagName);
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
            return getXmlNodesListByTagName("rfrecordspec", rootElement);
        } catch (ParserConfigurationException | IOException | SAXException e) {
            throw new RuntimeException(e);
        }
    }

    public LinkedHashMap<String, String[]> readEntityTypeTestFile(EntityType entityType, String fileName) {
        File file = getEntityTypeTestFile(entityType, fileName);
        LinkedHashMap<String, String[]> resultMap = new LinkedHashMap<>();
        Scanner myReader = null;
        try {
            myReader = new Scanner(file);
            int i = 0;
            while (myReader.hasNext()) {
                String[] rowData = myReader.nextLine().split("\\|", -1);
                resultMap.put(String.valueOf(i++), rowData);
            }
            return resultMap;
        } catch (FileNotFoundException e) {
            throw new RuntimeException(e);
        }
    }

    //FORBEASTCORE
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
            mappedData.put(singleRowMappedData.get(entityType.getDefaultTestFileIdName()), singleRowMappedData);
        }
        return mappedData;
    }

    public String getColumnValueFromTestFile(EntityType entityType, String fileName, String columnName,
                                             String testFileIdForThisEntityType) {
        return this.mapSpecFileColumnNamesWithTestFileData(entityType, fileName).get(testFileIdForThisEntityType)
                .get(columnName);
    }

    public void buildTestFileFromMappedData(LinkedHashMap<String, String> mappedData, String outputFilePath) {
        try {
            FileWriter myWriter = new FileWriter(outputFilePath);
            Iterator<Map.Entry<String, String>> iterator = mappedData.entrySet().iterator();
            while (iterator.hasNext()) {
                String value = iterator.next().getValue();
                if (iterator.hasNext()) {
                    myWriter.write(value + "|");
                } else {
                    myWriter.write(value);
                }
            }
            myWriter.close();
            logger.info(outputFilePath + " - SUCCESSFULLY CREATED");
        } catch (IOException e) {
            logger.info("An error occurred while building new Test File.");
            e.printStackTrace();
        }
    }

    public void copyTestFileRowChangingColumnValueInSpecifiedRow(EntityType entityType, String sourceFileName,
                                                                 String outputFileName, String columnName,
                                                                 String newValue, String testFileIdForThisEntityType) {
        LinkedHashMap<String, LinkedHashMap<String, String>> mappedData
                = this.mapSpecFileColumnNamesWithTestFileData(entityType,
                sourceFileName);
        String fullPath = entityType.getDefaultTestFilesPath() + "/" + outputFileName;
        mappedData.get(testFileIdForThisEntityType).replace(columnName, newValue);

        buildTestFileFromMappedData(mappedData.get(testFileIdForThisEntityType), fullPath);
    }

    public File getEntityTypeTestFile(EntityType entityType, String fileName) {
        return new File(entityType.getDefaultTestFilesPath() + "/" + fileName);
    }

    public void renameTestFile(EntityType entityType, String sourceFileName, String newFileName) {
        String fullInputPath = entityType.getDefaultTestFilesPath() + "/" + sourceFileName;
        String fullOutputPath = entityType.getDefaultTestFilesPath() + "/" + sourceFileName;
        File file = new File(fullInputPath);
        if (file.renameTo(new File(fullOutputPath))) {
            System.out.println(fullInputPath + " RENAMED TO: " + fullOutputPath);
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
            DocumentBuilderFactory factory =
                    DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();

            StringBuilder xmlStringBuilder = new StringBuilder();
            xmlStringBuilder.append("<?xml version = \"1.0\"?> <class> </class>");
            ByteArrayInputStream input = new ByteArrayInputStream(
                    xmlData.getBytes("UTF-8"));

            Document doc = builder.parse(input);
            XPath xPath = XPathFactory.newInstance().newXPath();
            return (String) xPath.compile(xpath).evaluate(doc, XPathConstants.STRING);
        } catch (ParserConfigurationException | IOException | SAXException | XPathExpressionException e) {
            e.printStackTrace();
        }
        return null;
    }

    public Map<String, Map<String, String>> getAndStoreExpectedRtMessagesResultsFromFile(String fileName) {
        Map<String, Map<String, String>> resultMap = new HashMap<>();
        try {
            List<String> allLines = Files.readAllLines(Paths.get(fileName));

            for (String xmlLine : allLines) {
                if (xmlLine != null && !xmlLine.equals("")) {
                    Map<String, String> selectedData = new HashMap<>();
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

                    resultMap.put(
                            getElementTextFromXmlByXpath(xmlLine, "//Message/Id"), selectedData);
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        scenarioDataContainer.putMapOfMaps("expectedRtMessagesResultsFromFile", resultMap);
        return resultMap;
    }

    public boolean isApiResponseOfProcessedRtMessagesAsExpected(Map<String, Map<String, String>> expectedResult,
                                                                Map<String, Map<String, String>> result) {
        boolean methodResult = true;
        for (Map.Entry<String, Map<String, String>> entryOfExpectedResult : expectedResult.entrySet()) {
            String currentKey = entryOfExpectedResult.getKey();
            String expectedValue = entryOfExpectedResult.getValue().get("expected_response");
            String receivedValueForCurrentKey = result.get(currentKey).get("hitOrNot");
            if (!expectedValue.equals(receivedValueForCurrentKey)) {
                methodResult = false;
                logger.info("Response from REST API is not as expected for RT messageId: " + currentKey
                        + " | >>>> expected: \""
                        + expectedValue + "\" BUT is \"" + receivedValueForCurrentKey + "\" <<<<");
            }
        }
        return methodResult;
    }

    public void getAndStoreListOfAtTransactionGroupIdsFromResponseInfo() {
        List<String> atTransactionGroupIdList = new ArrayList<>();
        for (Map.Entry<String, Map<String, String>> responseInfoEntry
                : scenarioDataContainer.getMapOfMaps("responseInfo").entrySet()) {
            atTransactionGroupIdList.add(responseInfoEntry.getValue().get("atTransactionGroupId"));
        }
        scenarioDataContainer.putList("atTransactionGroupIdList", atTransactionGroupIdList);
    }

    public boolean areGeneratedAlertsFromRtMessagesSavedInDbAsExpected() {
        List<Alert> generatedAlertsDataFromDb = scenarioDataContainer.getAlerts();
        Map<String, Map<String, String>> expectedDataFromXmlRtMessage = scenarioDataContainer
                .getMapOfMaps("expectedRtMessagesResultsFromFile");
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
        }
        return result;
    }

    public boolean areGeneratedAlertsInBatchProcessSavedInDbAsExpected(String customerFileName) {
        LinkedHashMap<String, LinkedHashMap<String, String>> sourceXmlCustomersFileData
                = mapSpecFileColumnNamesWithTestFileData(EntityType.CUSTOMER,
                customerFileName);
        List<String> subjectIdListFromXml = new ArrayList<>();
        for (Map.Entry<String, LinkedHashMap<String, String>> row : sourceXmlCustomersFileData.entrySet()) {
            subjectIdListFromXml.add(row.getValue().get(EntityType.CUSTOMER.getDefaultTestFileIdName()));
        }
        DatabaseDataGetter databaseDataGetter = DatabaseDataGetter.initDatabaseDataGetter();
        databaseDataGetter.getFromDbAndStoreAlertsDataGeneratedInBatchProcess(subjectIdListFromXml, "2023-03-16");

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
}