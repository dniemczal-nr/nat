package com.adhoc;

import com.netreveal.support.FileReaderSupport;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class XmlParser {
    public static void main(String[] args) {
        String filePath = "testFiles/mxMessagesCheck/0001.xml.out";

        // 2) Read entire XML into a single string
        String xmlContent = FileReaderSupport.read(filePath);

        // 3) Prepare a regex to find <check>...</check> occurrences
        //    "(.*?)" captures text in a non-greedy manner between <check> and </check>
        Pattern pattern = Pattern.compile("<check>(.*?)</check>", Pattern.DOTALL);
        Matcher matcher = pattern.matcher(xmlContent);

        // 4) Iterate through all matches and print the text inside each <check> tag
        boolean foundAny = false;
        while (matcher.find()) {
            foundAny = true;
            // Group(1) is the text matched by (.*?)
            String checkContent = matcher.group(1).trim();
            System.out.println("check: " + checkContent);
        }

        if (!foundAny) {
            System.out.println("No <check> tags found in the file.");
        }

    }
}