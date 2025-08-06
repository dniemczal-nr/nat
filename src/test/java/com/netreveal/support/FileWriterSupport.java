package com.netreveal.support;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import java.io.FileWriter;
import java.io.IOException;

public class FileWriterSupport {
    private static final Logger logger = LogManager.getLogger(FileWriterSupport.class);

    public static void write(String path, String content) {
        try (FileWriter fw = new FileWriter(path, true)) { // append mode
            fw.write(content);
        } catch (IOException e) {
            logger.error("Failed to write to file: {}", path, e);
        }
    }
}