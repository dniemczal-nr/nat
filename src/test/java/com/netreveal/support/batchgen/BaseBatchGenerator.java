package com.netreveal.support.batchgen;

import com.netreveal.support.CommonDataHolder;

import java.util.regex.Pattern;

public abstract class BaseBatchGenerator {
    protected final String ifsTemplate;
    protected CommonDataHolder dataHolder;
    protected String[] listOfFields;


    public BaseBatchGenerator(String ifsTemplate) {
        this.ifsTemplate = ifsTemplate;
        dataHolder = CommonDataHolder.getInstance();
    }

    public void generateRowFromTemplate(String editorDriver) {
        // Split with "^]", join with "\u001D"
        String templateDelimiter = "^]";
        listOfFields = this.ifsTemplate.split(Pattern.quote(templateDelimiter), -1);
        if (editorDriver == null || editorDriver.isEmpty()) {
            buildRow();
            return;
        }
        String[] drivers = editorDriver.split(",");
        for (String pair : drivers) {
            String[] parts = pair.split(":", 2);
            if (parts.length < 2) {
                continue;
            }
            int key = Integer.parseInt(parts[0]);
            String val = parts[1];
            editField(key, val);
        }
        buildRow();
    }

    public void editField(int key, String val) {
        if (key >= 0 && key < listOfFields.length) {
            listOfFields[key] = val;
        }
    }

    public String buildRow() {
        // Join fields with the actual Group Separator for the output
        return String.join("\u001D", listOfFields);
    }
}
