package com.netreveal.support.genAI.support;

import com.itextpdf.text.Document;
import com.itextpdf.text.DocumentException;
import com.itextpdf.text.pdf.*;
import org.apache.http.HttpEntity;
import org.apache.http.client.methods.CloseableHttpResponse;
import org.apache.http.client.methods.HttpPost;
import org.apache.http.entity.mime.MultipartEntityBuilder;
import org.apache.http.entity.ContentType;
import org.apache.http.impl.client.CloseableHttpClient;
import org.apache.http.impl.client.HttpClients;
import org.apache.http.util.EntityUtils;

import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;
import org.fit.pdfdom.PDFDomTree;
import org.jsoup.Jsoup;
import org.jsoup.nodes.*;
import org.w3c.dom.NodeList;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.xpath.*;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;


public class DocOperations {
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


    public void generateTocHtml(List<String> tocLinks, String outputPath) {
        StringBuilder html = new StringBuilder();
        html.append("<html><body><h1>Table of Contents</h1><ul>");

        for (String link : tocLinks) {
            html.append("<li><a href='").append(link).append("' target='_blank'>").append(link).append("</a></li>");
        }

        html.append("</ul></body></html>");

        try (FileWriter fileWriter = new FileWriter(outputPath)) {
            fileWriter.write(html.toString());
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public static String generateHtmlFromPdf(String pdfFilePath) throws IOException {
        InputStream inputStream = new FileInputStream(pdfFilePath);
        PDDocument pdf = PDDocument.load(inputStream);
        PDFDomTree parser = new PDFDomTree();
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        Writer output = new PrintWriter(baos, true, StandardCharsets.UTF_8);
        parser.writeText(pdf, output);
        output.close();
        pdf.close();
        String htmlContent = new String(baos.toByteArray(), StandardCharsets.UTF_8);
        return addHyperlinks(htmlContent);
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

    public NodeList getNodeListByXpath(org.w3c.dom.Document xmlDoc, String xpathExpression) {
        try {
            XPath xPath = XPathFactory.newInstance().newXPath();
            return (NodeList) xPath.compile(xpathExpression).evaluate(xmlDoc, XPathConstants.NODESET);
        } catch (XPathExpressionException e) {
            e.printStackTrace();
        }
        return null;
    }

    public void copyPartHtmlDocByTocId(
            String inputFilePath, String outputFilePath, String startTocId, String endTocId) {
        try {

            org.jsoup.nodes.Document doc = Jsoup.parse(new File(inputFilePath), "UTF-8");
            Element startElement = doc.selectXpath(
                    String.format("//a[contains(@name,'%s')]//ancestor::ol[not(ancestor::ol)]", startTocId)).first();
            Element endElement = doc.selectXpath(
                    String.format("//a[contains(@name,'%s')]//ancestor::ol[not(ancestor::ol)]", endTocId)).first();

            if (startElement == null || endElement == null) {
                throw new IllegalArgumentException("Nie znaleziono elementów o podanych ID.");
            }

            boolean inRange = false;

            StringBuilder contentToCopy = new StringBuilder();

            for (Element element : doc.body().children()) {
                if (element.equals(startElement)) {
                    inRange = true;
                }
                if (inRange) {
                    contentToCopy.append(element.outerHtml());
                }
                if (element.equals(endElement)) {
                    break;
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
            newDocument.append(contentToCopy);
            newDocument.append("\n</body>\n");
            newDocument.append("</html>");

            // Zapisz zawartość do nowego pliku
            try (FileWriter writer = new FileWriter(outputFilePath)) {
                writer.write(newDocument.toString());
            }

        } catch (IOException e) {
            e.printStackTrace();
        } catch (IllegalArgumentException e) {
            System.out.println(e.getMessage());
        }
    }


    private static org.w3c.dom.Document convertStringToXMLDocument(String xmlString) {
        try {
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            return builder.parse(new java.io.ByteArrayInputStream(xmlString.getBytes()));
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }


    private static NodeList findNodesByXPath(org.w3c.dom.Document doc, String xpathExpression) throws XPathExpressionException {
        XPathFactory xpathFactory = XPathFactory.newInstance();
        XPath xpath = xpathFactory.newXPath();
        XPathExpression expr = xpath.compile(xpathExpression);
        return (NodeList) expr.evaluate(doc, XPathConstants.NODESET);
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

    public void createTocInHtml() {
        String srcFilePath = "./testFiles/forGenAiPurposes/docReadingAssistant"
                + "/originalDocFiles/DEL-04 WLM Sanctions and PEP Screening Detection Specification.pdf";
        String descFilePath = "./testFiles/forGenAiPurposes/docReadingAssistant/modifiedDocFiles/DEL-04 WLM test_1.pdf";
        String tocOutputFilePath = "./testFiles/forGenAiPurposes/docReadingAssistant/modifiedDocFiles/toc.html";
        extractPagesFromPdf(srcFilePath, descFilePath, 7, 13, 0);
        start(descFilePath);


        System.out.println("HTML file generated.");
    }

    public void start(String srcFilePath) {
        String url = "http://localhost:8080/convert-html";
        File pdfFile = new File(srcFilePath);

        CloseableHttpClient httpClient = HttpClients.createDefault();
        HttpPost uploadFile = new HttpPost(url);

        MultipartEntityBuilder builder = MultipartEntityBuilder.create();
        ContentType pdfContentType = ContentType.create("application/pdf");
        builder.addBinaryBody("file", pdfFile, pdfContentType, pdfFile.getName());

        HttpEntity multipart = builder.build();
        uploadFile.setEntity(multipart);

        try (CloseableHttpResponse response = httpClient.execute(uploadFile)) {
            HttpEntity responseEntity = response.getEntity();
            String responseString = EntityUtils.toString(responseEntity, "UTF-8");
            System.out.println("HTML Content: " + responseString);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }
}
