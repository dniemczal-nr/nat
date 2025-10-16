package com.netreveal.support.generators;

import org.w3c.dom.Document;
import org.w3c.dom.NamedNodeMap;
import org.w3c.dom.NodeList;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerException;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathExpressionException;
import javax.xml.xpath.XPathFactory;
import java.io.IOException;
import java.io.StringReader;
import java.io.StringWriter;

class XpathModifier {

    String insertXpathMain(String template, String expressionXpath, String value) {
        try {
            Document document = parseXml(template);
            XPath xpath = XPathFactory.newInstance().newXPath();
            NodeList nodes = (NodeList) xpath.evaluate(expressionXpath, document, XPathConstants.NODESET);

            if (nodes.getLength() > 0) {
                nodes.item(0).setTextContent(value);
            }

            return transformDocumentToString(document);
        } catch (ParserConfigurationException
                 | IOException
                 | SAXException
                 | XPathExpressionException
                 | TransformerException e) {
            throw new RuntimeException("Error processing XML", e);
        }
    }

    String insertAttribute(String template, String expressionXpath, String attribute, String value) {
        try {
            Document document = parseXml(template);
            XPath xpath = XPathFactory.newInstance().newXPath();
            NodeList nodes = (NodeList) xpath.evaluate(expressionXpath, document, XPathConstants.NODESET);

            if (nodes.getLength() > 0) {
                NamedNodeMap attributes = nodes.item(0).getAttributes();
                if (attributes != null && attributes.getNamedItem(attribute) != null) {
                    attributes.getNamedItem(attribute).setTextContent(value);
                }
            }

            return transformDocumentToString(document);
        } catch (ParserConfigurationException
                 | IOException
                 | SAXException
                 | XPathExpressionException
                 | TransformerException e) {
            throw new RuntimeException("Error processing XML", e);
        }
    }

    private Document parseXml(String template) throws ParserConfigurationException, SAXException, IOException {
        InputSource inputSource = new InputSource(new StringReader("<?xml version=\"1.0\" encoding=\"UTF-8\"?>" + template));
        DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
        DocumentBuilder builder = factory.newDocumentBuilder();
        return builder.parse(inputSource);
    }

    private String transformDocumentToString(Document document) throws TransformerException {
        TransformerFactory transformerFactory = TransformerFactory.newInstance();
        Transformer transformer = transformerFactory.newTransformer();
        StringWriter writer = new StringWriter();
        transformer.transform(new DOMSource(document), new StreamResult(writer));
        return writer.getBuffer().toString()
                .replace("<?xml version=\"1.0\" encoding=\"UTF-8\"?>", "")
                .replace("<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?>", "");
    }
}