package com.netreveal.support.xptfgen;

import java.io.FileOutputStream;
import com.netreveal.support.FileReaderSupport;

public class XpathGeneratorRegexParsers {
    public void generateXpathFiles(String... args) {
        /* Read template of xpaths,
          Read regex of data,
          For each regex generate xpaths from templates,
          Write xpaths to file.
         */
        String xpathTemplate = FileReaderSupport.read(args[0]);
        String regexData = FileReaderSupport.read(args[1]);
        try (FileOutputStream fos = new FileOutputStream(args[2])) {
            for (String row : regexData.split("\n")) {
                String parsedName = row.split("\t")[0];
                String tagName = row.split("\t")[1].replace("/", "").replace("$", "");

                String[] xpaths = xpathTemplate.split("\n");
                int i = 1;
                for (String xpath : xpaths) {
                    xpath = xpath.replace("foo", parsedName + "_" + i);
                    String newXpath = xpath + tagName;
                    fos.write(newXpath.getBytes());
                    fos.write("\n".getBytes());
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
