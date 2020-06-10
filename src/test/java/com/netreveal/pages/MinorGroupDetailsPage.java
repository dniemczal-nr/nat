package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class MinorGroupDetailsPage extends CommonNetRevealPage<MinorGroupDetailsPage> {

    @FindBy(xpath = "//span[contains(@id,'MinorGroupCases')]")
    private WebElement casesButton;

    @FindBy(xpath = "//table[contains(@id, 'Case')]/tbody")
    private WebElement casesTableBody;

    @FindBy(xpath = "//table[contains(@id, 'Case')]//thead//tr[2]")
    private WebElement caseTableHead;

    @FindBy(xpath = "//span[contains(@id, 'EIM_Minorcase')]")
    private WebElement linkAnotherCaseToMinorGroup;

    public static MinorGroupDetailsPage initMinorGroupDetailsPage() {
        return new MinorGroupDetailsPage().get();
    }

    public void openCasesTab() {
        waits.waitForElementVisibility(casesButton);
        casesButton.click();
    }

    public void linkCaseToMinorGroup() {
        waits.waitForElementToBeClickableAndClick(linkAnotherCaseToMinorGroup);
    }

    public List<String> getLinkedCasesIdentifiers() {
        waits.waitForElementVisibility(casesTableBody);
        return casesTableBody.findElements(By.xpath(".//td[contains(@class, 'CASE_IDENTIFIER')]"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }
}
