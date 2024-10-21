package com.netreveal.support;

import org.apache.commons.lang.RandomStringUtils;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;
import org.xml.sax.InputSource;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import java.io.StringReader;
import java.io.StringWriter;

public class WlmXmlHandler {

    private final String name;
    private XmlObject xmlObject;
    private String customerId;
    private String messageId;

    public WlmXmlHandler() {
        this.name = "JOINT STOCK COMPANY ALFA-BANK";
    }

    public String xmlToString() {
        try {
            Document document = this.xmlObject.getRoot().getOwnerDocument();
            StringWriter writer = new StringWriter();
            Transformer transformer = TransformerFactory.newInstance().newTransformer();
            transformer.transform(new DOMSource(document), new StreamResult(writer));
            String temp = writer.toString().replace("<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?>", "");
            System.out.println(temp);
            return temp;
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public void editTag(String tagName, String newText) {
        Element rootElement = this.xmlObject.getRoot();
        NodeList nodeList = rootElement.getElementsByTagName(tagName);

        if (nodeList.getLength() > 0) {
            Element elementToEdit = (Element) nodeList.item(0);
            elementToEdit.setTextContent(newText);
        }
    }

    public void loadXml(String xmlString) {
        try {
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document document = builder.parse(new InputSource(new StringReader(xmlString)));

            this.xmlObject = new XmlObject(document.getDocumentElement());
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static String loadXmlAndReturn(String xmlString) {
        try {
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document document = builder.parse(new InputSource(new StringReader(xmlString)));
            StringWriter writer = new StringWriter();
            Transformer transformer = TransformerFactory.newInstance().newTransformer();
            transformer.transform(new DOMSource(document), new StreamResult(writer));
            String temp = writer.toString().replace("<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?>", "");
            System.out.println(temp);
            return temp;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return xmlString;
    }

    public void generateSampleMessage(String orgUnit) {
        String messgId = "SUB_" + RandomStringUtils.randomNumeric(8);
        messageId = messgId;
        customerId = orgUnit + "_NAT_" + RandomStringUtils.randomAlphanumeric(16).toUpperCase();
        String template = new TestDataHandler().readLocalFile("testFiles/templates/template.txt");
        this.loadXml(template);
        editTag("Id", messgId);
        editTag("Type", "XML");
        editTag("Sequence", "WLMAGS_Subject_RT_JMS");
        editTag("Datasource", "Subject");
        editTag("subject_id", customerId);
        editTag("subject_name", name);
    }

    public String getCustomerId() {
        return customerId;
    }

    public String getMessageId() {
        return messageId;
    }

    private static class XmlObject {
        private final Element root;

        public XmlObject(Element rootElement) {
            this.root = rootElement;
        }

        public Element getRoot() {
            return root;
        }
    }
}
