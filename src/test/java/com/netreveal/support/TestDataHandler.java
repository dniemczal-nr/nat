package com.netreveal.support;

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

    public String[] readEntityTypeTestFile(EntityType entityType, String fileName) {
        File file = getEntityTypeTestFile(entityType, fileName);
        Scanner myReader = null;
        try {
            myReader = new Scanner(file);
            String firstRow = myReader.nextLine();
            return firstRow.split("\\|", -1);
        } catch (FileNotFoundException e) {
            throw new RuntimeException(e);
        }
    }

    public LinkedHashMap<String, String> mapSpecFileColumnNamesWithTestFileData(EntityType entityType,
                                                                                String fileName) {
        LinkedHashMap<String, String> mappedData = new LinkedHashMap<>();
        NodeList specFileNodeList;
        specFileNodeList = readEntityTypeSpecFile(entityType);
        String[] testFileData = readEntityTypeTestFile(entityType, fileName);

        for (int i = 0; i < specFileNodeList.getLength(); i++) {
            mappedData.put(specFileNodeList.item(i).getAttributes().getNamedItem("fieldname").getNodeValue(),
                    testFileData[i]);
        }
        mappedData.forEach((key, value) -> System.out.println(key + " " + value));
        return mappedData;
    }

    public String getColumnValueFromTestFile(EntityType entityType, String fileName, String columnName) {
        return this.mapSpecFileColumnNamesWithTestFileData(entityType, fileName).get(columnName);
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
            System.out.println(outputFilePath + " - SUCCESSFULLY CREATED");
        } catch (IOException e) {
            System.out.println("An error occurred.");
            e.printStackTrace();
        }
    }

    public void copyTestFile(EntityType entityType, String sourceFileName, String outputFileName) {
        LinkedHashMap<String, String> mappedData = this.mapSpecFileColumnNamesWithTestFileData(entityType,
                sourceFileName);
        String fullPath = entityType.getDefaultTestFilesPath() + "/" + outputFileName;
        buildTestFileFromMappedData(mappedData, fullPath);
    }

    public void copyTestFileChangingSpecifiedColumnValue(EntityType entityType, String sourceFileName,
                                                         String outputFileName, String columnName,
                                                         String newValue) {
        LinkedHashMap<String, String> mappedData = this.mapSpecFileColumnNamesWithTestFileData(entityType,
                sourceFileName);
        String fullPath = entityType.getDefaultTestFilesPath() + "/" + outputFileName;
        mappedData.replace(columnName, newValue);
        buildTestFileFromMappedData(mappedData, fullPath);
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

    public Map<String, String> getExpectedRtMessagesResults(String fileName) {
        Map<String, String> resultMap = new HashMap<>();
        try {
            List<String> allLines = Files.readAllLines(Paths.get(fileName));

            for (String xmlLine : allLines) {
                if (xmlLine != null && !xmlLine.equals("")) {
                    resultMap.put(
                            getElementTextFromXmlByXpath(xmlLine, "//Message/Id"),
                            getElementTextFromXmlByXpath(getElementTextFromXmlByXpath(xmlLine, "//Message//Data"),
                                    "//txn//expected_response"));
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return resultMap;
    }

    public boolean isRtMessagesProcessingResultAsExpected(Map<String, String> expectedResult,
                                                          Map<String, Map<String, String>> result) {
        boolean methodResult = true;
        for (Map.Entry<String, String> entryOfExpectedResult : expectedResult.entrySet()) {
            String currentKey = entryOfExpectedResult.getKey();
            String expectedValue = entryOfExpectedResult.getValue();
            String receivedValueForCurrentKey = result.get(currentKey).get("hitOrNot");
            if (!expectedValue.equals(receivedValueForCurrentKey)) {
                methodResult = false;
                logger.info("Response from REST API is not as expected for RT messageId: " + currentKey + " | >>>> expected: \""
                        + expectedValue + "\" BUT is \"" + receivedValueForCurrentKey + "\" <<<<");
            }
        }
        return methodResult;
    }
}