package com.netreveal.support;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import java.io.FileWriter;
import java.io.IOException;
import java.util.List;

public class FileWriterSupport {
    private static final Logger logger = LogManager.getLogger(FileWriterSupport.class);

    public static void write(String path, String content, boolean append) {
        try (FileWriter fw = new FileWriter(path, append)) {
            fw.write(content);
        } catch (IOException e) {
            logger.error("Failed to write to file: {}", path, e);
        }
    }

    // Overloaded method: defaults to append mode
    public static void write(String path, String content) {
        write(path, content, true);
    }

    public static void write(String filePath, List<String> lines, boolean append) {
        try (FileWriter fw = new FileWriter(filePath, append)) {
            for (String line : lines) {
                fw.write(line);
                fw.write(System.lineSeparator());
            }
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }
}