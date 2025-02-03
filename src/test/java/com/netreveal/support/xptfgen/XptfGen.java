package com.netreveal.support.xptfgen;

import com.netreveal.support.FileReaderSupport;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import java.io.FileWriter;
import java.io.IOException;
import java.io.StringWriter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Optional;

public class XptfGen {
    public String generateFromFiles(String xpathSpecFile, String envelopeTemplateFile, String outputFile) {
        String data = FileReaderSupport.read(xpathSpecFile);
        XpathIterator xpathIterator = new XpathIterator(data);
        xpathIterator.generateXml();
        String xml = xpathIterator.xmlToString();
        String envelope = FileReaderSupport.read(envelopeTemplateFile);
        assert xml != null : "xml is null";
        String result = envelope.replace("<foo></foo>", xml);
        result = result.replace("<?xml version=\"1.0\" encoding=\"UTF-8\"?>", "");
        try (FileWriter fileWriter = new FileWriter(outputFile)) {
            fileWriter.write(result);
            return result;
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        } 
    }

    private static class XpathIterator {
        private final XmlObject xmlObject;
        private final HashMap<String, ArrayList<String>> data;

        public XpathIterator(String data) {
            this.data = new HashMap<>();

            try {
                this.xmlObject =
                        new XmlObject(DocumentBuilderFactory.newInstance().newDocumentBuilder().newDocument().createElement("bar"));
            } catch (ParserConfigurationException e) {
                throw new RuntimeException(e);
            }

            for (String row : data.split("\n")) {
                if (this.data.containsKey(row.split("\t")[0])) {
                    this.data.get(row.split("\t")[0]).add(row.split("\t")[1]);
                } else {
                    this.data.put(row.split("\t")[0], new ArrayList<>(Arrays.asList(row.split("\t")[1])));
                }
            }
        }

        public void insertTag(String xpath, String value) {
            String[] tags = xpath.split("/");
            Element currentElement = this.xmlObject.getRoot();


            for (int i = 1; i < tags.length; i++) {
                NodeList currentElementsList = currentElement.getChildNodes();
                ArrayList<Node> currentElements = new ArrayList<>();
                for (int j = 0; j < currentElementsList.getLength(); j++) {
                    currentElements.add(currentElementsList.item(j));
                }
                int finalI = i;
                Optional<Node> newNode =
                        currentElements.stream().filter(node -> node.getNodeName().equals(tags[finalI])).findFirst();
                if (newNode.isPresent()) {
                    currentElement = (Element) newNode.get();
                } else {
                    Element newElement = this.xmlObject.getRoot().getOwnerDocument().createElement(tags[i]);
                    currentElement.appendChild(newElement);
                    currentElement = newElement;
                }
            }
            currentElement.setTextContent(value);
        }

        public String xmlToString() {
            try {
                DOMSource domSource = new DOMSource(this.xmlObject.getRoot());
                StringWriter writer = new StringWriter();
                StreamResult result = new StreamResult(writer);
                Transformer transformer = TransformerFactory.newInstance().newTransformer();
                transformer.transform(domSource, result);
                return writer.toString().replace("<?xml version=\"1.0\" encoding=\"UTF-8\"?>", "").replace("<bar>",
                        "").replace("</bar>", "");
            } catch (Exception e) {
                e.printStackTrace();
                return null;
            }
        }

        public void generateXml() {
            for (String key : this.data.keySet()) {
                int i = 1;
                for (String value : this.data.get(key)) {
                    this.insertTag(value, key + "_" + i++);
                }
            }
        }

        private class XmlObject {
            private final Element root;

            public XmlObject(Element root) {
                this.root = root;
            }

            public Element getRoot() {
                return root;
            }
        }
    }
}
