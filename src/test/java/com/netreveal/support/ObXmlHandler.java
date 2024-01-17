package com.netreveal.support;

import org.apache.commons.lang.RandomStringUtils;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import java.io.IOException;
import java.io.StringReader;
import java.io.StringWriter;

public class ObXmlHandler {
    private final String name;
    private XmlObject xmlObject;
    private String orgUnit;
    private String sequence;
    private String customerId;

    public ObXmlHandler() {
        this.name = "BIN Marwan Bilal";
    }

    public String xmlToString() {
        try {
            Document document = this.xmlObject.getRoot().getOwnerDocument();
            StringWriter writer = new StringWriter();
            Transformer transformer = TransformerFactory.newInstance().newTransformer();
            transformer.transform(new DOMSource(document), new StreamResult(writer));
            return writer.toString().replace("<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?>", "");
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

    private void setOrgunitTags(String orgunit) {
        this.orgUnit = orgunit;
        switch (orgunit) {
            case "00038":
                sequence = "CDDSI_ApplicationRequestProcessor_BIB";
                break;
            case "80031":
                sequence = "CDDSI_ApplicationRequestProcessor_CIB";
                break;
            case "80007":
                sequence = "CDDSI_ApplicationRequestProcessor_ROM";
                break;
            default:
                sequence = "CDDSI_ApplicationRequestProcessor_SLO";
        }
    }

    public void generateSampleMessage() {
        generateSampleMessage("80026");
    }

    public void generateSampleMessage(String orgUnit) {
        setOrgunitTags(orgUnit);
        String reqType = "OB";
        String messgId = RandomStringUtils.randomNumeric(8);
        customerId = reqType + "_AUTO_" + RandomStringUtils.randomAlphanumeric(16);

        String template = new TestDataHandler().readLocalFile("testFiles/isp/RT/template.txt");
        this.loadXml(template);
        editTag("Id", messgId);
        editTag("Sequence", sequence);
        editTag("RequestType", reqType);
        editTag("SourceSystem", this.orgUnit);
        editTag("CustomerSourceUniqueId", customerId);
        editTag("OrgUnitCode", this.orgUnit);
        editTag("CustomerSourceRefId", this.orgUnit + "-" + customerId);
        editTag("CustomerName", name);
    }

    public String getCustomerId() {
        return customerId;
    }

    public String getContribution(String contributionName, String response) throws ParserConfigurationException, IOException, SAXException {
        DocumentBuilder builder = DocumentBuilderFactory.newInstance().newDocumentBuilder();
        InputSource inputSource = new InputSource(new StringReader(response));
        Document doc = builder.parse(inputSource);
        doc.getDocumentElement().normalize();
        Element element = null;
        boolean found = false;
        NodeList nodeList = doc.getElementsByTagName("ScoreContributions-array-item");
        for (int i = 0; i < nodeList.getLength(); i++) {
            element = (Element) nodeList.item(i);
            if (element.getTextContent().contains(contributionName)) {
                found = true;
                break;
            }
        }
        NodeList childElements = element.getElementsByTagName("Score");
        return found ? childElements.item(0).getTextContent() : "0";
    }

    private class XmlObject {
        private final Element root;

        public XmlObject(Element rootElement) {
            this.root = rootElement;
        }

        public Element getRoot() {
            return root;
        }
    }
}
