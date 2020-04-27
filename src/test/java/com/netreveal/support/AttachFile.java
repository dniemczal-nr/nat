package com.netreveal.support;

import java.util.Optional;

public class AttachFile {

    private String documentName;
    private String comment;
    private String pathToFile;
    private String pathToEmptyFile;

    void setValues(String field, String value) {
        switch (field.toLowerCase()) {
            case "name":
                documentName = value;
                break;
            case "comment":
                comment = value;
                break;
            case "file path":
                pathToFile = value;
                break;
            case "empty file path":
                pathToEmptyFile = value;
                break;
            default:
                break;
        }
    }

    public String getPathToEmptyFile() {
        return Optional.ofNullable(pathToEmptyFile).orElse("");
    }

    public String getDocumentName() {
        return Optional.ofNullable(documentName).orElse("");
    }

    public String getComment() {
        return Optional.ofNullable(comment).orElse("");
    }

    public String getPathToFile() {
        return Optional.ofNullable(pathToFile).orElse("");
    }

}
