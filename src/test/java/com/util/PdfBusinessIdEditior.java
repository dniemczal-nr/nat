package com.util;

import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.pdmodel.interactive.form.PDAcroForm;
import org.apache.pdfbox.pdmodel.interactive.form.PDField;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.UUID;


public class PdfBusinessIdEditior {

    public String copyAndEditBusinessIDInPDF(String pdfPath, String bicValue) {
        File source = new File(pdfPath);
        if (!source.exists() || !source.isFile()) {
            throw new IllegalArgumentException("PDF file not found: " + source.getAbsolutePath());
        }
        if (!source.canRead()) {
            throw new IllegalArgumentException("PDF file is not readable: " + source.getAbsolutePath());
        }

        Path copiedPdf = createCopy(source.toPath());

        try (PDDocument document = PDDocument.load(copiedPdf.toFile())) {
            PDAcroForm acroForm = document.getDocumentCatalog().getAcroForm();
            if (acroForm == null || acroForm.hasXFA()) {
                return copiedPdf.toAbsolutePath().normalize().toString();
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

            if (bicField != null) {
                bicField.setValue(bicValue);
                acroForm.refreshAppearances();
                document.save(copiedPdf.toFile());
            }
            assertFileExists(copiedPdf);
            System.out.println("Edited PDF saved at: " + copiedPdf.toAbsolutePath());
            return copiedPdf.toAbsolutePath().normalize().toString();
        } catch (IOException e) {
            throw new RuntimeException("Error processing copied PDF: " + e.getMessage(), e);
        }
    }

    private Path createCopy(Path sourcePath) {
        try {
            String workspace = System.getenv("WORKSPACE");
            Path baseDir = (workspace != null && !workspace.isBlank())
                    ? Path.of(workspace, "artifacts", "selenium-upload")
                    : Path.of(System.getProperty("java.io.tmpdir"), "selenium-upload");

            Files.createDirectories(baseDir);

            String originalName = sourcePath.getFileName().toString();
            String baseName = originalName.toLowerCase().endsWith(".pdf")
                    ? originalName.substring(0, originalName.length() - 4)
                    : originalName;

            String uniqueName = baseName + "-" + System.currentTimeMillis() + "-" + UUID.randomUUID() + ".pdf";
            Path targetPath = baseDir.resolve(uniqueName).toAbsolutePath().normalize();

            Files.copy(sourcePath, targetPath, StandardCopyOption.REPLACE_EXISTING);
            assertFileExists(targetPath);
            return targetPath;
        } catch (IOException e) {
            throw new RuntimeException("Failed to create PDF copy: " + e.getMessage(), e);
        }
    }

    private void assertFileExists(Path outputPath) {
        try {
            Path p = outputPath.toAbsolutePath().normalize();
            if (!Files.exists(p) || !Files.isRegularFile(p) || !Files.isReadable(p) || Files.size(p) == 0L) {
                throw new IllegalStateException("PDF was not created as a readable file: " + p);
            }
        } catch (IOException e) {
            throw new IllegalStateException("Unable to verify created PDF: " + outputPath, e);
        }
    }

    // Prepare a local copy of the source file in artifacts/selenium-upload and return canonical path
    public String prepareUploadFile(String sourcePath) throws IOException {
        Path uploadDir = Paths.get(System.getProperty("user.dir"), "artifacts", "selenium-upload");
        Files.createDirectories(uploadDir);
        Path source = Paths.get(sourcePath).toAbsolutePath().normalize();
        Path localCopy = uploadDir.resolve(source.getFileName());
        Files.copy(source, localCopy, java.nio.file.StandardCopyOption.REPLACE_EXISTING);
        return localCopy.toFile().getCanonicalPath();
    }



    private String safe(String s) {
        return s == null ? "" : s;
    }

}
