package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;

public class CheckTestResultsStepdefs extends BasePage<CheckTestResultsStepdefs> {

    private final Utils utils;

    public CheckTestResultsStepdefs() {
        this.utils = new Utils();
    }

    /**
     * It collects test results based on the P1, P2 and P3 tags. Test pretty-report is copied and stored on the www
     * server. It's done by the dragon script.
     *
     * @throws Throwable exception
     */
    @When("^Get all tests results$")
    public void getAllTestsResults() throws Throwable {
        String url = utils.getPropertyValue("TEST_RESULT_URL");
        driver.get(url);
        utils.waitForElementVisibility(By.xpath(".//div/h2[text()='Features Statistics']"));
        String[] tags = new String[]{"P1", "P2", "P3"};
        boolean testResult = true;
        for (int i = 0; i <= tags.length - 1; i++) { //iterate over tags

            utils.waitForElementVisibility(By.xpath(".//li/a[text()='Tags']"));
            driver.findElement(By.xpath(".//li/a[text()='Tags']")).click();
            utils.waitForElementVisibility(By.xpath(".//td[@class='tagname']/a[text()='@" + tags[i] + "']"));
            driver.findElement(By.xpath(".//td[@class='tagname']/a[text()='@" + tags[i] + "']")).click();
            utils.waitForElementVisibility(By.xpath(".//tbody/tr/td[position()=8]"));

            int passed = Integer
                    .parseInt(driver.findElement(By.xpath(".//tbody/tr/td[position()=8]")).getText()); //passed
            int failed = Integer
                    .parseInt(driver.findElement(By.xpath(".//tbody/tr/td[position()=9]")).getText()); //failed
            int total = Integer
                    .parseInt(driver.findElement(By.xpath(".//tbody/tr/td[position()=10]")).getText()); //total
            Integer threshold = Integer.parseInt(utils.getPropertyValue(tags[i] + "_THRESHOLD"));
            Integer result = 100 * passed / total;
            if (result < threshold && testResult) { // test failed
                testResult = false;
            }
            //save all results to file to use the in dragon scripts
            utils.putPropertyValue(tags[i] + "_PASSED", Integer.toString(passed), "testResults.txt");
            utils.putPropertyValue(tags[i] + "_FAILED", Integer.toString(failed), "testResults.txt");
            utils.putPropertyValue(tags[i] + "_TOTAL", Integer.toString(total), "testResults.txt");
            utils.putPropertyValue(tags[i] + "_RESULT", Integer.toString(result), "testResults.txt");
        }
        utils.putPropertyValue("TEST_RESULT", Boolean.toString(testResult), "testResults.txt");

    }
}
