package com.util;

import org.apache.commons.io.FileUtils;

import java.io.*;

public class FileFactory {

    public static File getLastModified(String directoryPath) {
        File directory = new File(directoryPath);
        File[] files = directory.listFiles(File::isFile);
        long lastModifiedTime = Long.MIN_VALUE;
        File chosenFile = null;

        if (files != null) {
            for (File file : files) {
                if (file.lastModified() > lastModifiedTime) {
                    chosenFile = file;
                    lastModifiedTime = file.lastModified();
                }
            }
        }
        return chosenFile;
    }

    public static void removeFilesFromFolder(String pathToDirectory) {
        try {
            FileUtils.cleanDirectory(new File(pathToDirectory));
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private static String returnValueConfigFile(String pathToFile, String valueFromFile) {

        FileReader fileReader = null;
        try {
            fileReader = new FileReader(pathToFile);
            BufferedReader br = new BufferedReader(fileReader);

            String line;
            while ((line = br.readLine()) != null) {
                if (line.contains(valueFromFile) && line.contains(":")) {
                    return substringValueFromString(line);
                }
            }
        } catch (FileNotFoundException e) {
            e.printStackTrace();
        } catch (IOException e) {
            e.printStackTrace();
        }
        return "Fail file not found";
    }

    private static String substringValueFromString(String text) {
        String[] split = text.split("'");
        String insideValue = split[1];
        return insideValue;
    }

    public static String returnConstValueFromConfigFile(String valueFromConfigFile, String path) {
        switch (valueFromConfigFile) {
            case "AppAddress":
                return returnValueConfigFile(path, "externalIp");
            case "AppPort":
                return "3" + returnValueConfigFile(path, "portMask") + "80";
            default:
                return "bad value please use AppPort or AppIp";
        }
    }

}
