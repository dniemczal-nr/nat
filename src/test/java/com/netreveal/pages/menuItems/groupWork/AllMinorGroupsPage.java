package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AllMinorGroupsPage extends CommonNetRevealPage<AllMinorGroupsPage> {

    @FindBy(xpath = "//input[contains(@id,'CreateMinorGroupDetails_Name')]")
    private WebElement nameField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//div[contains(text(),'Workflow action completed.')]")
    private WebElement successfulLabel;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'EIM_Name')][not(preceding-sibling::td/img[@alt='Row locked'])]/a)[1]")
    private WebElement firstNotLockedMinorGroupName;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement groupNameField;

    @FindBy(xpath = "//td[contains(@class,'UserNameResults')]/a")
    private WebElement groupNameButton;

    @FindBy(xpath = "(//input[contains(@name,'checkedRow')])[1]")
    private WebElement firstAvailableCheckbox;

    @FindBy(xpath = "(//input[contains(@name,'checkedRow')][not(@disabled)])[1]")
    private WebElement firstNotLockedCheckbox;

    @FindBy(xpath = "//a[contains(@title,'Assign Minor Group')]")
    private WebElement assignIcon;

    @FindBy(xpath = "//a[contains(@title,'Go To Next Page')]")
    private WebElement nextResultPage;

    @FindBy(xpath = "//div[contains(text(), 'locked')]")
    private WebElement lockedWarning;

    @FindBy(xpath = "//a[contains(@id,'back')]")
    private WebElement backButton;

    @FindBy(xpath = "//div[contains(text(),'no rows found')]")
    private WebElement noRowsFoundLabel;

    @FindBy(xpath = "//td[contains(@class,'Name')]/a")
    private WebElement firstMinorGroupName;

    public static AllMinorGroupsPage initAllMinorGroupsPage() {
        return new AllMinorGroupsPage().get();
    }

    public void fillRequiredFields() {
        waits.waitForElementVisibility(getHeader());
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST ");
        nameField.sendKeys(uniqueText);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(successfulLabel);
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//a[contains(@id,'MinorGroupKeyWorkflowActions')][contains(text(),'" + status + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectStatus(String status) {
        String path = "//select[contains(@id,'STATUS_CODE')]/option[contains(text(),\'" + status + "\')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstAvailableMinorGroup() {
        waits.waitForElementToBeClickableAndClick(firstNotLockedMinorGroupName);
    }

    public void selectGroupToWhomTheAlertWillBeAssigned(String groupName) {
        String name = "%" + groupName + "%";
        groupNameField.clear();
        groupNameField.sendKeys(name);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(groupNameButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isAppropriateNotePresent() {
        String path = "//textarea[contains(text(),'" + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstCheckbox() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCheckbox);
    }

    public void clickAssignIcon() {
        waits.waitForElementToBeClickableAndClick(assignIcon);
    }

    public void selectFirstNotLockedMinorGroup() {
        boolean found = false;
        while (!found) {
            By firstNotLockedMinorGroup = By.xpath("(//table[contains(@id,'ListMinorGroupResults')]//tbody"
                    + "//tr[not(.//img)]//td[contains(concat(' ',normalize-space(@class),' '),'Name')]/a)[1]");
            By firstMinorGroup = By.xpath("(//td[contains(concat(' ',normalize-space(@class),' '),"
                    + "'Name')]/a)[1]");
            waits.waitForElementToBeClickable(firstMinorGroup);
            while (!utils.isElementPresent(firstNotLockedMinorGroup)) {
                waits.waitForElementToBeClickableAndClick(nextResultPage);
            }
            waits.waitForElementToBeClickableAndClick(firstNotLockedMinorGroup);
            if (utils.isElementPresent(lockedWarning)) {
                clickBackButton();
            } else {
                found = true;
            }
        }
    }

    public void selectFirstNotLockedMinorGroupCheckbox() {
        boolean found = false;
        int counter = 1;
        while (!found) {
            if (utils.isElementPresent(noRowsFoundLabel)) {
                break;
            } else {
                for (int i = 3; i < 23; i++) {
                    waits.waitForElementVisibility(firstMinorGroupName);
                    if (utils.isElementPresent(nextResultPage)) {
                        String currentPage = "//span[contains(@class,'currentPageNumber')][contains(text(),'"
                                + counter + "')]";
                        waits.waitForElementVisibility(By.xpath(currentPage));
                    }
                    By firstNotLockedCheckboxPath = By.xpath("//table/tbody/tr[" + i + "][not(.//img)]/td[1]/input");
                    found = utils.isElementPresent(firstNotLockedCheckboxPath);
                    if (found) {
                        getMinorGroupName(i);
                        waits.waitForElementToBeClickableAndClick(firstNotLockedCheckbox);
                        break;
                    } else if (utils.isElementPresent(nextResultPage) && i == 22) {
                        waits.waitForElementToBeClickableAndClick(nextResultPage);
                        counter++;
                    }
                }
            }
        }
    }

    private String getMinorGroupName(int i) {
        Thread currentThread = Thread.currentThread();
        String minorGroupName = driver.findElement(By.xpath("//table/tbody/tr[" + i + "]/td[3]/a")).getText();
        scenarioDataContainer.putValue("minorGroupName" + currentThread.getId(), minorGroupName);
        return minorGroupName;
    }

    public void selectRememberedMinorGroup() {
        Thread currentThread = Thread.currentThread();
        Boolean found = false;
        int counter = 1;
        try {
            while (!found) {
                if (utils.isElementPresent(nextResultPage)) {
                    String currentPage = "//span[contains(@class,'currentPageNumber')][contains(text(),'"
                            + counter + "')]";
                    waits.waitForElementVisibility(By.xpath(currentPage));
                }
                String path = "//td[contains(@class,'Name')]/a[contains(text(),'"
                        + scenarioDataContainer.getValue("minorGroupName" + currentThread.getId()) + "')]";
                found = utils.isElementPresent(By.xpath(path));
                counter++;
                if (found) {
                    waits.waitForElementToBeClickableAndClick(By.xpath(path));
                }
                if (!found && utils.isElementPresent(nextResultPage)) {
                    waits.waitForElementToBeClickableAndClick(nextResultPage);
                }
            }
        } catch (Exception e) {
            System.out.println(e);
        }
    }

    public void assignNotLockedMinorGroupToUserMassAction(String user) {
        boolean found = false;
        int counter = 1;
        while (!found) {
            if (utils.isElementPresent(noRowsFoundLabel)) {
                break;
            } else {
                for (int i = 3; i < 23; i++) {
                    waits.waitForElementVisibility(firstMinorGroupName);
                    if (utils.isElementPresent(nextResultPage)) {
                        String currentPage = "//span[contains(@class,'currentPageNumber')][contains(text(),'"
                                + counter + "')]";
                        waits.waitForElementVisibility(By.xpath(currentPage));
                    }
                    By firstNotLockedCheckboxPath = By.xpath("//table/tbody/tr[" + i + "][not(.//img)]/td[1]/input");
                    found = utils.isElementPresent(firstNotLockedCheckboxPath);
                    if (found) {
                        waits.waitForElementToBeClickableAndClick(firstNotLockedCheckbox);
                        clickAssignIcon();
                        selectGroupToWhomTheAlertWillBeAssigned(user);
                        if (isErrorOrWarningMessagePresent()) {
                            clickCancelButton();
                        } else {
                            getMinorGroupName(i);
                            break;
                        }
                    } else if (utils.isElementPresent(nextResultPage) && i == 22) {
                        waits.waitForElementToBeClickableAndClick(nextResultPage);
                        counter++;
                    }
                }
            }
        }
    }

    public boolean isCorrectAssignmentPresent(String assignment) {
        Thread currentThread = Thread.currentThread();
        String minorGroupName = scenarioDataContainer.getValue("minorGroupName" + currentThread.getId());
        boolean minorGroupFound = false;
        boolean correctAssignmentFound = false;
        int counter = 1;
        while (!minorGroupFound) {
            if (utils.isElementPresent(noRowsFoundLabel)) {
                break;
            } else {
                for (int i = 3; i < 19; i++) {
                    waits.waitForElementVisibility(firstMinorGroupName);
                    if (utils.isElementPresent(nextResultPage)) {
                        String currentPage = "//span[contains(@class,'currentPageNumber')][contains(text(),'"
                                + counter + "')]";
                        waits.waitForElementVisibility(By.xpath(currentPage));
                    }
                    By rememberedMinorGroup = By.xpath("//table/tbody/tr[" + i + "]/td/a[contains(text(),'"
                            + minorGroupName + "')]");
                    System.out.println("RRR rememberedMinorGroup: " + rememberedMinorGroup);
                    minorGroupFound = utils.isElementPresent(rememberedMinorGroup);
                    if (minorGroupFound) {
                        By correctAssignment = By.xpath("//table/tbody/tr[" + i + "]/td[contains(text(),'"
                                + assignment + "')]");
                        System.out.println("RRR correctAssignment: " + correctAssignment);
                        correctAssignmentFound = utils.isElementPresent(correctAssignment);
                        return correctAssignmentFound;
                    } else if (utils.isElementPresent(nextResultPage) && i == 18) {
                        waits.waitForElementToBeClickableAndClick(nextResultPage);
                        counter++;
                    }
                }
            }
        }
        return correctAssignmentFound;
    }
}