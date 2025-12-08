package com.netreveal.support.generators;

import java.util.ArrayList;

public class GeneratorMxMessages {
    public static void main(String[] args) {
        CsvReader csvReader = new CsvReader();
        ArrayList<MessageCsvRow> messageCsvRows = csvReader.read("msgGenerationTemplate.csv");
        CsvFilteringProcessor csvFilteringProcessor = new CsvFilteringProcessor();
        ArrayList<MessageCsvRow> filteredMessageCsvRows = csvFilteringProcessor.filter(messageCsvRows);
        MessageGenerator messageGenerator = new MessageGenerator();
        messageGenerator.generate(filteredMessageCsvRows);
    }
}

