package com.netreveal.support.genAI.support;

import com.itextpdf.text.Document;
import com.itextpdf.text.DocumentException;
import com.itextpdf.text.pdf.*;
//import org.apache.http.HttpEntity;
//import org.apache.http.client.methods.CloseableHttpResponse;
//import org.apache.http.client.methods.HttpPost;
//import org.apache.http.entity.mime.MultipartEntityBuilder;
//import org.apache.http.entity.ContentType;
//import org.apache.http.impl.client.CloseableHttpClient;
//import org.apache.http.impl.client.HttpClients;
//import org.apache.http.util.EntityUtils;

import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;
import org.jsoup.Jsoup;
import org.jsoup.nodes.*;
import org.jsoup.select.Elements;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.w3c.dom.NodeList;

import javax.xml.namespace.NamespaceContext;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.transform.OutputKeys;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import javax.xml.xpath.*;
import java.io.*;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@Component
public class DocOperations {

    private String currentSrcFullDocPath;
    private String currentTocPath;
    private String documentAbbreviation;

    private static final ConcurrentHashMap<String, DocOperations> instances = new ConcurrentHashMap<>();
    private static final AtomicInteger idCounter = new AtomicInteger();
    private final String id;

    // DRAFT

    @Autowired
    public DocOperations() {
        this.id = "docOperationsInstance_" + idCounter.incrementAndGet();
    }

    private DocOperations(String id) {
        this.id = id;
    }

    public void setDocOperationsParameters(String documentAbbreviation) {
        this.documentAbbreviation = documentAbbreviation;
        switch (documentAbbreviation) {
            case "DEL-04":
                currentSrcFullDocPath = "./testFiles/forGenAiPurposes/docReadingAssistant/originalDocFiles/Full DEL-04 html/"
                        + "DEL-04 WLM Sanctions and PEP Screening Detection Specification.html";
                currentTocPath = "./testFiles/forGenAiPurposes/docReadingAssistant/originalDocFiles/libreoffice_toc_updated_del-04.html";
                extractDivFromHtmlAndSaveToNewHtml("Table of Contents1", currentSrcFullDocPath, currentTocPath);
                replaceAllTocUrlsInHtml(documentAbbreviation, "https://localhost:8080");
                break;
            default:
                throw new IllegalArgumentException("Unexpected documentAbbreviation: " + documentAbbreviation);
        }
    }

    public static DocOperations getNewInstance(String docShortName) {
        String newId = "docOperationsInstance-" + docShortName + "_" + idCounter.incrementAndGet();
        DocOperations instance = new DocOperations(newId);
        instances.put(newId, instance);
        return instance;
    }

    public static DocOperations getInstanceById(String id) {
        return instances.get(id);
    }

    public String extractFullTextFromPDF(String filePath) throws IOException {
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

    public void extractPagesFromPdf(String src, String dest, int fromPage, int toPage, int pageOffset) {
        PdfReader reader = null;
        try {
            reader = new PdfReader(src);
            Document document = new Document();
            PdfCopy copy = new PdfCopy(document, new FileOutputStream(dest));
            document.open();

            int actualFromPage = fromPage + pageOffset;
            int actualToPage = toPage + pageOffset;

            if (actualFromPage < 1 || actualToPage > reader.getNumberOfPages()) {
                throw new IllegalArgumentException("Nieprawidłowy zakres stron.");
            }

            for (int i = actualFromPage; i <= actualToPage; i++) {
                copy.addPage(copy.getImportedPage(reader, i));
            }

            document.close();
            reader.close();
        } catch (IOException | DocumentException e) {
            throw new RuntimeException(e);
        }
    }

    public static String getChapterTitleByTocId(String tocId, Map<String, String> tocMap) {
        if (tocMap == null || tocId == null) {
            return null;
        }
        return tocMap.get(tocId);
    }

    public Map<String, String> extractTocIdsFromTocHtml() {
        try {
            String tocLibreOfficePrefix = "#__RefHeading___";
            File inputFile = new File(currentTocPath);
            org.jsoup.nodes.Document doc = Jsoup.parse(inputFile, "UTF-8");

            Elements paragraphs = doc.select("p");

            Map<String, String> tocMap = new LinkedHashMap<>();

            for (Element paragraph : paragraphs) {
                Elements links = paragraph.select("a");

                for (Element link : links) {
                    String href = link.attr("href");
                    if (href.contains(tocLibreOfficePrefix)) {
                        String text = paragraph.text();
                        href = href.replace(tocLibreOfficePrefix, "");
                        tocMap.put(href, text);
                    }
                }
            }
            tocMap.forEach((key, value) -> System.out.println(key + ": " + value));
            return tocMap;
        } catch (IOException e) {
            e.printStackTrace();
        }
        return null;
    }

    public void replaceAllTocUrlsInHtml(String documentAbbreviation, String baseUrl) {
        File input = new File(currentTocPath);
        org.jsoup.nodes.Document doc = null;
        try {
            doc = Jsoup.parse(input, "UTF-8");
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
        Elements links = doc.select("a[href*='#__RefHeading']");

        for (Element link : links) {
            String originalHref = link.attr("href");
            String newHref = baseUrl + "/extract-chapter?documentAbbreviation="
                    + documentAbbreviation + "&startTocId=" + originalHref;
            link.attr("href", newHref);
        }
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(input))) {
            writer.write(doc.outerHtml());
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public String findNextEquivalentChapterTocId(Map<String, String> tocMap, String startChapterTocId) {
        boolean weFoundStartTocId = false;
        String startHierarchy = "";

        for (Map.Entry<String, String> entry : tocMap.entrySet()) {
            String tocId = entry.getKey();
            String tocText = entry.getValue();
            if (tocId.equals(startChapterTocId)) {
                weFoundStartTocId = true;
                startHierarchy = tocText.split(" ")[0];
                continue;
            }
            if (weFoundStartTocId) {
                String currentHierarchy = tocText.split(" ")[0];
                if (!currentHierarchy.startsWith(startHierarchy) || currentHierarchy.equals(startHierarchy)) {
                    System.out.println(tocId);
                    return tocId;
                }
            }
        }
        return null;
    }

    public void extractDivFromHtmlAndSaveToNewHtml(String divId, String inputFilePath, String outputFilePath) {

        try {
            org.jsoup.nodes.Document doc = Jsoup.parse(new File(inputFilePath), "UTF-8");

            Element divElement = doc.getElementById(divId);
            if (divElement != null) {
                Files.write(Paths.get(outputFilePath), divElement.outerHtml().getBytes());
                System.out.println("Plik został zapisany.");
            } else {
                System.out.println("Nie znaleziono elementu o id 'TableOfContent1'.");
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void extractElementFromHtmlAndSaveToNewHtml(
            String tagName, String attributeName, String attributeValue, String inputFilePath, String outputFilePath) {
        try {
            org.jsoup.nodes.Document doc = Jsoup.parse(new File(inputFilePath), "UTF-8");

            Elements elements = doc.select(tagName + "[" + attributeName + "=\"" + attributeValue + "\"]");

            if (!elements.isEmpty()) {
                org.jsoup.nodes.Document outputDoc = org.jsoup.nodes.Document.createShell(doc.baseUri());
                outputDoc.head().append(doc.head().html());

                for (Element element : elements) {
                    outputDoc.body().append(element.outerHtml());
                }

                Files.write(Paths.get(outputFilePath), outputDoc.outerHtml().getBytes());
                System.out.println("Plik został zapisany.");
            } else {
                System.out.println("Nie znaleziono elementów spełniających kryteria.");
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void copyPartOfFullHtmlDocByTocId(
            String outputFilePath, String startChapterTocId, String endChapterTocId) {
        try {

            org.jsoup.nodes.Document doc = Jsoup.parse(new File(currentSrcFullDocPath), "UTF-8");
            Element startElement = doc.selectXpath(
                    String.format("//a[contains(@name,'%s')]//ancestor::ol[not(ancestor::ol)]", startChapterTocId)).first();
            Element endElement = doc.selectXpath(
                    String.format("//a[contains(@name,'%s')]//ancestor::ol[not(ancestor::ol)]", endChapterTocId)).first();

            if (startElement == null || endElement == null) {
                throw new IllegalArgumentException("Nie znaleziono elementów o podanych ID.");
            }

            boolean inRange = false;

            StringBuilder contentToCopy = new StringBuilder();

            for (Element element : doc.body().children()) {
                if (element.equals(startElement)) {
                    inRange = true;
                }
                if (element.equals(endElement)) {
                    break;
                }
                if (inRange) {
                    contentToCopy.append(element.outerHtml());
                }
            }

            StringBuilder newDocument = new StringBuilder();
            newDocument.append("<!DOCTYPE html>\n");
            newDocument.append("<html>\n");
            Element headElement = doc.head();
            if (headElement != null) {
                newDocument.append(headElement.outerHtml());
            }

            newDocument.append("<body>\n");
            if (contentToCopy.toString().trim().isEmpty()) {
                newDocument.append("<p style='color:red;'>The chapter was not created - check the original DOCX file "
                        + "to see if the table of contents link correctly directs you to the specified chapter. "
                        + " If it does not, try to update Table Of Contents in DOCX."
                        + "\n\nHow to make a 'Table of Contents' update:"
                        + "\n- open full DOCX documentation in LibreOffice"
                        + "\n- right click on the 'Table Of Contents' header -> click 'Update Index'"
                        + "\n- re-save the file as 'HTML Document (Writer) (.html) in a location under the name "
                        + "\n'<short_document>HtmlFiles' e.g. 'DEL-04HtmlFiles'"
                        + "\nIf the problem persists - manually check in the original DOCX where clicking on the chapter "
                        + "\nyou are interested in leads."
                        + "</p>\n");
            } else {
                newDocument.append(contentToCopy);
            }
            newDocument.append("\n</body>\n");
            newDocument.append("</html>");

            try (FileWriter writer = new FileWriter(outputFilePath)) {
                writer.write(newDocument.toString());
            }

        } catch (IOException e) {
            e.printStackTrace();
        } catch (IllegalArgumentException e) {
            System.out.println(e.getMessage());
        }
    }

    public NodeList getNodeListByXpath(org.w3c.dom.Document xmlDoc, String xpathExpression) {
        try {
            XPath xPath = XPathFactory.newInstance().newXPath();
            return (NodeList) xPath.compile(xpathExpression).evaluate(xmlDoc, XPathConstants.NODESET);
        } catch (XPathExpressionException e) {
            e.printStackTrace();
        }
        return null;
    }

    private static String addHyperlinks(String htmlContent) {
        Pattern pattern = Pattern.compile("(\\d+)\\s+(\\D+?)\\.*\\s*(\\d+)");
        Matcher matcher = pattern.matcher(htmlContent);

        StringBuffer result = new StringBuffer();
        while (matcher.find()) {
            String startNumber = matcher.group(1);
            String text = matcher.group(2).trim();
            String endNumber = matcher.group(3);

            String jsonFormat = String.format("{\"%s\", \"%s\", \"%s\"}", startNumber, text, endNumber);
            String hyperlink = "<a href='#' onclick='handleLink(\"" + jsonFormat + "\")'>" + matcher.group(0) + "</a>";
            matcher.appendReplacement(result, hyperlink);
        }
        matcher.appendTail(result);

        return result.toString();
    }

    //public void start(String srcFilePath) {
    //    String url = "http://localhost:8080/convert-html";
    //    File pdfFile = new File(srcFilePath);

    //    CloseableHttpClient httpClient = HttpClients.createDefault();
    //    HttpPost uploadFile = new HttpPost(url);

    //    MultipartEntityBuilder builder = MultipartEntityBuilder.create();
    //    ContentType pdfContentType = ContentType.create("application/pdf");
    //    builder.addBinaryBody("file", pdfFile, pdfContentType, pdfFile.getName());

    //    HttpEntity multipart = builder.build();
    //    uploadFile.setEntity(multipart);

    //    try (CloseableHttpResponse response = httpClient.execute(uploadFile)) {
    //        HttpEntity responseEntity = response.getEntity();
    //        String responseString = EntityUtils.toString(responseEntity, "UTF-8");
    //        System.out.println("HTML Content: " + responseString);
    //    } catch (IOException e) {
    //        throw new RuntimeException(e);
    //    }
    //}

    private static NodeList searchElements(org.w3c.dom.Document doc, String expression) throws Exception {
        XPathFactory xPathFactory = XPathFactory.newInstance();
        XPath xpath = xPathFactory.newXPath();
        xpath.setNamespaceContext(new CustomNamespaceContext());

        XPathExpression expr = xpath.compile(expression);
        return (NodeList) expr.evaluate(doc, XPathConstants.NODESET);
    }

    public org.w3c.dom.Element findElementWithChildren(org.w3c.dom.Document doc, String expression) throws Exception {
        NodeList nodes = searchElements(doc, expression);
        if (nodes.getLength() > 0) {
            return (org.w3c.dom.Element) nodes.item(0);
        }
        return null;
    }

    public void saveElementToNewFile(String inputFilePath, String outputFilePath, String expression) {
        try {
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            factory.setNamespaceAware(true);
            DocumentBuilder builder = factory.newDocumentBuilder();
            org.w3c.dom.Document doc = builder.parse(new File(inputFilePath));

            org.w3c.dom.Element foundElement = findElementWithChildren(doc, expression);

            if (foundElement != null) {
                org.w3c.dom.Document newDoc = builder.newDocument();
                org.w3c.dom.Element newHtml = newDoc.createElement("html");
                newDoc.appendChild(newHtml);

                org.w3c.dom.Element newBody = newDoc.createElement("body");
                newHtml.appendChild(newBody);

                newBody.appendChild(newDoc.importNode(foundElement, true));

                TransformerFactory transformerFactory = TransformerFactory.newInstance();
                Transformer transformer = transformerFactory.newTransformer();
                transformer.setOutputProperty(OutputKeys.INDENT, "yes");
                transformer.setOutputProperty(OutputKeys.METHOD, "html");
                DOMSource source = new DOMSource(newDoc);
                StreamResult result = new StreamResult(new FileOutputStream(outputFilePath));
                transformer.transform(source, result);

                System.out.println("Output saved to: " + outputFilePath);
            } else {
                System.out.println("Element not found.");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private static class CustomNamespaceContext implements NamespaceContext {
        @Override
        public String getNamespaceURI(String prefix) {
            switch (prefix) {
                case "v":
                    return "urn:schemas-microsoft-com:vml";
                case "o":
                    return "urn:schemas-microsoft-com:office:office";
                case "w":
                    return "urn:schemas-microsoft-com:office:word";
                case "dt":
                    return "uuid:C2F41010-65B3-11d1-A29F-00AA00C14882";
                case "m":
                    return "http://schemas.microsoft.com/office/2004/12/omml";
                default:
                    return "http://www.w3.org/TR/REC-html40";
            }
        }

        @Override
        public String getPrefix(String namespaceURI) {
            return null;
        }

        @Override
        public Iterator<String> getPrefixes(String namespaceURI) {
            return null;
        }
    }
}
