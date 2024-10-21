package com.netreveal.support;

import java.io.FileInputStream;
import java.io.IOException;

public class FileReaderSupport {
    public static String read(String path) {
        try (FileInputStream fis = new FileInputStream(path)) {
            return new String(fis.readAllBytes());
        } catch (IOException e) {
            return "Error: " + e.getMessage();
        }
    }
}
