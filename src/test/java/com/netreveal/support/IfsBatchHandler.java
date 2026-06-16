package com.netreveal.support;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;

public class IfsBatchHandler {
    private static final Path IFS_BATCH_HANDLER_DIR = Paths.get(
            System.getProperty("user.dir"),
            "target",
            "test-classes",
            "testFiles",
            "IfsBatchHandler");

    private final ArrayList<String> batchRows = new ArrayList<>();
    private String fileName;
    
    public IfsBatchHandler clean() {
        batchRows.clear();
        fileName = null;
        return this;
    }
    
    public IfsBatchHandler putArray(List<String> rows) {
        batchRows.addAll(rows);
        return this;
    }
    
    public IfsBatchHandler nameFile(String fileName) {
        this.fileName = fileName;
        return this;
    }
    
    public IfsBatchHandler save() {
        Path filePath = IFS_BATCH_HANDLER_DIR.resolve(this.fileName);
        String content = String.join(System.lineSeparator(), batchRows);
        try {
            Files.createDirectories(filePath.getParent());
            Files.writeString(filePath, content + System.lineSeparator());
        } catch (IOException e) {
            throw new RuntimeException("Unable to write IFS batch file: " + filePath, e);
        }
        return this;   
    }
    
    public String getPath(String fileName) {
        return IFS_BATCH_HANDLER_DIR.resolve(fileName).toString();
    }

    
    
    
}
