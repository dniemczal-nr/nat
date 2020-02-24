package com.netreveal.support;

import java.util.Optional;

public class SubjectsData {
    //personal
    private String title;
    private String category;
    private String firstName;
    private String profession;

    private String middleName;
    private String nationality;
    private String lastName;
    private String countryOfResidence;
    private String suffix;
    private String taxNumber;
    private String gender;
    private String dateOfBirth;

    //corporate
    private String name;
    private String registrationNumber;
    private String primaryActivity;
    private String secondaryActivity;
    private String countryOfIncorporation;
    private String vatNumber;
    private String dateOfIncorporation;

    //need to add more cases
    void setValues(String field, String value) {
        switch (field) {
            case "Title":
                title = value;
                break;
            case "Category":
                category = value;
                break;
            case "First Name":
                firstName = value;
                break;
            case "Profession":
                profession = value;
                break;
            case "Middle Name":
                middleName = value;
                break;
            case "Nationality":
                nationality = value;
                break;
            case "Last Name":
                lastName = value;
                break;
            case "Date Of Birth":
                dateOfBirth = value;
                break;
            default:
                break;
        }
    }

    public String getTitle() {
        return Optional.ofNullable(title).orElse("");
    }

    public String getCategory() {
        return Optional.ofNullable(category).orElse("");
    }

    public String getFirstName() {
        return Optional.ofNullable(firstName).orElse("");
    }

    public String getProfession() {
        return Optional.ofNullable(profession).orElse("");
    }

    public String getMiddleName() {
        return Optional.ofNullable(middleName).orElse("");
    }

    public String getNationality() {
        return Optional.ofNullable(nationality).orElse("");
    }

    public String getLastName() {
        return Optional.ofNullable(lastName).orElse("");
    }

    public String getCountryOfResidence() {
        return Optional.ofNullable(countryOfResidence).orElse("");
    }

    public String getSuffix() {
        return Optional.ofNullable(suffix).orElse("");
    }

    public String getTaxNumber() {
        return Optional.ofNullable(taxNumber).orElse("");
    }

    public String getGender() {
        return Optional.ofNullable(gender).orElse("");
    }

    public String getDateOfBirth() {
        return Optional.ofNullable(dateOfBirth).orElse("");
    }

    public String getName() {
        return Optional.ofNullable(name).orElse("");
    }

    public String getRegistrationNumber() {
        return Optional.ofNullable(registrationNumber).orElse("");
    }

    public String getPrimaryActivity() {
        return Optional.ofNullable(primaryActivity).orElse("");
    }

    public String getSecondaryActivity() {
        return Optional.ofNullable(secondaryActivity).orElse("");
    }

    public String getCountryOfIncorporation() {
        return Optional.ofNullable(countryOfIncorporation).orElse("");
    }

    public String getVatNumber() {
        return Optional.ofNullable(vatNumber).orElse("");
    }

    public String getDateOfIncorporation() {
        return Optional.ofNullable(dateOfIncorporation).orElse("");
    }










}
