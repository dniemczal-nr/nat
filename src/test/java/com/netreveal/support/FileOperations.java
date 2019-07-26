package com.netreveal.support;

import java.io.File;
import java.io.IOException;

public class FileOperations {

    public File createFolder(String directory) {
        File dir = new File(directory);
        dir.mkdir();
        return dir;
    }

    public void deleteFile(String filename) {
        File file = new File(filename);
        file.delete();
    }

    public void createFile(String filename, String directory) throws IOException {
        File file = new File(directory + "/" + filename);
        file.createNewFile();
    }
}