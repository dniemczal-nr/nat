package com.netreveal.glue;

import com.netreveal.support.BatchApplicationLogTailer;
import com.netreveal.support.SoapApiHelper;
import com.netreveal.support.SvnClient;
import com.util.Config;
import io.cucumber.java.en.When;

import javax.xml.soap.SOAPMessage;
import java.util.Objects;

import static com.google.common.truth.Truth.assertThat;
import static com.netreveal.support.SoapApiHelper.*;

public class SoapApiStepDefs {

    private final BatchApplicationLogTailer batchLogTailer = BatchApplicationLogTailer.getInstance();


    @When("I send messages via SOAP API from file {string} and return with {string}")
    public void iSendSoapMessagesViaSOAPApiFromFile(String messagesFileName, String HitNoHit) {
        try {
            String soapMessageContent = readMessagesFromFile(messagesFileName);
            SOAPMessage soapMessage = createSOAPRequest(soapMessageContent);
            addBasicAuthHeader(soapMessage, Config.getSoapUsername(), Config.getSoapPassword());
            String message = sendSoapMessage(soapMessage, Config.getSoapServerHost());
            System.out.println(message);
            if (Objects.equals(HitNoHit, "HIT")) {
                assertThat(containsHit(message)).isTrue();
            } else {
                assertThat(containsNoHit(message)).isTrue();
            }
        } catch (Exception e) {
            System.err.println("Error occurred: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // =========================================================================
    // Multi-file step (comma-separated in single string param, from SVN)
    // =========================================================================

    @When("I send messages via SOAP API from file {string} and return with {string} and remember transaction IDs")
    public void iSendMultipleSoapMessagesViaSOAPApiAndRememberTrxIds(String messageFiles, String HitNoHit) {
        try {
            SoapApiHelper.sendMultipleFilesAndRememberTrxIds(messageFiles, HitNoHit, new SvnClient());
        } catch (Exception e) {
            System.err.println("Error occurred: " + e.getMessage());
            e.printStackTrace();
        }
    }

    // =========================================================================
    // DataTable — RT1 only
    // =========================================================================

    @When("I send messages via SOAP API from files and return with {string} and remember transaction IDs")
    public void iSendMessagesViaSOAPApiFromFilesAndRememberTrxIds(String HitNoHit,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        batchLogTailer.startTailing(dataTable.asList());
        SoapApiHelper.doSendAndRemember(HitNoHit, dataTable.asList(), false, new SvnClient());
        batchLogTailer.assertNoSqlErrorAppeared();
    }

    // =========================================================================
    // DataTable — RT2 only
    // =========================================================================

    @When("I send messages via SOAP API from files to RT2 and return with {string} and remember transaction IDs")
    public void iSendMessagesViaSOAPApiFromFilesToRt2AndRememberTrxIds(String HitNoHit,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        batchLogTailer.startTailing(dataTable.asList());
        SoapApiHelper.doSendAndRememberRt2Only(HitNoHit, dataTable.asList(), new SvnClient());
        batchLogTailer.assertNoSqlErrorAppeared();
    }

    @When("I send messages via SOAP API from files {int} times to RT2 and return with {string} and remember transaction IDs")
    public void iSendMessagesViaSOAPApiFromFilesNTimesToRt2AndRememberTrxIds(int times, String HitNoHit,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        batchLogTailer.startTailing(dataTable.asList());
        SoapApiHelper.doSendAndRememberRt2OnlyNTimes(HitNoHit, dataTable.asList(), times, new SvnClient());
        batchLogTailer.assertNoSqlErrorAppeared();
    }

    // =========================================================================
    // DataTable — RT3 only
    // =========================================================================

    @When("I send messages via SOAP API from files to RT3 and return with {string} and remember transaction IDs")
    public void iSendMessagesViaSOAPApiFromFilesToRt3AndRememberTrxIds(String HitNoHit,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        batchLogTailer.startTailing(dataTable.asList());
        SoapApiHelper.doSendAndRememberRt3Only(HitNoHit, dataTable.asList(), new SvnClient());
        batchLogTailer.assertNoSqlErrorAppeared();
    }

    // =========================================================================
    // DataTable — unique messages
    // =========================================================================

    @When("I send unique messages via SOAP API from files and return with {string} and remember transaction IDs")
    public void iSendUniqueMessagesViaSOAPApiFromFilesAndRememberTrxIds(String HitNoHit,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        batchLogTailer.startTailing(dataTable.asList());
        SoapApiHelper.sendUniqueMessages(HitNoHit, dataTable.asList(), new SvnClient());
        batchLogTailer.assertNoSqlErrorAppeared();
    }

    @When("I send unique messages via SOAP API from files to RT2 and return with {string} and remember transaction IDs")
    public void iSendUniqueMessagesViaSOAPApiFromFilesToRt2AndRememberTrxIds(String HitNoHit,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        batchLogTailer.startTailing(dataTable.asList());
        SoapApiHelper.sendUniqueMessagesToRt2(HitNoHit, dataTable.asList(), new SvnClient());
        batchLogTailer.assertNoSqlErrorAppeared();
    }

    @When("I send unique messages via SOAP API from files to RT3 and return with {string} and remember transaction IDs")
    public void iSendUniqueMessagesViaSOAPApiFromFilesToRt3AndRememberTrxIds(String HitNoHit,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        batchLogTailer.startTailing(dataTable.asList());
        SoapApiHelper.sendUniqueMessagesToRt3(HitNoHit, dataTable.asList(), new SvnClient());
        batchLogTailer.assertNoSqlErrorAppeared();
    }

    // =========================================================================
    // DataTable — simple send (no trxId)
    // =========================================================================

    @When("I send messages via SOAP API from files and return with {string}")
    public void iSendMessagesViaSOAPApiFromFiles(String HitNoHit,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        batchLogTailer.startTailing(dataTable.asList());
        SoapApiHelper.sendMessagesFromFiles(HitNoHit, dataTable.asList(), 1, new SvnClient());
        // For the HIT path, sendMessagesFromFiles() already verified the log (showstopper) BEFORE the DB
        // lookup and consumed the tail, so calling this again here would just log a confusing (but harmless)
        // "no live tail" warning. Only the NOHIT path (no DB lookup happens) still needs this check.
        if (!"HIT".equals(HitNoHit)) {
            batchLogTailer.assertNoSqlErrorAppeared();
        }
    }

    @When("I send messages via SOAP API from files {int} times and return with {string}")
    public void iSendMessagesViaSOAPApiFromFilesNTimes(int times, String HitNoHit,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        batchLogTailer.startTailing(dataTable.asList());
        SoapApiHelper.sendMessagesFromFiles(HitNoHit, dataTable.asList(), times, new SvnClient());
        // See comment above: skipped for HIT (already verified before the DB lookup), performed for NOHIT.
        if (!"HIT".equals(HitNoHit)) {
            batchLogTailer.assertNoSqlErrorAppeared();
        }
    }

    // =========================================================================
    // DataTable — specific RT target + expected result code
    // =========================================================================

    @When("I send SOAP messages from files to {string} and expect {string} result")
    public void iSendSoapMessagesFromFilesAndExpectResult(String rtTarget, String expectedCode,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        SoapApiHelper.sendMessagesExpectingCode(rtTarget, expectedCode, dataTable.asList(), 1, new SvnClient());
    }

    @When("I send SOAP messages from files {int} times to {string} and expect {string} result")
    public void iSendSoapMessagesFromFilesNTimesAndExpectResult(int times, String rtTarget, String expectedCode,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        SoapApiHelper.sendMessagesExpectingCode(rtTarget, expectedCode, dataTable.asList(), times, new SvnClient());
    }

    // =========================================================================
    // DataTable — specific RT target + expected key=value property
    // =========================================================================

    @When("I send SOAP messages from files to {string} and expect {string} aligned with {string} result")
    public void iSendSoapMessagesFromFilesAndExpectKeyValueResult(String rtTarget,
            String expectedKey, String expectedValue,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        SoapApiHelper.sendMessagesExpectingKeyValue(rtTarget, expectedKey, expectedValue,
                dataTable.asList(), 1, new SvnClient());
    }

    @When("I send SOAP messages from files {int} times to {string} and expect {string} aligned with {string} result")
    public void iSendSoapMessagesFromFilesNTimesAndExpectKeyValueResult(int times, String rtTarget,
            String expectedKey, String expectedValue,
            io.cucumber.datatable.DataTable dataTable) throws Exception {
        SoapApiHelper.sendMessagesExpectingKeyValue(rtTarget, expectedKey, expectedValue,
                dataTable.asList(), times, new SvnClient());
    }
}

