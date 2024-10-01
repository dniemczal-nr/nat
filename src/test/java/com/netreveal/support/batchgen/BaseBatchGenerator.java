package com.netreveal.support.batchgen;

import com.netreveal.support.CommonDataHolder;

public abstract sealed class BaseBatchGenerator permits AccountsBatchGenerator, CustomerBatchGenerator {
    protected final String ifsTemplate;
    protected CommonDataHolder dataHolder;
    protected String[] listOfFields;


    public BaseBatchGenerator(String ifsTemplate) {
        this.ifsTemplate = ifsTemplate;
        dataHolder = CommonDataHolder.getInstance();
    }

    public void generateRowFromTemplate(String editorDriver) {
        if (editorDriver.isEmpty()) {
            buildRow();
            return;
        }
        String[] drivers = editorDriver.split(",");
        listOfFields = this.ifsTemplate.split("\\|");
        for (String pair : drivers) {
            int key = Integer.parseInt(pair.split(":")[0]);
            String val = pair.split(":")[1];
            editField(key, val);
        }
        buildRow();
    }

    public void editField(int key, String val) {
        try {
            listOfFields[key] = val;
        } catch (NullPointerException exception) {
            listOfFields = this.ifsTemplate.split("\\|");
            listOfFields[key] = val;
        }
    }

    public String buildRow() {
        StringBuilder output = new StringBuilder();
        for (String field : listOfFields) {
            output.append(field).append("|");
        }
        return output.substring(0, output.length() - 1);
    }
}
