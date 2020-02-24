package com.netreveal.support;

import java.util.Optional;

public class FraudCriteria {

    private String category;
    private String subCategory;
    private String risk;
    private String reason;
    private String comment;
    private String action;

    public void setValues(String field, String value) {
        switch (field) {
            case "Reason":
                reason = value;
                break;
            case "Comment":
                comment = value;
                break;
            case "Category":
                category = value;
                break;
            case "Subcategory":
                subCategory = value;
                break;
            case "Risk":
                risk = value;
                break;
            case "Action Taken":
                action = value;
                break;
            default:
                System.out.println("Wrong value please choose: Category, Sub-Category or Risk etc");
                break;
        }
    }

    public String getCategory() {
        return Optional.ofNullable(category).orElse("");
    }

    public String getSubCategory() {
        return Optional.ofNullable(subCategory).orElse("");
    }

    public String getRisk() {
        return Optional.ofNullable(risk).orElse("");
    }

    public String getReason() {
        return Optional.ofNullable(reason).orElse("");
    }

    public String getComment() {
        return Optional.ofNullable(comment).orElse("");
    }

    public String getAction() {
        return Optional.ofNullable(action).orElse("");
    }
}
