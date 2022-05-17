package com.netreveal.support;

import java.util.HashMap;
import java.util.LinkedList;

public class TransformedSwiftMessage {
    private String msgID;
    private LinkedList<HashMap<String, String>> values = new LinkedList<>();

    public void setMsgID(String msgID) {
        this.msgID = msgID;
    }

    public String getMsgID() {
        return msgID;
    }

    public void setDataSourceFieldValue(int seq, String dsField, String value) {
        String oldValue = values.get(seq).get(dsField);
        if (oldValue != null) {
            String newValue = oldValue + value + '\n';
            values.get(seq).put(dsField, newValue);
        } else {
            values.get(seq).put(dsField, value + '\n');
        }
    }

    public void addNewSequence() {
        values.add(new HashMap<>());
    }

    public String getValueOfDataSourceField(int seq, String dsField) {
        if (seq < values.size()) {
            if (values.get(seq).containsKey(dsField)) {
                return values.get(seq).get(dsField);
            }
        }
        return "";
    }
}