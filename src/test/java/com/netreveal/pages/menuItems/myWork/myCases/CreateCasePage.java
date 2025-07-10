package com.netreveal.pages.menuItems.myWork.myCases;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.CreateCase;
import org.openqa.selenium.ElementClickInterceptedException;
import org.openqa.selenium.ElementNotVisibleException;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.*;

public class CreateCasePage extends CommonNetRevealPage<CreateCasePage> {
    public static CreateCasePage initCreateCasePage() {
        return new CreateCasePage().get();
    }

    @FindBy(xpath = "//input[contains(@id,'NameCreateCase')]")
    private WebElement name;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateCase')]")
    private WebElement description;

    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement domainType;

    @FindBy(xpath = "//select[contains(@name,'CASE_RISK')]")
    private WebElement riskDropdown;

    @FindBy(xpath = "//select[contains(@id,'ORGANIZATION_UNIT')]")
    private WebElement orgUnit;

    @FindBy(xpath = "//select[contains(@id,'CASE_RISK')]")
    private WebElement risk;

    @FindBy(xpath = "//select[contains(@id,'CASE_REASON')]")
    private WebElement caseReason;

    @FindBy(xpath = "//select[contains(@id,'ORDER_TYPE')]")
    private WebElement orderType;

    @FindBy(xpath = "//select[contains(@id,'VM_AML_LEGISLATION')]")
    private WebElement legislationDropdown;

    @FindBy(xpath = "//select[contains(@id,'VM_AML_DISCLOSURE_LINKED')]")
    private WebElement orderLinkedToDisclosureDropdown;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//input[contains(@id,'DueDate')]")
    private WebElement dueDate;

    @FindBy(xpath = "//div[contains(@id,'datepicker')]//button[contains(text(),'Today')]")
    private WebElement todayButton;

    @FindBy(xpath = "(//td[contains(@class, 'datepicker-today')])[1]")
    private WebElement todayHighlightedCalendarDayButton;

    @FindBy(xpath = "//*[contains(@id,'DOMAIN_ID')]")
    private WebElement typeSubTypeDropdown;

    @FindBy(xpath = "//*[contains(@id,'ORGUNIT_CODE')]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//*[contains(@id,'REPORTING_SEGMENT')]")
    private WebElement reportingSegmentDropdown;

    public void fillCreateCaseFieldsAml(CreateCase createCase) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName());
        waits.waitForElementVisibility(description);
        description.sendKeys(createCase.getDescription());
        waits.waitForElementVisibility(domainType);
        utils.chooseValueFromSelectDropdown(domainType, createCase.getDomainType());
        waits.waitForElementVisibility(orgUnit);
        utils.chooseValueFromSelectDropdown(orgUnit, createCase.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillCreateCaseFieldsOdd(CreateCase createCase) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName());
        waits.waitForElementVisibility(description);
        description.sendKeys(createCase.getDescription());
        waits.waitForElementVisibility(domainType);
        utils.chooseValueFromSelectDropdown(domainType, createCase.getDomainType());
        waits.waitForElementVisibility(orgUnit);
        utils.chooseValueFromSelectDropdown(orgUnit, createCase.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementVisibility(dueDate);
        dueDate.sendKeys(createCase.getDueDate());
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillCreateCaseFieldsWlm(CreateCase createCase) {
        String nameToPass = createCase.getName();
        if (nameToPass.contains("timestamp")) {
            nameToPass = nameToPass.replace("timestamp", utils.getTextWithUniqueTimestamp(""));
        }
        waits.waitForElementVisibility(name);
        name.sendKeys(nameToPass);
        waits.waitForElementVisibility(description);
        description.sendKeys(createCase.getDescription());
        waits.waitForElementVisibility(domainType);
        utils.chooseValueFromSelectDropdown(domainType, createCase.getDomainType());
        waits.waitForElementVisibility(orgUnit);
        utils.chooseValueFromSelectDropdown(orgUnit, createCase.getOrgUnit());
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementVisibility(riskDropdown);
        utils.chooseValueFromSelectDropdown(riskDropdown, "High");
        waits.waitForElementToBeClickableAndClick(dueDate);
        int i = 0;
        while (i < 5) {
            try {
                waits.waitForElementToBeClickableAndClick(todayHighlightedCalendarDayButton);
                i = 5;
            } catch (ElementClickInterceptedException e) {
                i++;
            }
        }
        waits.waitForElementInvisibility(todayHighlightedCalendarDayButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void linkToNewCaseCreateWLM(CreateCase createCase) {
        waits.waitForElementVisibility(name);
        name.sendKeys(createCase.getName());
        waits.waitForElementVisibility(description);
        description.sendKeys(createCase.getDescription());
        waits.waitForElementVisibility(continueButton);
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementVisibility(dueDate);
        waits.waitForElementToBeClickableAndClick(dueDate);
        waits.waitForElementToBeClickableAndClick(todayButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillCreateCaseFields(CreateCase createCase) {
        // Map each field's name to the action needed to fill it (if value is not null)
        Map<String, Runnable> fieldFillers = new LinkedHashMap<>();
        if (createCase.getName() != null) {
            fieldFillers.put("name", () -> fillFieldIfVisible(name, createCase.getName()));
        }
        if (createCase.getDescription() != null) {
            fieldFillers.put("description", () -> fillFieldIfVisible(description, createCase.getDescription()));
        }
        if (createCase.getDomainType() != null) {
            fieldFillers.put("domainType", () -> fillDropdownIfVisible(domainType, createCase.getDomainType()));
        }
        if (createCase.getRiskDropdown() != null) {
            fieldFillers.put("riskDropdown", () -> fillDropdownIfVisible(riskDropdown, createCase.getRiskDropdown()));
        }
        if (createCase.getOrgUnit() != null) {
            fieldFillers.put("orgUnit", () -> fillDropdownIfVisible(orgUnit, createCase.getOrgUnit()));
        }
        if (createCase.getRisk() != null) {
            fieldFillers.put("risk", () -> fillDropdownIfVisible(risk, createCase.getRisk()));
        }
        if (createCase.getCaseReason() != null) {
            fieldFillers.put("caseReason", () -> fillDropdownIfVisible(caseReason, createCase.getCaseReason()));
        }
        if (createCase.getOrderType() != null) {
            fieldFillers.put("orderType", () -> fillDropdownIfVisible(orderType, createCase.getOrderType()));
        }
        if (createCase.getLegislationDropdown() != null) {
            fieldFillers.put("legislationDropdown", () -> fillDropdownIfVisible(legislationDropdown, createCase.getLegislationDropdown()));
        }
        if (createCase.getOrderLinkedToDisclosureDropdown() != null) {
            fieldFillers.put("orderLinkedToDisclosureDropdown", () -> fillDropdownIfVisible(orderLinkedToDisclosureDropdown, createCase.getOrderLinkedToDisclosureDropdown()));
        }
        if (createCase.getDueDate() != null) {
            fieldFillers.put("dueDate", () -> fillFieldIfVisible(dueDate, createCase.getDueDate()));
        }
        if (createCase.getTypeSubTypeDropdown() != null) {
            fieldFillers.put("typeSubTypeDropdown", () -> fillDropdownIfVisible(typeSubTypeDropdown, createCase.getTypeSubTypeDropdown()));
        }
        if (createCase.getOrgUnitDropdown() != null) {
            fieldFillers.put("orgUnitDropdown", () -> fillDropdownIfVisible(orgUnitDropdown, createCase.getOrgUnitDropdown()));
        }
        if (createCase.getReportingSegmentDropdown() != null) {
            fieldFillers.put("reportingSegmentDropdown", () -> fillDropdownIfVisible(reportingSegmentDropdown, createCase.getReportingSegmentDropdown()));
        }

        Set<String> fieldsToFill = new LinkedHashSet<>(fieldFillers.keySet());

        while (!fieldsToFill.isEmpty()) {
            Set<String> notFilled = new LinkedHashSet<>();
            for (String fieldName : fieldsToFill) {
                try {
                    fieldFillers.get(fieldName).run();
                } catch (NoSuchElementException | TimeoutException | ElementNotVisibleException e) {
                    // Field not present, will try again after continue
                    notFilled.add(fieldName);
                }
            }
            if (!notFilled.isEmpty()) {
                // Try "Continue" only if there are still unprocessed fields
                try {
                    waits.waitForElementToBeClickableAndClick(continueButton);
                } catch (Exception e) {
                    throw new RuntimeException("Some provided fields were never found: " + notFilled, e);
                }
                fieldsToFill = notFilled;
            } else {
                break;
            }
        }
        waits.waitForElementToBeClickable(saveButton);
    }

    private void fillFieldIfVisible(WebElement element, String value) {
        waits.waitForElementVisibility(element);
        element.clear();
        element.sendKeys(value);
    }

    private void fillDropdownIfVisible(WebElement element, String value) {
        waits.waitForElementVisibility(element);
        utils.chooseValueFromSelectDropdown(element, value);
    }
}