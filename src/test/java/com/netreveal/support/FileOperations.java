package com.netreveal.support;

import java.io.File;
import java.io.IOException;

public class FileOperations {

    public File createFolder(String directory) {
        File dir = new File(directory);
        dir.mkdir();
        return dir;
    }

    public void deleteFolder(String directory) {
        File dir = new File (directory);
        dir.delete();
    }

    public File createFile(String filename, String directory) throws IOException {
        File file = new File(directory + "/" + filename);
        file.createNewFile();
        return file;
    }

    public void deleteFile(String filename, String directory) {
        File file = new File(directory + "/" + filename);
        file.delete();
    }
}