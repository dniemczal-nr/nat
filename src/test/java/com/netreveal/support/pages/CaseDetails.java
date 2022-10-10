package com.netreveal.support.pages;

public class CaseDetails {

    private String name;
    private String description;
    private String orgUnit;
    private String category;
    private String subCategory;
    private String risk;
    private String alternativeIdentifier;
    private String dueDate;

    public void setValues(String field, String value) {
        switch (field) {
            case "Name":
                name = value;
                break;
            case "Description":
                description = value;
                break;
            case "Organization Unit":
                orgUnit = value;
                break;
            case "Category":
                category = value;
                break;
            case "Sub-Category":
                subCategory = value;
                break;
            case "Risk":
                risk = value;
                break;
            case "Alternative Identifier":
                alternativeIdentifier = value;
                break;
            case "Due Date":
                dueDate = value;
                break;
            default:
                break;
        }
    }

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public String getOrgUnit() {
        return orgUnit;
    }

    public String getCategory() {
        return category;
    }

    public String getSubCategory() {
        return subCategory;
    }

    public String getRisk() {
        return risk;
    }

    public String getAlternativeIdentifier() {
        return alternativeIdentifier;
    }

    public String getDueDate() {
        return dueDate;
    }
}
