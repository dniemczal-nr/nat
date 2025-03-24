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

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.List;
import java.util.logging.Logger;
import java.util.regex.Matcher;
import java.util.regex.Pattern;


public class PdfOperations {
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
            // Load html document from file
            org.jsoup.nodes.Document doc = Jsoup.parse(new File(inputFilePath), "UTF-8");

            // Find div with id "TableOfContent1"
            Element divElement = doc.getElementById(divId);

            // Check if element was found
            if (divElement != null) {
                // Save whole structure to new file
                Files.write(Paths.get(outputFilePath), divElement.outerHtml().getBytes());
                System.out.println("File was saved");
            } else {
                System.out.println("Element with id 'TableOfContent1' was not found.");
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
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