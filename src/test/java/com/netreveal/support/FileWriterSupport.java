package com.netreveal.support;

import java.io.FileWriter;
import java.io.IOException;

public class FileWriterSupport {
    public static void write(String path, String content) {
        try (FileWriter fw = new FileWriter(path)) {
            fw.write(content);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public static void appendToFile(String outputFileName, String s) {
        try (FileWriter fw = new FileWriter(outputFileName, true)) {
            fw.append("\n").append(s);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
