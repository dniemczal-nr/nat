package com.netreveal.glue.projectSpecific.lbgProject;

import static org.junit.Assert.fail;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import io.qameta.allure.Allure;
import org.openqa.selenium.WebElement;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.When;

public class AllMinorGroupComponents extends Common {

    @When("^Search minor groups by minor group name \"([^\\\"]*)\"$")
    public static void searchMinorGroupsByMinorGroupName(String minorGroupName)
    {
        if (!minorGroupName.equals(""))
        {
            Constants.minorGroupName = minorGroupName;
        }
        Element.click(AllMinorGroupPage.buttonClear, "Clear");
        Element.enterText(AllMinorGroupPage.inputName, "Minor Group Name", Constants.minorGroupName);
        Element.click(AllMinorGroupPage.buttonSearch, "Search");
        Reusable.verifySearchResultsInTableIgnoreCase(AllMinorGroupPage.tableColumnName, Constants.minorGroupName, "Name", "Minor Group");
    }

    @When("^Search minor groups by minor group ID \"([^\\\"]*)\"$")
    public static void searchMinorGroupsByMinorGroupId(String minorGroupId)
    {
        if (!minorGroupId.equals(""))
        {
            Constants.minorGroupId = minorGroupId;
        }
        Element.click(AllMinorGroupPage.buttonClear, "Clear");
        Element.enterText(AllMinorGroupPage.inputMinorGroupId, "Minor Group ID", Constants.minorGroupId);
        Element.click(AllMinorGroupPage.buttonSearch, "Search");
        List<WebElement> rows = Element.getListOfAllElements(AllMinorGroupPage.tableColumnName);
        if (rows.size() == 1)
        {
            Element.click(AllMinorGroupPage.tableColumnName,"Minor Group Name");
            Element.verifyText(AllMinorGroupPage.labelIdentifier, "Indentifier", Constants.minorGroupId);
            Element.click(HomePage.buttonBack, "Back");
        } else {
            Allure.step("More than one record displayed for minor group ide search");
        }
    }

    @When("^Search minor groups by risk \"([^\\\"]*)\"$")
    public static void searchMinorGroupsByRisk(String minorGroupRisk)
    {
        Element.click(AllMinorGroupPage.buttonClear, "Clear");
        Element.select(AllMinorGroupPage.dropdownRisk, "Risk", minorGroupRisk);
        Element.click(AllMinorGroupPage.buttonSearch, "Search");
        List<WebElement> rows = Element.getListOfAllElements(AllMinorGroupPage.tableColumnName);
        for (int i = 0;i < rows.size();i++)
        {
            rows = Element.getListOfAllElements(AllMinorGroupPage.tableColumnName);
            Element.javaScriptClickWebElement(rows.get(i),"Minor Group Name");
            String actualRisk = Element.getSelectedDropdownValue(AllMinorGroupPage.dropdownRisk);
            if (actualRisk.equals(minorGroupRisk))
            {
                Allure.step("Minor Group Risk Validated.The Risk values mataching with the expected value");
            } else {
                fail("Minor Group Risk Validated.The Risk values not mataching with the expected value ");
            }
            Element.click(HomePage.buttonBack, "Back");
        }
    }

    @When("^Search minor groups by description \"([^\\\"]*)\"$")
    public static void searchMinorGroupsByDescription(String minorGroupDescription)
    {
        Element.click(AllMinorGroupPage.buttonClear, "Clear");
        Element.enterText(AllMinorGroupPage.inputDescription, "Description", minorGroupDescription);
        Element.click(AllMinorGroupPage.buttonSearch, "Search");
        List<WebElement> rows = Element.getListOfAllElements(AllMinorGroupPage.tableColumnName);
        for (int i = 0;i < rows.size();i++)
        {
            rows = Element.getListOfAllElements(AllMinorGroupPage.tableColumnName);
            Element.javaScriptClickWebElement(rows.get(i),"Minor Group Name");
            String actualRisk = Element.getText(AllMinorGroupPage.inputDescription);
            if (org.apache.commons.lang3.StringUtils.containsIgnoreCase(actualRisk, minorGroupDescription.replace("%", "")))
            {
                Allure.step("Minor Group  description Validated.The Description values contains the expected value");
            } else {
                fail("Minor Group  description Validated.The Description values not contains with the expected value");
            }
            Element.click(HomePage.buttonBack, "Back");
        }

    }

    @When("^Search minor groups by no. of cases \"([^\\\"]*)\"$")
    public static void searchMinorGroupsByNoOfCases(String noOfCases)
    {
        Element.click(AllMinorGroupPage.buttonClear, "Clear");
        Element.select(AllMinorGroupPage.dropdownNumberOfCases, "No Of Cases", noOfCases);
        Element.click(AllMinorGroupPage.buttonSearch, "Search");
        List<WebElement> rows;
        String numberOfCases = noOfCases;
        int actualNoOfCases;
        boolean isRangeSatisfied = false;
        rows = Element.getListOfAllElements(AllMinorGroupPage.tableColumnNoOfCases);
        for (int i = 0;i < rows.size();i++)
        {
            actualNoOfCases = Integer.parseInt(rows.get(i).getText());
            if (numberOfCases.contains("-"))
            {
                int lowerLimit = Integer.parseInt(numberOfCases.split("-")[0]);
                int upperLimit = Integer.parseInt(numberOfCases.split("-")[1]);
                if ((actualNoOfCases >= lowerLimit) && (actualNoOfCases <= upperLimit))
                {
                    isRangeSatisfied = true;
                } else {
                    isRangeSatisfied = false;
                    break;
                }
            } else if (numberOfCases.contains(">"))
            {
                if (actualNoOfCases > 50)
                {
                    isRangeSatisfied = true;
                } else {
                    isRangeSatisfied = false;
                    break;
                }
            }
        }
        if (isRangeSatisfied)
        {
            Allure.step("No of Cases ranges Validated");
        } else {
            fail("No of Cases ranges Validated");
        }
    }

    @When("^Search minor groups by age \"([^\\\"]*)\"$")
    public static void searchMinorGroupsByAge(String minorGroupAge)
    {
        String minorGroupAgeString = minorGroupAge;
        int fromAge = Integer.parseInt(minorGroupAgeString.split("-")[0]);
        int toAge = Integer.parseInt(minorGroupAgeString.split("-")[1]);
        Element.click(AllMinorGroupPage.buttonClear, "Clear");
        Element.enterText(AllMinorGroupPage.inputAgeFrom, "Age From Value", Integer.toString(fromAge));
        Element.enterText(AllMinorGroupPage.inputAgeTo, "Age To Value", Integer.toString(toAge));
        Element.click(AllMinorGroupPage.buttonSearch, "Search");
        List<WebElement> rows = Element.getListOfAllElements(AllMinorGroupPage.tableColumnMinorGroupAge);
        boolean isRangeSatisfied = false;
        for (int i = 0;i < rows.size();i++)
        {
            int age = Integer.parseInt(rows.get(i).getText());
            if ((age >= fromAge) && (age <= toAge))
            {
                isRangeSatisfied = true;
            } else {
                isRangeSatisfied = false;
            }
        }
        if (isRangeSatisfied)
        {
            Allure.step("Minor Group Age values Validated.");
        } else {
            fail("Minor Group Age values Validated");
        }
    }

    @When("^Search minor groups by closed between \"([^\\\"]*)\"$")
    public static void searchMinorGroupsByClosedBetween(String closedBetween) throws ParseException
    {
        SimpleDateFormat format = new SimpleDateFormat("dd/MM/yyyy");
        String CreatedDates = closedBetween;
        String[] date = CreatedDates.split("-");
        Date fromDate = format.parse(date[0]);
        Date toDate = format.parse(date[1]);
        Element.click(AllMinorGroupPage.buttonClear, "Clear");
        Element.enterText(AllMinorGroupPage.inputClosedFrom, "Closed From Value", date[0]);
        Element.enterText(AllMinorGroupPage.inputClosedTo, "Closed To Value", date[1]);
        Element.click(AllMinorGroupPage.buttonSearch, "Search");
        List<WebElement> rows = Element.getListOfAllElements(AllMinorGroupPage.tableColumnName);
        boolean dateFound = false;
        for (int i = 0;i < rows.size();i++)
        {
            rows = Element.getListOfAllElements(AllMinorGroupPage.tableColumnName);
            Element.javaScriptClickWebElement(rows.get(i), 1 + " Minor group name");
            String pageDate = Element.getText(AllMinorGroupPage.labelClosedOn);
            Date closedOnDate = format.parse(pageDate);
            if (closedOnDate.compareTo(fromDate) >= 0 && closedOnDate.compareTo(toDate) <= 0)
            {
                dateFound = true;
            } else {
                dateFound = false;
                break;
            }
            Element.click(HomePage.buttonBack, "Back");
        }
        if (dateFound)
        {
            Allure.step("Minor Group Age values Validated");
        } else {
            fail("Minor Group Age values Validated");
        }
    }

    @When("^Search minor groups by status \"([^\\\"]*)\"$")
    public static void searchMinorGroupsByStatus(String minorGroupStatus)
    {
        Element.click(AllMinorGroupPage.buttonClear, "Clear");
        Element.select(AllMinorGroupPage.dropdownMinorGroupStatus, "Minor Group Status", minorGroupStatus);
        Element.click(AllMinorGroupPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(AllMinorGroupPage.tableColumnStatus, minorGroupStatus, "Minor Group Status", "Minor Group");
    }

    @When("^Search minor groups by type or subtype \"([^\\\"]*)\"$")
    public static void searchMinorGroupsByTypeOrSubType(String minorGroupType)
    {
        Element.click(AllMinorGroupPage.buttonClear, "Clear");
        Element.select(AllMinorGroupPage.dropdownTypeSubType, "Minor Group Type", minorGroupType);
        Element.click(AllMinorGroupPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(AllMinorGroupPage.tableColumnTypeSubType, minorGroupType, "Minor Group Type", "Minor Group");
    }

    @When("^Search minor groups by Org Unit \"([^\\\"]*)\"$")
    public static void searchMinorGroupsByOrgUnit(String minorGroupOrgUnit)
    {
        Element.click(AllMinorGroupPage.buttonClear, "Clear");
        Element.select(AllMinorGroupPage.dropdownOrgUnit, "Minor Group Org Unit", minorGroupOrgUnit);
        Element.click(AllMinorGroupPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(AllMinorGroupPage.tableColumnOrgUnit, minorGroupOrgUnit, "Org Unit", "Minor Group");
    }

    @When("^Search minor groups by assigned to \"([^\\\"]*)\"$")
    public static void searchMinorGroupsByAssignedTo(String minorGroupAssignedTo)
    {
        Element.click(AllMinorGroupPage.buttonClear, "Clear");
        Element.enterText(AllMinorGroupPage.inputAssignedTo, "Minor Group Assigned To", minorGroupAssignedTo);
        Element.click(AllMinorGroupPage.buttonSearch, "Search");
        Reusable.verifySerachResultsInTable(AllMinorGroupPage.tableColumnAssignedTo, minorGroupAssignedTo, "Minor Group Assigned To", "Minor Group");
    }

    @When("^Open minor group$")
    public void openMinorGroup()
    {
        Element.click(AllMinorGroupPage.tableColumnName, "Minor Group Name");
    }

    @When("^Link existing case to existing minor group$")
    public void linkExistingCaseToExistingMinorGroup() throws InterruptedException
    {
        Element.click(AllMinorGroupPage.imgButtonCases, "Cases");
        UnlinkAllCasesFromMinorGroups();
        if (Constants.currentUserRole.equals("InvestigatorL1UK") || Constants.currentUserRole.equals("InvestigatorL2UK") || Constants.currentUserRole.equals("SupervisorUK") || Constants.currentUserRole.equals("FrontLineManagerrUK"))
        {
            if (!Element.isDisplayed(AllMinorGroupPage.imgButtonLinkCaseToMinorGroup))
            {
                Allure.step("Link To New Minor group not shown");
            } else {
                fail("Link To New Minor group  shown ");
            }
        } else {
            Element.click(AllMinorGroupPage.imgButtonLinkCaseToMinorGroup, "Link another Case to this Minor Group imgae icon");
            Element.enterText(AllCasesPage.inputCaseId, "Case ID", "%C%");
            Element.click(AllCasesPage.searchButton, "Search");
            String caseId = Element.getText(AllCasesPage.tableColumnSelectCase).split(":")[1];
            Element.click(AllCasesPage.tableColumnSelectCase, "Select Case");
            Element.waitFor(2000);
            List<WebElement> caseIdList = Element.getListOfAllElements(AllMinorGroupPage.tableColumnCaseId);
            boolean found = false;
            for (int i = 0;i < caseIdList.size();i++)
            {
                String caseid = caseIdList.get(i).getText();
                if (caseid.equals(caseId))
                {
                    Allure.step("Existing Case  \"+caseid +\"successfully linked to existing minor group");
                    found = true;
                    break;
                }
            }
            if (found == false)
            {
                fail("Minor group not created");
            }
        }
    }

    @When("^Unlink all cases from minor groups$")
    public void unlinkAllCasesFromMinorGroups() throws InterruptedException
    {
        Element.click(AllMinorGroupPage.imgButtonCases, "Cases");
        Element.waitFor(1000);
        List<WebElement> caseIdList = Element.getListOfAllElements(AllMinorGroupPage.tableColumnCaseId);
        if (!Element.IsDisplayed(AllAlertsPage.tableRowRecordNotFound))
        {
            if (caseIdList.size() != 0)
            {
                for (int i = 0;i < caseIdList.size();i++)
                {
                    String caseid = Element.getText(AllMinorGroupPage.tableColumnCaseId);
                    Element.click(AllMinorGroupPage.tableColumnUnlink, "Case" + caseid + " Unlinked ");
                }
            }
        }
    }
}