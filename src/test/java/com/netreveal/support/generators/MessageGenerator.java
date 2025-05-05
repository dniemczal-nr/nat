package com.netreveal.support.generators;

import com.netreveal.support.FileReaderSupport;
import com.netreveal.support.FileWriterSupport;

import java.util.ArrayList;

class MessageGenerator {
    void generate(ArrayList<MessageCsvRow> messageCsvRows) {
        for (MessageCsvRow messageCsvRow : messageCsvRows) {
            String file = messageCsvRow.filePath() + "/" + messageCsvRow.filename();
            String template = FileReaderSupport.read(file);
            XpathModifier xpathModifier = new XpathModifier();
            String updatedXml = xpathModifier.insertXpathMain(template, messageCsvRow.realXpath(),
                    messageCsvRow.hittingValue());
            String additionalXpath = messageCsvRow.additionalXpath();
            if (!additionalXpath.isBlank() && !additionalXpath.contains("/Ccy")) {
                if (additionalXpath.contains("EimHdr")) {
                    additionalXpath = "/Body" + additionalXpath;
                    updatedXml = xpathModifier.insertXpathMain(updatedXml, additionalXpath,
                            messageCsvRow.additionalFieldValue());
                } else if (additionalXpath.contains("GrpHdr")) {
                    additionalXpath = "/Body/Document/" + messageCsvRow.realXpath().split("/")[3] + additionalXpath;
                    updatedXml = xpathModifier.insertXpathMain(updatedXml, additionalXpath,
                            messageCsvRow.additionalFieldValue());
                }
            } else if (additionalXpath.contains("Ccy")) {
                additionalXpath = "/Body/Document/" + messageCsvRow.realXpath().split("/")[3] + additionalXpath;
                updatedXml = xpathModifier.insertAttribute(updatedXml, additionalXpath, "Ccy",
                        messageCsvRow.additionalFieldValue());
            }
            FileWriterSupport.write("testFiles/mxMessagesCheck/" + messageCsvRow.id() + ".xml", updatedXml);
        }
    }
}
