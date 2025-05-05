package com.netreveal.support.generators;

import com.netreveal.support.FileReaderSupport;

import java.util.ArrayList;

public class CsvReader {
    public ArrayList<MessageCsvRow> read(String filename) {
        ArrayList<MessageCsvRow> messageCsvRows = new ArrayList<>();
        String fileContent = FileReaderSupport.read(filename);
        String[] lines = fileContent.split("\n");
        for (String line : lines) {
            String[] fields = line.split(";");
            MessageCsvRow messageCsvRow = new MessageCsvRow(fields[0], fields[1], fields[2], fields[3], fields[4],
                    fields[5], fields[6], fields[7], fields[8], fields[9], fields[10], fields[11], fields[12],
                    fields[13], fields[14],
                    fields[15]);
            messageCsvRows.add(messageCsvRow);
        }
        return messageCsvRows;
    }
}
