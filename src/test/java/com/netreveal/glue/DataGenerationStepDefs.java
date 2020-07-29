package com.netreveal.glue;

import com.netreveal.support.DataGeneration;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.SshClient;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import java.io.IOException;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.SQLException;

import static com.util.Config.*;

public class DataGenerationStepDefs {
    private DataGeneration dataGeneration = new DataGeneration();

    @When("^I generate input files for CB transactions$")
    public void iGenerateInputFilesForCbTransactions() throws Exception {
        dataGeneration.modifyExistingWorkbookCb();
    }

    @When("^I generate input files for DS transactions$")
    public void iGenerateInputFilesForDsTransactions() throws Exception {
        dataGeneration.modifyExistingWorkbookDs();
    }

    @When("^I put \"(.*)\" from TestFiles/DataAquisition into \"(.*)\" on SMBD server$")
    public void iPutFromSvnIntoOnSmbdServer(String filename, String uploadDir)
            throws IOException {
        uploadDir = SimpleSupport.setUploadDir(uploadDir);
        Path localPath = Paths.get("./TestFiles/DataAquisition");
        new SshClient(getIspSmbdHostname(), getIspSmbdUsername(), getIspSmbdPassword())
                .uploadFileToTheServer(filename, localPath.toString(), uploadDir);
    }

    @When("I run remote script \"(.*)\" from \"(.*)\" on SMBD server$")
    public void iRunRemoteScriptFromOnSMBDServer(String scriptName, String dir) throws IOException {
        dir = SimpleSupport.setUploadDir(dir);
        new SshClient(getIspSmbdHostname(), getIspSmbdUsername(), getIspSmbdPassword())
                .loginToRemoteServerAndRunScript(scriptName, dir);
    }

    @Then("^I put generated files into BatchBridge waiting folder and wait for the processing to finish$")
    public void iPutGeneratedFilesIntoBatchBridgeAndWaitForTheProcessingToFinish()
            throws Exception {
        String uploadDir = SimpleSupport.setUploadDir("ISP Waiting Folder");
        System.out.println(uploadDir);
        String localPath = ("./TestFiles/DataAquisition");
        System.out.println(localPath);
        new SshClient(getIspSmbdHostname(), getIspSmbdUsername(), getIspSmbdPassword(), getIspSmbdPublicKey())
                .uploadFileToWaitingFolderAndWaitForProcessToFinish(localPath, uploadDir);
    }

    @Then("^I put generated files into BatchBridge waiting folder$")
    public void iPutGeneratedFilesIntoBatchBridgeWaitingFolder() throws Exception {
        String uploadDir = SimpleSupport.setUploadDir("ISP Waiting Folder");
        String localPath = ("./TestFiles/DataAquisition");
        new SshClient(getIspSmbdHostname(), getIspSmbdUsername(), getIspSmbdPassword(), getIspSmbdPublicKey())
                .uploadFileToWaitingFolder(localPath, uploadDir);
    }

    @Then("^I put generated DS files into BatchBridge waiting folder$")
    public void iPutGeneratedDsFilesIntoBatchBridgeWaitingFolder() throws Exception {
        String uploadDir = SimpleSupport.setUploadDir("ISP Waiting Folder");
        String localPath = ("./TestFiles/DataAquisition");
        new SshClient(getIspSmbdHostname(), getIspSmbdUsername(), getIspSmbdPassword(), getIspSmbdPublicKey())
                .uploadDsFileToWaitingFolder(localPath, uploadDir);
    }

    @Then("^I put generated files into Hortonworks$")
    public void iPutGeneratedFilesIntoHortonworks() throws IOException {
        String uploadDir = SimpleSupport.setUploadDir("Hortonworks Folder");
        String localPath = ("./TestFiles/DataAquisition/temp/transactions");
        new SshClient(getIspHortonworksHostname(), getIspSmbdUsername(), getIspSmbdPassword(), getIspSmbdPublicKey())
                .uploadFileToHortonworksFolder(localPath, uploadDir);
    }

    @Then("^I put generated files into Hortonworks DS$")
    public void iPutGeneratedFilesIntoHortonworksDs() throws IOException {
        String uploadDir = SimpleSupport.setUploadDir("Hortonworks Ds Folder");
        String localPath = ("./TestFiles/DataAquisition/temp/transactions_Ds");
        new SshClient(getIspHortonworksHostname(), getIspSmbdUsername(), getIspSmbdPassword(), getIspSmbdPublicKey())
                .uploadDsFileToHortonworksFolder(localPath, uploadDir);
    }

    @Then("^Wait for files to be processed$")
    public void waitForFilesToBeProcessed() throws IOException {
        String batchDirectory = SimpleSupport.setUploadDir("ISP Waiting Folder");
        String localPath = ("./TestFiles/DataAquisition/temp/batch");
        new SshClient(getIspSmbdHostname(), getIspSmbdUsername(), getIspSmbdPassword(), getIspSmbdPublicKey())
                .waitForFilesToBeProcessed(localPath, batchDirectory);
    }

    @Then("^I run detection and processing for all generated files$")
    public void iRunDetectionAndProcessingForAllGeneratedFiles() throws Exception {
        String scriptsDirectory = SimpleSupport.setUploadDir("Scripts Folder");
        new SshClient(getIspHortonworksHostname(), getIspSmbdUsername(), getIspSmbdPassword(), getIspSmbdPublicKey())
                .runAllGeneratedFiles(scriptsDirectory);
    }

    @Then("^I run detection and processing for all generated Ds files$")
    public void iRunDetectionAndProcessingForAllGeneratedDsFiles() throws Exception {
        String scriptsDirectory = SimpleSupport.setUploadDir("Ds Scripts Folder");
        new SshClient(getIspHortonworksHostname(), getIspSmbdUsername(), getIspSmbdPassword(), getIspSmbdPublicKey())
                .runAllGeneratedDsFiles(scriptsDirectory);
    }

    @Then("^I check detection using SQL$")
    public void iCheckDetectionUsingSQL() throws IOException, SQLException {
        dataGeneration.checkDetection();
    }

    @Then("^I check Ds detection using SQL$")
    public void iCheckDsDetectionUsingSQL() throws IOException, SQLException {
        dataGeneration.checkDsDetection();
    }
}
