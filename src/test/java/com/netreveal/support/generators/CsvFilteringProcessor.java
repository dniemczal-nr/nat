package com.netreveal.support.generators;

import java.util.ArrayList;

class CsvFilteringProcessor {
    ArrayList<MessageCsvRow> filter(ArrayList<MessageCsvRow> messageCsvRows) {
        ArrayList<MessageCsvRow> filteredMessageCsvRows = new ArrayList<>();
        for (MessageCsvRow messageCsvRow : messageCsvRows) {
            if (messageCsvRow.present().contains("TRUE")) {
                filteredMessageCsvRows.add(messageCsvRow);
            }
        }
        return filteredMessageCsvRows;
    }
}
