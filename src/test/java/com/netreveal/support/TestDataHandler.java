package com.netreveal.support;

import com.util.Config;
import org.w3c.dom.Document;
import org.xml.sax.SAXException;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathExpressionException;
import javax.xml.xpath.XPathFactory;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.FileReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class TestDataHandler {

    private static TestDataHandler instance;

    public static TestDataHandler getInstance() {
        if (instance == null) {
            instance = new TestDataHandler();
        }
        return instance;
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

    public Map<String, List<String>> readStandardListFileAndNormalizeItToMap(String fileName, String delimiter,
                                                                             String columnNames) {
        String filePath = Config.getListDirPath() + fileName;
        Map<String, List<String>> standardListMap = new HashMap<>();

        // Read the file and populate the map
        try (BufferedReader br = new BufferedReader(new FileReader(filePath))) {
            String [] columnNamesTab;
            if (columnNames.equals("{}")) {
                columnNamesTab = br.readLine().split(delimiter);
            } else {
                columnNamesTab = columnNames.split(delimiter);
            }

            for (String column : columnNamesTab) {
                standardListMap.put(column, new ArrayList<>());
            }

            String line;
            while ((line = br.readLine()) != null) {
                String[] values = line.split(delimiter);
                for (int i = 0; i < columnNamesTab.length; i++) {
                    standardListMap.get(columnNamesTab[i]).add(values[i]);
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        return standardListMap;
    }
}
