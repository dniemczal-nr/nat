package com.netreveal.pages.menuItems.administration.configManagement;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.Config;
import io.cucumber.java.en.Then;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.io.File;

public class ImportConfigurationPage extends CommonNetRevealPage<ImportConfigurationPage> {
    public static ImportConfigurationPage initImportConfigurationPage() {
        return new ImportConfigurationPage().get();
    }

    @FindBy(xpath = "//input[contains(@name,'file')]")
    private WebElement chooseFileInput;

    @FindBy(xpath = "//input[contains(@id,'ToImport')]//following-sibling::label[contains(@title,'Users')]")
    private WebElement usersToImportCheckbox;

    @FindBy(xpath = "//input[contains(@id,'ToImport')]//following-sibling::label"
            + "[contains(@title,'User-Group Relation')]")
    private WebElement userGroupRelationsToImportCheckbox;

    @FindBy(xpath = "//a[@type='button']/span[contains(text(),'Import')]")
    private WebElement importButton;

    @FindBy(xpath = "//div[contains(@class,'success')]")
    private WebElement successNotification;

    @FindBy(xpath = "//p[contains(text(), 'Configuration successfully loaded')]")
    private WebElement actionCompletedMessage;

    public void chooseUsersConfigFile(String usersConfigFileName) {
        utils.passFileUsingChooseFileButton("//input[contains(@name,'file')]",
                Config.getUsersTestFilesFolderPath() + File.separator + usersConfigFileName);
    }


    public String getFilePathByFormat(String filePath) {
        File file = new File(filePath);
        return file.getAbsolutePath();
    }

    public void fillRequiredToAttachImportConfiguration() {
        String fileName = "text-normalization-config.xml";
        utils.passFileUsingChooseFileButton(Config.getWlmConfigFolderPath() + File.separator + fileName,"//input[contains(@id,'sys_norm_section_Import__sys_wlm_field_ListImport')]");
    }

    public void fillRequiredToAttachImportMatchExclusionConfiguration() {
        String fileName = "me-rules-config-export-2024-04-11-12h08m18s.zip";
        utils.passFileUsingChooseFileButton(Config.getWlmConfigFolderPath() + File.separator + fileName,"//input[contains(@id,'SYSWLMAP_importMEConfiguration__SYSWLMAP_importMEConf_entireFilePath')]");

    }

    public void fillRequiredToAttachImportSynonymsConfiguration() {
        String fileName = "synonyms-config-export-2024-04-11-12h10m36s.zip";
        WebElement uploadFile = driver.findElement(By.xpath("//input[contains(@id,'SYSWLMPP_importSynonymsConfiguration__SYSWLMPP_importSynonymsConf_entireFilePath')]"));
        uploadFile.sendKeys(getFilePathByFormat("./testFiles/preConfig" + File.separator + fileName));
    }

    public void fillRequiredToAttachConfig92MergePart1() {
        String fileName = "filtering-config-92merge-2024-03-22.zip";
        WebElement uploadFile = driver.findElement(By.xpath("//input[contains(@id,'sys_wlm_sectionImportWLMConfig_input__sys_wlm_field_entirefilepath')]"));
        uploadFile.sendKeys(getFilePathByFormat("./testFiles/preConfig" + File.separator + fileName));
    }

    public void fillRequiredToAttachConfigFilteringConfig2() {
        String fileName = "filtering-config_2.zip";
        WebElement uploadFile = driver.findElement(By.xpath("//input[contains(@id,'sys_wlm_sectionImportWLMConfig_input__sys_wlm_field_entirefilepath')]"));
        uploadFile.sendKeys(getFilePathByFormat("./testFiles/preConfig" + File.separator + fileName));
    }

    public void fillRequiredToAttachConfig92MergePart2() {
        String fileName = "filtering-config-92merge2-2024-04-11.zip";
        WebElement uploadFile = driver.findElement(By.xpath("//input[contains(@id,'sys_wlm_sectionImportWLMConfig_input__sys_wlm_field_entirefilepath')]"));
        uploadFile.sendKeys(getFilePathByFormat("./testFiles/preConfig" + File.separator + fileName));
    }

    @Then("^I upload Text Normalization configuration")
    public void iUploadTextNormalizationConfiguration() {
        fillRequiredToAttachImportConfiguration();
    }

    @Then("^I upload match exclusion configuration")
    public void iUploadMatchExclusionConfiguration() {
        fillRequiredToAttachImportMatchExclusionConfiguration();
    }

    @Then("^I upload Synonyms configuration")
    public void iUploadSynonymsConfiguration() {
        fillRequiredToAttachImportSynonymsConfiguration();
    }

    @Then("^I upload 92 WLM config merge file part 1")
    public void iUpload92WlmConfigMergeFilePart1() {
        fillRequiredToAttachConfig92MergePart1();
    }

    @Then("^I upload WLM config 2")
    public void iUploadWlmConfig2() {
        fillRequiredToAttachConfigFilteringConfig2();
    }

    @Then("^I upload 92 WLM config merge file part 2")
    public void iUpload92WlmConfigMergeFilePart2() {
        fillRequiredToAttachConfig92MergePart2();
    }

    @Then("^I upload 92 WLM config merge IBL file")
    public void iUpload92WlmConfigMergeIBLsFile() {
        fillRequiredToAttachConfig92MergePart2();
    }


    public void clickOnUsersToImportCheckbox() {
        usersToImportCheckbox.click();
    }

    public void clickOnUserGroupRelationsToImportCheckbox() {
        userGroupRelationsToImportCheckbox.click();
    }

    public void clickOnImportButton() {
        importButton.click();
    }

    public boolean isSuccessNotificationPresent() {
        return utils.isElementPresent(successNotification);
    }
}
