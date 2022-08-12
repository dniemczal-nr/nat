package com.netreveal.support;

import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;
import org.xml.sax.SAXException;

import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileWriter;
import java.io.IOException;

import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Scanner;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;

public class TestFilesSupplier {

    private NodeList getXmlNodesListByTagName(String tagName, Element xmlRootElement) {
        NodeList list = xmlRootElement.getElementsByTagName(tagName);
        if (list != null && list.getLength() > 0) {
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
            //NodeList nodeList = getXmlNodesListByTagName("rfrecordspec", rootElement);
            /*for (int i = 0 ; i < nodeList.getLength() ; i++) {
            System.out.println(nodeList.item(i).getAttributes().getNamedItem("fieldname").getNodeValue());
            }*/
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
            /*for (String s : firstRow.split("\\|", -1)) {
            System.out.println(s);
            }*/
            return firstRow.split("\\|", -1);
        } catch (FileNotFoundException e) {
            throw new RuntimeException(e);
        }
    }

    public LinkedHashMap<String, String> mapColumnNamesFromSpecFileWithTestFileData(EntityType entityType,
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
        return this.mapColumnNamesFromSpecFileWithTestFileData(entityType, fileName).get(columnName);
    }

    public void rebuildTestFile(EntityType entityType, String sourceFileName, String outputFileName) {
        LinkedHashMap<String, String> mappedData = this.mapColumnNamesFromSpecFileWithTestFileData(entityType,
                sourceFileName);
        String fullPath = entityType.getDefaultTestFilesPath() + "/" + outputFileName;
        try {
            FileWriter myWriter = new FileWriter(fullPath);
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
            System.out.println(fullPath + " - SUCCESSFULLY CREATED");
        } catch (IOException e) {
            System.out.println("An error occurred.");
            e.printStackTrace();
        }
    }

    public File getEntityTypeTestFile(EntityType entityType, String fileName) {
        return new File(entityType.getDefaultTestFilesPath() + "/" + fileName);
    }
}
