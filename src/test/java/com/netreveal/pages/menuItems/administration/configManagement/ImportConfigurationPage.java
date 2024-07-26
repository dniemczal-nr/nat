package com.netreveal.pages.menuItems.administration.configManagement;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.Config;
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
        utils.passFileUsingChooseFileButton("//input[contains(@id,'sys_norm_section_Import__sys_wlm_field_ListImport')]", Config.getWlmConfigFolderPath() + File.separator + fileName);
    }

    public void fillRequiredToAttachImportMatchExclusionConfiguration() {
        String fileName = "me-rules-config-export-2024-04-11-12h08m18s.zip";
        utils.passFileUsingChooseFileButton("//input[contains(@id,'SYSWLMAP_importMEConfiguration__SYSWLMAP_importMEConf_entireFilePath')]", Config.getWlmConfigFolderPath() + File.separator + fileName);
    }

    public void fillRequiredToAttachImportSynonymsConfiguration() {
        String fileName = "synonyms-config-export-2024-04-11-12h10m36s.zip";
        utils.passFileUsingChooseFileButton("//input[contains(@id,'SYSWLMPP_importSynonymsConfiguration__SYSWLMPP_importSynonymsConf_entireFilePath')]", Config.getWlmConfigFolderPath() + File.separator + fileName);
    }

    public void fillRequiredToAttachConfig92MergePart1() {
        String fileName = "filtering-config-92merge-2024-03-22.zip";
        utils.passFileUsingChooseFileButton("//input[contains(@id,'sys_wlm_sectionImportWLMConfig_input__sys_wlm_field_entirefilepath')]", Config.getWlmConfigFolderPath() + File.separator + fileName);
    }

    public void fillRequiredToAttachConfig92MergePart2() {
        String fileName = "filtering-config-92merge2-2024-04-11.zip";
        utils.passFileUsingChooseFileButton("//input[contains(@id,'sys_wlm_sectionImportWLMConfig_input__sys_wlm_field_entirefilepath')]", Config.getWlmConfigFolderPath() + File.separator + fileName);
    }

    public void fillRequiredToAttachConfigFilteringConfig2() {
        String fileName = "filtering-config_2.zip";
        utils.passFileUsingChooseFileButton("//input[contains(@id,'sys_wlm_sectionImportWLMConfig_input__sys_wlm_field_entirefilepath')]", Config.getWlmConfigFolderPath() + File.separator + fileName);
    }

    public void fillRequiredToAttachConfigFilteringImport92() {
        String fileName = "filtering-import92.zip";
        utils.passFileUsingChooseFileButton("//input[contains(@id,'sys_wlm_sectionImportWLMConfig_input__sys_wlm_field_entirefilepath')]", Config.getWlmConfigFolderPath() + File.separator + fileName);
    }

    public void fillRequiredToAttachConfigFilteringConfig92Ibl() {
        String fileName = "filtering-config92-IBLs-2024-06-21.zip";
        utils.passFileUsingChooseFileButton("//input[contains(@id,'sys_wlm_sectionImportWLMConfig_input__sys_wlm_field_entirefilepath')]", Config.getWlmConfigFolderPath() + File.separator + fileName);
    }

    public void fillRequiredToAttachConfigFilteringConfig92IblPost() {
        String fileName = "filtering92-IBLs-post-import.zip";
        utils.passFileUsingChooseFileButton("//input[contains(@id,'sys_wlm_sectionImportWLMConfig_input__sys_wlm_field_entirefilepath')]", Config.getWlmConfigFolderPath() + File.separator + fileName);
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
