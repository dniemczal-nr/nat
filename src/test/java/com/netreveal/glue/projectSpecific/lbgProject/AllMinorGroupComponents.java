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

public class AllMinorGroupComponents extends Common{

    @When("^SearchMinorGroupsByMinorGroupName \"([^\\\"]*)\"$")
    public static void SearchMinorGroupsByMinorGroupName(String MinorGroupName)
    {
        if(!MinorGroupName.equals(""))
        {
            Constants.MinorGroupName=MinorGroupName;
        }

        Element.click(AllMinorGroupPage.button_Clear, "Clear");
        Element.enterText(AllMinorGroupPage.input_Name, "Minor Group Name", Constants.MinorGroupName);
        Element.click(AllMinorGroupPage.button_Search, "Search");
        Reusable.VerifySerachResultsInTableIgnoreCase(AllMinorGroupPage.table_column_Name, Constants.MinorGroupName, "Name", "Minor Group");
    }

    @When("^SearchMinorGroupsByMinorGroupID \"([^\\\"]*)\"$")
    public static void SearchMinorGroupsByMinorGroupID(String MinorGroupID)
    {
        if(!MinorGroupID.equals(""))
        {
            Constants.MinorGroupID=MinorGroupID;
        }

        Element.click(AllMinorGroupPage.button_Clear, "Clear");
        Element.enterText(AllMinorGroupPage.input_Minor_Group_ID, "Minor Group ID", Constants.MinorGroupID);
        Element.click(AllMinorGroupPage.button_Search, "Search");
        List<WebElement> rows=Element.GetListOfAllElements(AllMinorGroupPage.table_column_Name);
        if(rows.size()==1)
        {
        Element.click(AllMinorGroupPage.table_column_Name,"Minor Group Name");
        Element.verifyText(AllMinorGroupPage.label_Identifier, "Indentifier", Constants.MinorGroupID);
        Element.click(HomePage.button_Back, "Back");
        }
        else
        {
            Allure.step("More than one record displayed for minor group ide search");
            //CRAFT_Report.LogInfo("Validate Minor group ID", "More than one record displayed for minor group ide search", Status.PASS);
        }
    }

    @When("^SearchMinorGroupsByRisk \"([^\\\"]*)\"$")
    public static void SearchMinorGroupsByRisk(String MinorGroupRisk)
    {
        Element.click(AllMinorGroupPage.button_Clear, "Clear");
        Element.select(AllMinorGroupPage.dropdown_Risk	, "Risk", MinorGroupRisk);
        Element.click(AllMinorGroupPage.button_Search, "Search");
        List<WebElement> rows=Element.GetListOfAllElements(AllMinorGroupPage.table_column_Name);
        for(int i=0;i<rows.size();i++)
        {
            rows=Element.GetListOfAllElements(AllMinorGroupPage.table_column_Name);
        Element.javaScriptClickWebElement(rows.get(i),"Minor Group Name");
        String actual_Risk=Element.getSelectedDropdownValue(AllMinorGroupPage.dropdown_Risk);
        if(actual_Risk.equals(MinorGroupRisk))
        {
            Allure.step("Minor Group Risk Validated.The Risk values mataching with the expected value");
            //CRAFT_Report.LogInfo("Validate Minor Group Risk", "Minor Group Risk Validated.The Risk values mataching with the expected value "+CRAFT_DB.getData("MinorGroupRisk"), Status.PASS);
        }
        else
        {

            fail("Minor Group Risk Validated.The Risk values not mataching with the expected value ");
            //CRAFT_Report.LogInfo("Validate Minor Group Risk", "Minor Group Risk Validated.The Risk values not mataching with the expected value "+CRAFT_DB.getData("MinorGroupRisk"), Status.FAIL);
        }
        Element.click(HomePage.button_Back, "Back");

        }
    }

    @When("^SearchMinorGroupsByDescription \"([^\\\"]*)\"$")
    public static void SearchMinorGroupsByDescription(String MinorGroupDescription)
    {
        Element.click(AllMinorGroupPage.button_Clear, "Clear");
        Element.enterText(AllMinorGroupPage.input_Description, "Description", MinorGroupDescription);
        Element.click(AllMinorGroupPage.button_Search, "Search");
        List<WebElement> rows=Element.GetListOfAllElements(AllMinorGroupPage.table_column_Name);
        for(int i=0;i<rows.size();i++)
        {
            rows=Element.GetListOfAllElements(AllMinorGroupPage.table_column_Name);
        Element.javaScriptClickWebElement(rows.get(i),"Minor Group Name");
        String actual_Risk=Element.getText(AllMinorGroupPage.input_Description);
        if(org.apache.commons.lang3.StringUtils.containsIgnoreCase(actual_Risk, MinorGroupDescription.replace("%", "")))
        {

            Allure.step("Minor Group  description Validated.The Description values contains the expected value");
            //CRAFT_Report.LogInfo("Validate Minor Group Description", "Minor Group  description Validated.The Description values contains the expected value "+CRAFT_DB.getData("MinorGroupDescription").replace("%", ""), Status.PASS);
        }
        else
        {


            fail("Minor Group  description Validated.The Description values not contains with the expected value");
            //CRAFT_Report.LogInfo("Validate Minor Group  Description", "Minor Group  description Validated.The Description values not contains with the expected value "+CRAFT_DB.getData("MinorGroupDescription").replace("%", ""), Status.FAIL);
        }
        Element.click(HomePage.button_Back, "Back");
        }

    }

    @When("^SearchMinorGroupsByNoOfCases \"([^\\\"]*)\"$")
    public static void SearchMinorGroupsByNoOfCases(String NoOfCases)
    {
        Element.click(AllMinorGroupPage.button_Clear, "Clear");
        Element.select(AllMinorGroupPage.dropdown_NumberOfCases, "No Of Cases", NoOfCases);
        Element.click(AllMinorGroupPage.button_Search, "Search");
        List<WebElement> rows;
        String Number_Of_Cases=NoOfCases;
        int actual_no_of_Cases;
        boolean isRangeSatisfied=false;
                rows=Element.GetListOfAllElements(AllMinorGroupPage.table_column_NoOfCases);
            for(int i=0;i<rows.size();i++)
            {
             actual_no_of_Cases=Integer.parseInt(rows.get(i).getText());
            if(Number_Of_Cases.contains("-"))
            {
                int lower_limit=Integer.parseInt(Number_Of_Cases.split("-")[0]);
                int upper_limit=Integer.parseInt(Number_Of_Cases.split("-")[1]);
                if((actual_no_of_Cases>=lower_limit) && (actual_no_of_Cases<=upper_limit))
                {
                    isRangeSatisfied=true;
                }
                else
                {
                    isRangeSatisfied=false;
                    break;
                }
            }
            else if(Number_Of_Cases.contains(">"))
            {
                if(actual_no_of_Cases>50)
                {
                    isRangeSatisfied=true;
                }
                else
                {
                    isRangeSatisfied=false;
                    break;
                }
            }


            }
/*			if(isRangeSatisfied)
            {
                CRAFT_Report.LogInfo("Validate No Of Cases in current page", "No of Cases ranges Validated.The values dispalyed between "+Number_Of_Cases, Status.PASS);

            }

            CRAFT_Report.LogInfo("Validate No Of Cases in current page", "No of Cases ranges Validated.The values dispalyed between "+Number_Of_Cases, Status.PASS);
            while(Element.IsDisplayed(AllMinorGroupPage.button_Next))
            {
                Element.click(AllMinorGroupPage.button_Next, "Next");
                rows=Element.GetListOfAllElements(AllMinorGroupPage.table_column_NoOfCases);
                for(int i=0;i<rows.size();i++)
                {
                 actual_no_of_Cases=Integer.parseInt(rows.get(i).getText());
                if(Number_Of_Cases.contains("-"))
                {
                    int lower_limit=Integer.parseInt(Number_Of_Cases.split("-")[0]);
                    int upper_limit=Integer.parseInt(Number_Of_Cases.split("-")[1]);
                    if((actual_no_of_Cases>=lower_limit) && (actual_no_of_Cases<=upper_limit))
                    {
                        isRangeSatisfied=true;
                    }
                    else
                    {
                        isRangeSatisfied=false;
                        break;
                    }
                }
                else if(Number_Of_Cases.contains(">"))
                {
                    if(actual_no_of_Cases>50)
                    {
                        isRangeSatisfied=true;
                    }
                    else
                    {
                        isRangeSatisfied=false;
                        break;
                    }
                }

                }
                CRAFT_Report.LogInfo("Validate No Of Cases in current page", "No of Cases ranges Validated.The values dispalyed between "+Number_Of_Cases, Status.PASS);

            }*/


        if(isRangeSatisfied)
        {

            Allure.step("No of Cases ranges Validated");
            //CRAFT_Report.LogInfo("Validate No Of Cases", "No of Cases ranges Validated.The values dispalyed between "+Number_Of_Cases, Status.PASS);
        }
        else
        {

            fail("No of Cases ranges Validated");
            //CRAFT_Report.LogInfo("Validate No Of Cases", "No of Cases ranges Validated.The values are not dispalyed between "+Number_Of_Cases, Status.FAIL);
        }
    }

    @When("^SearchMinorGroupsByAge \"([^\\\"]*)\"$")
    public static void SearchMinorGroupsByAge(String MinorGroupAge)
    {
        String minor_group_age=MinorGroupAge;

        int from_age=Integer.parseInt(minor_group_age.split("-")[0]);
        int to_age=Integer.parseInt(minor_group_age.split("-")[1]);
        Element.click(AllMinorGroupPage.button_Clear, "Clear");
        Element.enterText(AllMinorGroupPage.input_Age_From, "Age From Value", Integer.toString(from_age));
        Element.enterText(AllMinorGroupPage.input_Age_To, "Age To Value", Integer.toString(to_age));
        Element.click(AllMinorGroupPage.button_Search, "Search");
        List<WebElement> rows=Element.GetListOfAllElements(AllMinorGroupPage.table_column_MinorGroup_Age);
        boolean isRangeSatisfied=false;
        for (int i=0;i<rows.size();i++)
        {
            int age=Integer.parseInt(rows.get(i).getText());
            if((age>=from_age)&&(age<=to_age))
            {
                isRangeSatisfied=true;
            }
            else
            {
                isRangeSatisfied=false;
            }

        }
        if(isRangeSatisfied)
        {

            Allure.step("Minor Group Age values Validated.");
            //CRAFT_Report.LogInfo("Validate Minor Group Age", " Minor Group Age values Validated.The values dispalyed between "+minor_group_age, Status.PASS);
        }
        else
        {


            fail("Minor Group Age values Validated");
            //CRAFT_Report.LogInfo("Validate  Minor Group Age", " Minor Group Age values Validated.The values are not dispalyed between "+minor_group_age, Status.FAIL);
        }
    }

    @When("^SearchMinorGroupsByclosedBetween \"([^\\\"]*)\"$")
    public static void SearchMinorGroupsByclosedBetween(String ClosedBetween) throws ParseException
    {
        SimpleDateFormat format=new SimpleDateFormat("dd/MM/yyyy");
        String CreatedDates=ClosedBetween;
        String date[]=CreatedDates.split("-");
        Date from_date=format.parse(date[0]);
        Date to_date=format.parse(date[1]);
        Element.click(AllMinorGroupPage.button_Clear, "Clear");
        Element.enterText(AllMinorGroupPage.input_Closed_From, "Closed From Value", date[0]);
        Element.enterText(AllMinorGroupPage.input_Closed_To, "Closed To Value", date[1]);
        Element.click(AllMinorGroupPage.button_Search, "Search");
        List<WebElement> rows=Element.GetListOfAllElements(AllMinorGroupPage.table_column_Name);
        boolean date_found=false;
        for (int i=0;i<rows.size();i++)
        {
            rows=Element.GetListOfAllElements(AllMinorGroupPage.table_column_Name);
            Element.javaScriptClickWebElement(rows.get(i), 1+" Minor group name");
            String page_date=Element.getText(AllMinorGroupPage.label_Closed_On);
            Date closed_on_date=format.parse(page_date);
            if(closed_on_date.compareTo(from_date)>= 0 && closed_on_date.compareTo(to_date)<=0)
                {
                    date_found=true;
                }
                else
                {
                    date_found=false;
                    break;
                }
            Element.click(HomePage.button_Back, "Back");

        }
        if(date_found)
        {
            Allure.step("Minor Group Age values Validated");
            //CRAFT_Report.LogInfo("Validate Minor Group Age", " Minor Group Age values Validated.The values dispalyed between "+CreatedDates, Status.PASS);
        }
        else
        {
            fail("Minor Group Age values Validated");
            //CRAFT_Report.LogInfo("Validate  Minor Group Age", " Minor Group Age values Validated.The values are not dispalyed between "+CreatedDates, Status.FAIL);
        }
    }

    @When("^SearchMinorGroupsByStatus \"([^\\\"]*)\"$")
    public static void SearchMinorGroupsByStatus(String MinorGroupStatus)
    {
        Element.click(AllMinorGroupPage.button_Clear, "Clear");
        Element.select(AllMinorGroupPage.dropdown_Minor_Group_Status, "Minor Group Status", MinorGroupStatus);
        Element.click(AllMinorGroupPage.button_Search, "Search");
        Reusable.VerifySerachResultsInTable(AllMinorGroupPage.table_column_Status, MinorGroupStatus, "Minor Group Status", "Minor Group");
    }

    @When("^SearchMinorGroupsByTypeOrSubType \"([^\\\"]*)\"$")
    public static void SearchMinorGroupsByTypeOrSubType(String MinorGroupType)
    {
        Element.click(AllMinorGroupPage.button_Clear, "Clear");
        Element.select(AllMinorGroupPage.dropdown_Type_Sub_Type, "Minor Group Type", MinorGroupType);
        Element.click(AllMinorGroupPage.button_Search, "Search");
        Reusable.VerifySerachResultsInTable(AllMinorGroupPage.table_column_Type_SubType, MinorGroupType, "Minor Group Type", "Minor Group");
    }

    @When("^SearchMinorGroupsByOrgUnit \"([^\\\"]*)\"$")
    public static void SearchMinorGroupsByOrgUnit(String MinorGroupOrgUnit)
    {
        Element.click(AllMinorGroupPage.button_Clear, "Clear");
        Element.select(AllMinorGroupPage.dropdown_Org_Unit, "Minor Group Org Unit", MinorGroupOrgUnit);
        Element.click(AllMinorGroupPage.button_Search, "Search");
        Reusable.VerifySerachResultsInTable(AllMinorGroupPage.table_column_Org_Unit, MinorGroupOrgUnit, "Org Unit", "Minor Group");
    }

    @When("^SearchMinorGroupsByAssignedTo \"([^\\\"]*)\"$")
    public static void SearchMinorGroupsByAssignedTo(String MinorGroupAssignedTo)
    {
        Element.click(AllMinorGroupPage.button_Clear, "Clear");
        Element.enterText(AllMinorGroupPage.input_AssignedTo, "Minor Group Assigned To", MinorGroupAssignedTo);
        Element.click(AllMinorGroupPage.button_Search, "Search");
        Reusable.VerifySerachResultsInTable(AllMinorGroupPage.table_column_AssignedTo, MinorGroupAssignedTo, "Minor Group Assigned To", "Minor Group");
    }

    @When("^OpenMinorGroup$")
    public void OpenMinorGroup()
    {
        Element.click(AllMinorGroupPage.table_column_Name, "Minor Group Name");
    }

    @When("^LinkExistingCaseToExistingMinorGroup$")
    public void LinkExistingCaseToExistingMinorGroup() throws InterruptedException
    {

        Element.click(AllMinorGroupPage.imgbutton_Cases, "Cases");
        UnlinkAllCasesFromMinorGroups();
        if(Constants.CurrentUserRole.equals("InvestigatorL1UK")||Constants.CurrentUserRole.equals("InvestigatorL2UK")||Constants.CurrentUserRole.equals("SupervisorUK")||Constants.CurrentUserRole.equals("FrontLineManagerrUK"))
        {
        if(!Element.IsDisplayed(AllMinorGroupPage.imgbutton_LinkCaseToMinorGroup))
        {

            Allure.step("Link To New Minor group not shown");
            //CRAFT_Report.LogInfo("Validate Link case to MinorGroup button", "Link To New Minor group not shown to"+Constants.CurrentUserRole, Status.PASS);
        }
        else
        {

            fail("Link To New Minor group  shown ");

            //CRAFT_Report.LogInfo("Validate Link case to MinorGroup button", "Link To New Minor group  shown to"+Constants.CurrentUserRole, Status.FAIL);

        }
        return;
        }
        else
        {
        Element.click(AllMinorGroupPage.imgbutton_LinkCaseToMinorGroup, "Link another Case to this Minor Group imgae icon");
        Element.enterText(AllCasesPage.input_Case_ID, "Case ID", "%C%");
        Element.click(AllCasesPage.Serach_btn, "Search");
        String case_id=Element.getText(AllCasesPage.table_column_Select_Case).split(":")[1];
        Element.click(AllCasesPage.table_column_Select_Case, "Select Case");
        Element.waitFor(2000);
        List<WebElement> caseid_list=Element.GetListOfAllElements(AllMinorGroupPage.table_column_Case_ID);
        boolean found=false;
        for(int i=0;i<caseid_list.size();i++)
        {
            String caseid=caseid_list.get(i).getText();
            System.out.println(caseid);
            if(caseid.equals(case_id))
            {
                Allure.step("Existing Case  \"+caseid +\"successfully linked to existing minor group");
                //CRAFT_Report.LogInfo("Validate case linking to Minor group", "Existing Case  "+caseid +"successfully linked to existing minor group .", Status.PASS);
                found=true;
                break;
            }
        }
        if(found==false)
        {

            fail("Minor group not created");
            //CRAFT_Report.LogInfo("Validate Minor group creation", "Minor group not created.", Status.FAIL);
        }

    }
    }

    @When("^UnlinkAllCasesFromMinorGroups$")
    public void UnlinkAllCasesFromMinorGroups() throws InterruptedException
    {
        Element.click(AllMinorGroupPage.imgbutton_Cases, "Cases");
        Element.waitFor(1000);
        List<WebElement> caseid_list=Element.GetListOfAllElements(AllMinorGroupPage.table_column_Case_ID);
        if(!Element.IsDisplayed(AllAlertsPage.table_row_Record_NotFound))
        {
        if(caseid_list.size()!=0)
        {
        for(int i=0;i<caseid_list.size();i++)
        {
            String caseid=Element.getText(AllMinorGroupPage.table_column_Case_ID);
            Element.click(AllMinorGroupPage.table_column_Unlink, "Case"+caseid+" Unlinked ");
        }
        }
        }
    }
}
