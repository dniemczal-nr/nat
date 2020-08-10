package com.netreveal.support.pages;

public class EimCreateEmail {
    private String body = "";
    private String subject = "";
    private String to = "";

    public void setValues(String field, String value) {
        switch (field) {
            case "Subject":
                subject = value;
                break;
            case "Body":
                body = value;
                break;
            case "To":
                to = value;
                break;
            default:
                break;
        }
    }

    public String getBody() {
        return body;
    }

    public String getSubject() {
        return subject;
    }

    public String getTo() {
        return to;
    }
}
