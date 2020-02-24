package com.netreveal.pages.other.subjects;

import java.util.Optional;

public class SubjectSearch {
    private String dateOfBirth;

    //need to add more cases
    void setValues(String field, String value) {
        switch (field) {
            case "Title":
                dateOfBirth = value;
                break;
            default:
                break;
        }
    }

    public String getDateOfBirth() {
        return Optional.ofNullable(dateOfBirth).orElse("");
    }
}
