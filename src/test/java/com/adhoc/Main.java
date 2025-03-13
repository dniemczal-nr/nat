package com.adhoc;

import com.netreveal.support.FileReaderSupport;
import com.netreveal.support.FileWriterSupport;

import java.util.ArrayList;

public class Main {
//    public static void main(String[] args) {
//        MessagesMapper messagesMapper = new MessagesMapper();
//        messagesMapper.main();
//    }

    public static void main(String[] args) {
        String content = FileReaderSupport.read("to_filter");
        String[] lines = content.split("\n");
        ArrayList<String> filteredLines = new ArrayList<>();
        for (String line : lines) {
            boolean fits;
            String finalTag = line.split("\t")[0].split("/")[line.split("\t")[0].split("/").length - 1];
            fits = !finalTag.equalsIgnoreCase("ID");
            fits = fits && !finalTag.equalsIgnoreCase("CreDtTm");
            fits = fits && !finalTag.equalsIgnoreCase("MsgId");
            fits = fits && !finalTag.equalsIgnoreCase("NbOfTxs");
            fits = fits && !finalTag.equalsIgnoreCase("CtrlSum");
            fits = fits && !finalTag.equalsIgnoreCase("Amt");
            fits = fits && !finalTag.equalsIgnoreCase("Prtry");
            if (fits) {
                filteredLines.add(line);
            }
        }
        StringBuilder stringBuilder = new StringBuilder();
        for (String line : filteredLines) {
            stringBuilder.append(line).append("\n");
        }
        FileWriterSupport.write("filtered", stringBuilder.toString());
    }
}
