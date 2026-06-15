package com.util;

import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.pdmodel.interactive.form.PDAcroForm;
import org.apache.pdfbox.pdmodel.interactive.form.PDField;

import java.io.File;
import java.io.IOException;

public class PdfBusinessIdEditior {

    public void editBusinessIDInPDF(String pdfPath, String bicValue) {
        File file = new File(pdfPath);
        if (!file.exists() || !file.isFile()) {
            throw new IllegalArgumentException("PDF file not found: " + file.getAbsolutePath());
        }
        if (!file.canRead()) {
            throw new IllegalArgumentException("PDF file is not readable: " + file.getAbsolutePath());
        }

        try (PDDocument document = PDDocument.load(file)) {
            PDAcroForm acroForm = document.getDocumentCatalog().getAcroForm();
            if (acroForm == null) {
                return;
            }

            if (acroForm.hasXFA()) {
                return;
            }

            acroForm.setNeedAppearances(true);

            PDField bicField = null;

            for (PDField f : acroForm.getFieldTree()) {
                String all = (safe(f.getFullyQualifiedName()) + " "
                        + safe(f.getPartialName()) + " "
                        + safe(f.getAlternateFieldName()))
                        .toLowerCase()
                        .replaceAll("[^a-z0-9]", "");

                if (all.contains("bic")
                        || (all.contains("bank") && all.contains("identifier") && all.contains("code"))) {
                    bicField = f;
                    break;
                }
            }

            if (bicField == null) {
                return;
            }

            bicField.setValue(bicValue);
            acroForm.refreshAppearances();
            document.save(file);

        } catch (IOException e) {
            throw new RuntimeException("Error processing PDF: " + e.getMessage());
        }
    }

    private String safe(String s) {
        return s == null ? "" : s;
    }
}
