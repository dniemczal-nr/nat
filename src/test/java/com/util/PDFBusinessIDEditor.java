package com.util;

import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.pdmodel.interactive.form.PDAcroForm;
import org.apache.pdfbox.pdmodel.interactive.form.PDField;

import java.io.File;
import java.io.IOException;

public class PDFBusinessIDEditor {

    public boolean editBusinessIDInPDF(String pdfPath, String bicValue) {
        File file = new File(pdfPath);

        try (PDDocument document = PDDocument.load(file)) {
            PDAcroForm acroForm = document.getDocumentCatalog().getAcroForm();
            if (acroForm == null) {
                System.out.println("No AcroForm found.");
                return false;
            }

            if (acroForm.hasXFA()) {
                System.out.println("PDF uses XFA form. Not editable with AcroForm fields.");
                return false;
            }

            acroForm.setNeedAppearances(true);

            PDField bicField = null;

            for (PDField f : acroForm.getFieldTree()) {
                String all = (safe(f.getFullyQualifiedName()) + " "
                        + safe(f.getPartialName()) + " "
                        + safe(f.getAlternateFieldName()))
                        .toLowerCase()
                        .replaceAll("[^a-z0-9]", "");

                System.out.println("Field scan: " + safe(f.getFullyQualifiedName()));

                if (all.contains("bic")
                        || (all.contains("bank") && all.contains("identifier") && all.contains("code"))) {
                    bicField = f;
                    break;
                }
            }

            if (bicField == null) {
                System.out.println("BIC field not found.");
                return false;
            }

            bicField.setValue(bicValue);
            acroForm.refreshAppearances();

            // Keep editable for next run; do not flatten here.
            // acroForm.flatten();

            document.save(file);
            System.out.println("Updated field: " + bicField.getFullyQualifiedName());
            return true;

        } catch (IOException e) {
            System.out.println("Error processing PDF: " + e.getMessage());
            return false;
        }
    }

    private String safe(String s) {
        return s == null ? "" : s;
    }
}
