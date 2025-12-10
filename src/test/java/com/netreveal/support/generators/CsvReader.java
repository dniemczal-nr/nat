package com.netreveal.support.generators;

import com.netreveal.support.FileReaderSupport;

import java.util.ArrayList;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class CsvReader {
    private static final Logger logger = LoggerFactory.getLogger(CsvReader.class);
    private static final int EXPECTED_COLUMNS = 16;

    public ArrayList<MessageCsvRow> read(String filename) {
        ArrayList<MessageCsvRow> messageCsvRows = new ArrayList<>();
        String fileContent = FileReaderSupport.read(filename);
        String[] lines = fileContent.split("\n");
        for (String line : lines) {
            String[] fields = line.split(";");
            String[] normalizedFields = new String[EXPECTED_COLUMNS];
            
            for (int i = 0; i < EXPECTED_COLUMNS; i++) {
                if (i < fields.length) {
                    normalizedFields[i] = fields[i];
                } else {
                    normalizedFields[i] = "";
                }
            }
            
            if (fields.length < EXPECTED_COLUMNS) {
                logger.debug("Nieprawidłowa liczba kolumn w wierszu CSV. Oczekiwano {} kolumn, znaleziono {}. Wiersz: {}",
                        EXPECTED_COLUMNS, fields.length, line);
            }
            
            MessageCsvRow messageCsvRow = new MessageCsvRow(
                    normalizedFields[0], normalizedFields[1], normalizedFields[2], normalizedFields[3],
                    normalizedFields[4], normalizedFields[5], normalizedFields[6], normalizedFields[7],
                    normalizedFields[8], normalizedFields[9], normalizedFields[10], normalizedFields[11],
                    normalizedFields[12], normalizedFields[13], normalizedFields[14], normalizedFields[15]);
            messageCsvRows.add(messageCsvRow);
        }
        return messageCsvRows;
    }
}
