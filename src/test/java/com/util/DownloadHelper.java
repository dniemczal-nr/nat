package com.util;

import org.openqa.selenium.WebDriver;

import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.file.*;
import java.time.Duration;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;
import java.util.stream.Stream;

public class DownloadHelper {

    private static final int TIMEOUT_SECONDS = 30;
    private static final long POLL_INTERVAL_MS = 500;

    public void prepareDownloadDirectory() {
        try {
            Path dir = Constants.sDownloadDirectory;
            if (Files.notExists(dir)) {
                Files.createDirectories(dir);
                return;
            }
            try (Stream<Path> files = Files.list(dir)) {
                files.forEach(file -> {
                    try {
                        Files.deleteIfExists(file);
                    } catch (IOException e) {
                        throw new RuntimeException("Failed to delete: " + file, e);
                    }
                });
            }
        } catch (IOException e) {
            throw new RuntimeException("Failed to prepare download directory", e);
        }
    }

    public void waitForFileDownload() {
        long endTime = System.currentTimeMillis() + TimeUnit.SECONDS.toMillis(TIMEOUT_SECONDS);
        while (System.currentTimeMillis() < endTime) {
            if (hasOngoingDownload()) {
                sleep();
                continue;
            }
            if (hasAnyFile()) {
                return;
            }
            sleep();
        }
        throw new RuntimeException(
                "File download did not complete within " + TIMEOUT_SECONDS + " seconds");
    }

    private boolean hasAnyFile() {
        try (Stream<Path> files = Files.list(Constants.sDownloadDirectory)) {
            return files.anyMatch(Files::isRegularFile);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    private boolean hasOngoingDownload() {
        try (Stream<Path> files = Files.list(Constants.sDownloadDirectory)) {
            return files.anyMatch(file -> {
                String name = file.getFileName().toString().toLowerCase();
                return name.endsWith(".crdownload")
                        || name.endsWith(".part")
                        || name.endsWith(".tmp")
                        || name.endsWith(".download");
            });
        } catch (IOException e) {
            throw new RuntimeException("Error checking ongoing downloads", e);
        }
    }

    private void sleep() {
        try {
            Thread.sleep(POLL_INTERVAL_MS);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new RuntimeException(e);
        }
    }

    public boolean isReportPdfDownloaded() {
        try (Stream<Path> files = Files.list(Constants.sDownloadDirectory)) {
            return files.filter(Files::isRegularFile).map(file -> file.getFileName().toString()).anyMatch(this::isValidReportPdfName);
        } catch (IOException e) {
            throw new RuntimeException("Error checking report PDF download", e);
        }
    }

    public boolean isPdfDownloaded(String fileNameContains) {
        try (Stream<Path> files = Files.list(Constants.sDownloadDirectory)) {
            return files.filter(Files::isRegularFile)
                    .map(file -> file.getFileName().toString().toLowerCase())
                    .anyMatch(fileName -> fileName.endsWith(".pdf")
                            && fileName.contains(fileNameContains.toLowerCase()));
        } catch (IOException e) {
            throw new RuntimeException("Error checking PDF download", e);
        }
    }

    public boolean isPdfDownloaded() {
        try (Stream<Path> files = Files.list(Constants.sDownloadDirectory)) {
            return files.filter(Files::isRegularFile)
                    .map(file -> file.getFileName().toString().toLowerCase())
                    .anyMatch(fileName -> fileName.endsWith(".pdf"));
        } catch (IOException e) {
            throw new RuntimeException("Error checking PDF download", e);
        }
    }

    public boolean waitForPdfDownload(String fileNameContains, int timeoutSeconds) {
        long endTime = System.currentTimeMillis() + TimeUnit.SECONDS.toMillis(timeoutSeconds);
        while (System.currentTimeMillis() < endTime) {
            if (hasOngoingDownload()) {
                sleep();
                continue;
            }
            if (isPdfDownloaded(fileNameContains)) {
                return true;
            }
            sleep();
        }
        return false;
    }

    public boolean waitForPdfDownload(int timeoutSeconds) {
        long endTime = System.currentTimeMillis() + TimeUnit.SECONDS.toMillis(timeoutSeconds);
        while (System.currentTimeMillis() < endTime) {
            if (hasOngoingDownload()) {
                sleep();
                continue;
            }
            if (isPdfDownloaded()) {
                return true;
            }
            sleep();
        }
        return false;
    }

    public void downloadFile(WebDriver driver, String downloadUrl, String defaultFileName) {
        try {
            Files.createDirectories(Constants.sDownloadDirectory);

            String cookieHeader = driver.manage().getCookies().stream().map(c -> c.getName() + "=" + c.getValue()).collect(Collectors.joining("; "));
            URI downloadUri = URI.create(downloadUrl);
            if (!downloadUri.isAbsolute()) {
                downloadUri = URI.create(driver.getCurrentUrl()).resolve(downloadUrl);
            }

            HttpClient client = HttpClient.newBuilder().followRedirects(HttpClient.Redirect.NORMAL).connectTimeout(Duration.ofSeconds(30)).build();
            HttpRequest.Builder reqBuilder = HttpRequest.newBuilder().uri(downloadUri).timeout(Duration.ofMinutes(2)).GET();

            if (!cookieHeader.isEmpty()) {
                reqBuilder.header("Cookie", cookieHeader);
            }

            HttpResponse<InputStream> response = client.send(reqBuilder.build(), HttpResponse.BodyHandlers.ofInputStream());

            if (response.statusCode() < 200 || response.statusCode() >= 300) {
                throw new RuntimeException("Download failed with status: " + response.statusCode());
            }

            String actualFileName = extractFileNameFromResponse(response);
            if (actualFileName == null || actualFileName.isBlank()) {
                actualFileName = defaultFileName;
            }
            actualFileName = actualFileName.replace("\\", "_").replace("/", "_");

            Path targetFile = Constants.sDownloadDirectory.resolve(actualFileName);
            try (InputStream responseBody = response.body()) {
                Files.copy(responseBody, targetFile, StandardCopyOption.REPLACE_EXISTING);
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new RuntimeException("Error downloading file", e);
        } catch (IOException e) {
            throw new RuntimeException("Error downloading file", e);
        }
    }

    private boolean isValidReportPdfName(String fileName) {
        return fileName.matches("report( \\(\\d+\\))?\\.pdf");
    }

    public void verifyDownloadedFileName(WebDriver driver, String downloadUrl, String expectedFileName) {
        try {
            String cookieHeader = driver.manage().getCookies().stream().map(c -> c.getName() + "=" + c.getValue()).collect(Collectors.joining("; "));

            HttpClient client = HttpClient.newBuilder().followRedirects(HttpClient.Redirect.NORMAL).connectTimeout(Duration.ofSeconds(30)).build();

            HttpRequest.Builder reqBuilder = HttpRequest.newBuilder().uri(URI.create(downloadUrl)).timeout(Duration.ofMinutes(2)).GET();

            if (!cookieHeader.isEmpty()) {
                reqBuilder.header("Cookie", cookieHeader);
            }

            HttpResponse<InputStream> response = client.send(reqBuilder.build(), HttpResponse.BodyHandlers.ofInputStream());

            if (response.statusCode() < 200 || response.statusCode() >= 300) {
                throw new RuntimeException("Download failed with status: " + response.statusCode());
            }

            // you can check filename using below print and update extractFileNameFromResponse according to your need
            // System.out.println("Response headers: " + response.headers().map());

            String actualFileName = extractFileNameFromResponse(response);

            if (actualFileName == null || actualFileName.isBlank()) {
                throw new RuntimeException("Unable to determine downloaded filename");
            }

            String actualBaseName = actualFileName.substring(0, actualFileName.lastIndexOf('.'));

            if (!actualBaseName.startsWith(expectedFileName)) {
                throw new RuntimeException(
                        "Expected filename to start with: " + expectedFileName +
                                " but got: " + actualFileName);
            }

        } catch (IOException | InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new RuntimeException("Error verifying downloaded file name", e);
        }
    }

    private String extractFileNameFromResponse(HttpResponse<?> response) {
        String header = response.headers()
                .firstValue("Content-Disposition")
                .orElse("");

        if (!header.isBlank()) {

            String lower = header.toLowerCase();

            int starIndex = lower.indexOf("filename*=");
            if (starIndex != -1) {

                String value = header.substring(starIndex + 10).trim();

                // format: UTF-8''report.pdf
                int idx = value.indexOf("''");
                if (idx != -1) {
                    return value.substring(idx + 2);
                }

                return value;
            }

            int idx = lower.indexOf("filename=");
            if (idx != -1) {

                String filename = header.substring(idx + 9).trim();

                if (filename.startsWith("\"")) {
                    int end = filename.indexOf("\"", 1);
                    return filename.substring(1, end);
                }

                int semicolon = filename.indexOf(';');
                return (semicolon != -1)
                        ? filename.substring(0, semicolon).trim()
                        : filename;
            }
        }
        return null;
    }
}
