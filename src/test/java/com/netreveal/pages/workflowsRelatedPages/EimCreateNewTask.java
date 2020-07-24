package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.apache.commons.lang3.time.DateUtils;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Map;

public class EimCreateNewTask extends CommonNetRevealPage<EimCreateNewTask> {

    @FindBy(xpath = "//textarea[@name = 'DESCRIPTION']")
    private WebElement description;

    @FindBy(xpath = "//input[@name = 'DUEDATE'] | //input[@name = 'DUE_DATE']")
    private WebElement dueDateTime;

    @FindBy(xpath = "//select[@name = 'REMINDER']")
    private WebElement reminder;

    @FindBy(xpath = "//span[contains(@id, 'Save')]")
    private WebElement saveButton;

    public static EimCreateNewTask initEimCreateNewTask() {
        return new EimCreateNewTask().get();
    }

    /**
     * handles keys and values fetched from dataTable in order to create new task
     */
    public void performCreateNewTaskWorkflow(Map<String, String> map) {
        map.forEach((key, value) -> {
            switch (key.toLowerCase()) {
                case "description":
                    waits.waitForElementToBeClickable(description);
                    description.sendKeys(value);
                    break;
                case "due date time":
                    waits.waitForElementToBeClickable(dueDateTime);
                    if (value.toLowerCase().contains("today")) {
                        String pattern = "dd/MM/yyyy";
                        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
                        value = value.replace("Today", simpleDateFormat.format(new Date()));
                    }
                    if (value.contains("Today") && value.matches(".*Now\\+\\d{2}m\\d{2}s$")) {
                        SimpleDateFormat formatter = new SimpleDateFormat("HH:mm:ss");
                        //SimpleDateFormat targetTime = new Date();
                        //formatter.format(targetTime);
                        //targetTime = DateUtils.addMinutes(targetTime, extractMinutesFromValue(value));
                        //targetTime = DateUtils.addSeconds(targetTime, extractSecondsFromValue(value));
                        //value = value.replaceAll(".*Now\\+\\d{2}m\\d{2}s$", targetTime.toString());
                    }
                    dueDateTime.clear();
                    dueDateTime.sendKeys(value);
                    break;
                case "reminder":
                    utils.selectElementByVisibleText(reminder, value);
                    break;
                default:
                    break;
            }
        });
        saveButton.click();
    }

    private int extractSecondsFromValue(String value) {
        String pattern = "(.*)(\\d{2})(s)";
        value = value.replaceAll(pattern, "$2");
        return Integer.parseInt(value.substring(0, 2));
    }

    private int extractMinutesFromValue(String value) {
        //Pattern p = Pattern.compile("(.*)(\\d{2})(m)");
        //Matcher m = p.matcher(value);
        //String group = m.group($2);
        //return Integer.parseInt(group.substring(0, 2));
        String pattern = "(.*)(\\d{2})(m)";
        value = value.replaceAll(pattern, "$2");
        return Integer.parseInt(value.substring(0, 2));
    }
}
