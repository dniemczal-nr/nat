package com.netreveal.support;

import java.io.File;

public class FileOperations {

    public File createFolder(String localDirectory) {
        File dir = new File(localDirectory);
        dir.mkdir();
        return dir;
    }

    public void deleteFile(String filename) {
        File file = new File(filename);
        file.delete();
    }
}