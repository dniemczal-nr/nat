package com.util;

import java.io.IOException;
import java.nio.file.*;
import java.util.concurrent.TimeUnit;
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
        System.out.println("Has Any File Directory: " + Constants.sDownloadDirectory);
        try (Stream<Path> files = Files.list(Constants.sDownloadDirectory)) {
            return files.anyMatch(Files::isRegularFile);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    private boolean hasOngoingDownload() {
        System.out.println("Has Ongoing Download Directory: " + Constants.sDownloadDirectory);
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
        System.out.println("DOWNLOAD DIRECTORY USED: " + Constants.sDownloadDirectory);
        try (Stream<Path> files = Files.list(Constants.sDownloadDirectory)) {
            return files.filter(Files::isRegularFile).map(file -> file.getFileName().toString()).anyMatch(this::isValidReportPdfName);
        } catch (IOException e) {
            throw new RuntimeException("Error checking report PDF download", e);
        }
    }

    private boolean isValidReportPdfName(String fileName) {
        return fileName.matches("report( \\(\\d+\\))?\\.pdf");
    }
}
