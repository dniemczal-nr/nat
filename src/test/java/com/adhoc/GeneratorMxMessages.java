package com.adhoc;

import com.netreveal.support.FileReaderSupport;
import com.netreveal.support.FileWriterSupport;
import org.w3c.dom.Document;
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
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathExpressionException;
import javax.xml.xpath.XPathFactory;
import java.io.IOException;
import java.io.StringReader;
import java.io.StringWriter;
import java.util.ArrayList;

public class GeneratorMxMessages {
    public static void main(String[] args) {
        CsvReader csvReader = new CsvReader();
        ArrayList<MessageCsvRow> messageCsvRows = csvReader.read("msgGenerationTemplate.csv");
        CsvFilteringProcessor csvFilteringProcessor = new CsvFilteringProcessor();
        ArrayList<MessageCsvRow> filteredMessageCsvRows = csvFilteringProcessor.filter(messageCsvRows);
        MessageGenerator messageGenerator = new MessageGenerator();
        messageGenerator.generate(filteredMessageCsvRows);
    }
}

record MessageCsvRow(String id, String dsFieldName, String suffix, String hittingValue, String messageType,
                     String xpath, String additionalFieldValue, String additionalXpath, String checkName,
                     String emptyJColumn, String relatedJiraDefects, String xpathId,
                     String realXpath, String filePath, String filename, String present) {
}

class CsvReader {
    ArrayList<MessageCsvRow> read(String filename) {
        ArrayList<MessageCsvRow> messageCsvRows = new ArrayList<>();
        String fileContent = FileReaderSupport.read(filename);
        String[] lines = fileContent.split("\n");
        for (String line : lines) {
            String[] fields = line.split(";");
            MessageCsvRow messageCsvRow = new MessageCsvRow(fields[0], fields[1], fields[2], fields[3], fields[4],
                    fields[5], fields[6], fields[7], fields[8], fields[9], fields[10], fields[11], fields[12],
                    fields[13], fields[14],
                    fields[15]);
            messageCsvRows.add(messageCsvRow);
        }
        return messageCsvRows;
    }
}

class CsvFilteringProcessor {
    ArrayList<MessageCsvRow> filter(ArrayList<MessageCsvRow> messageCsvRows) {
        ArrayList<MessageCsvRow> filteredMessageCsvRows = new ArrayList<>();
        for (MessageCsvRow messageCsvRow : messageCsvRows) {
            if (messageCsvRow.present().contains("TRUE")) {
                filteredMessageCsvRows.add(messageCsvRow);
            }
        }
        return filteredMessageCsvRows;
    }
}

class MessageGenerator {
    void generate(ArrayList<MessageCsvRow> messageCsvRows) {
        for (MessageCsvRow messageCsvRow : messageCsvRows) {
            String file = messageCsvRow.filePath() + "/" + messageCsvRow.filename();
            String template = FileReaderSupport.read(file);
            XpathModifier xpathModifier = new XpathModifier();
            String updatedXml = xpathModifier.insertXpathMain(template, messageCsvRow.realXpath(),
                    messageCsvRow.hittingValue());
            String additionalXpath = messageCsvRow.additionalXpath();
            if (!additionalXpath.isBlank() && !additionalXpath.contains("/Ccy")) {
                if (additionalXpath.contains("EimHdr")) {
                    additionalXpath = "/Body" + additionalXpath;
                    updatedXml = xpathModifier.insertXpathMain(template, additionalXpath,
                            messageCsvRow.additionalFieldValue());
                } else if (additionalXpath.contains("GrpHdr")) {
                    additionalXpath = "/Body/Document/" + messageCsvRow.realXpath().split("/")[3] + additionalXpath;
                    updatedXml = xpathModifier.insertXpathMain(template, additionalXpath,
                            messageCsvRow.additionalFieldValue());
                }
            } else if (additionalXpath.contains("Ccy")) {
                additionalXpath = "/Body/Document/" + messageCsvRow.realXpath().split("/")[3] + additionalXpath;
                updatedXml = xpathModifier.insertAttribute(template, additionalXpath, "Ccy",
                        messageCsvRow.additionalFieldValue());
            }
            FileWriterSupport.write("testFiles/mxMessagesCheck/" + messageCsvRow.id() + ".xml", updatedXml);
        }
    }
}

class XpathModifier {
    String insertXpathMain(String template, String expressionXpath, String value) {
        try {
            InputSource inputSource =
                    new InputSource(new StringReader("<?xml version=\"1.0\" encoding=\"UTF-8\"?>" + template));
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document document = builder.parse(inputSource);
            XPathFactory xPathFactory = XPathFactory.newInstance();
            var xpath = xPathFactory.newXPath();
            NodeList nodes = (NodeList) xpath.evaluate(expressionXpath, document, XPathConstants.NODESET);
            if (nodes.getLength() > 0) {
                nodes.item(0).setTextContent(value);
            }
            TransformerFactory transformerFactory = TransformerFactory.newInstance();
            Transformer transformer = transformerFactory.newTransformer();
            StringWriter writer = new StringWriter();
            transformer.transform(new DOMSource(document), new StreamResult(writer));
            return writer.getBuffer().toString().replace("<?xml version=\"1.0\" encoding=\"UTF-8\"?>", "").replace(
                    "<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?>", "");
        } catch (ParserConfigurationException | IOException | SAXException | XPathExpressionException |
                 TransformerException e) {
            throw new RuntimeException(e);
        }
    }

    String insertAttribute(String template, String expressionXpath, String attribute, String value) {
        try {
            InputSource inputSource =
                    new InputSource(new StringReader("<?xml version=\"1.0\" encoding=\"UTF-8\"?>" + template));
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document document = builder.parse(inputSource);
            XPathFactory xPathFactory = XPathFactory.newInstance();
            var xpath = xPathFactory.newXPath();
            NodeList nodes = (NodeList) xpath.evaluate(expressionXpath, document, XPathConstants.NODESET);
            if (nodes.getLength() > 0) {
                nodes.item(0).getAttributes().getNamedItem(attribute).setTextContent(value);
            }
            TransformerFactory transformerFactory = TransformerFactory.newInstance();
            Transformer transformer = transformerFactory.newTransformer();
            StringWriter writer = new StringWriter();
            transformer.transform(new DOMSource(document), new StreamResult(writer));
            return writer.getBuffer().toString().replace("<?xml version=\"1.0\" encoding=\"UTF-8\"?>", "").replace(
                    "<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"no\"?>", "");
        } catch (ParserConfigurationException | IOException | SAXException | XPathExpressionException |
                 TransformerException e) {
            throw new RuntimeException(e);
        }
    }
}
