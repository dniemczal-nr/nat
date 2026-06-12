package com.netreveal.support;

import java.util.ArrayList;
import java.util.List;

public class IfsBatchHandler {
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
        FileWriterSupport.write(
                getPath(this.fileName),
                batchRows.stream().reduce("", (a, b) -> a + System.lineSeparator() + b)
        );
        return this;   
    }
    
    public String getPath(String fileName) {
        String localPath = "testFiles/IfsBatchHandler/";
        return localPath + fileName;
    }

    
    
    
}
