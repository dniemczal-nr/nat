package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TransactionSummaryDetailsPage extends CommonNetRevealPage<TransactionSummaryDetailsPage> {
    public static TransactionSummaryDetailsPage initTransactionSummaryDetailsPage() {
        return new TransactionSummaryDetailsPage().get();
    }

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_EIM_Amount \"]")
    private WebElement amountValue;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_EIM_CurrencyCodeBase_1  captionAbove \"]")
    private WebElement currencyValue;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_EIM_AmountinOperCurr_6 \"]")
    private WebElement amountInOperationCurrencyValue;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_EIM_CounterpartFSGID \"]/a")
    private WebElement counterpartFsgIdButton;

    @FindBy(id = "EIM_ViewTransactionSummaryFortab")
    private WebElement summaryTab;

    @FindBy(id = "EIM_ViewTransactionSummaryAlertstab")
    private WebElement alertsTab;

    @FindBy(id = "EIM_ViewTransactionSummaryCasestab")
    private WebElement casesTab;

    @FindBy(id = "EIM_ViewTransactionSummary_FirstPartyDetails_Benefitiarytab")
    private WebElement beneficiaryTab;

    @FindBy(id = "EIM_ViewTransactionSummary_Counterpartydetails_Originatortab")
    private WebElement counterpartyTab;

    @FindBy(id = "EIM_ViewTransactionSummaryDetailstab")
    private WebElement transactionSummarySection;

    @FindBy(id = "EIM_ViewTransactionSummary_Loantab")
    private WebElement detailsForLoanSection;


    public String getAmountValue() {
        return amountValue.getText();
    }

    public String getCurrencyValue() {
        return currencyValue.getText();
    }

    public String getAmountInOperationCurrencyValue() {
        return amountInOperationCurrencyValue.getText();
    }

    public void clickCounterpartFsgId() {
        counterpartFsgIdButton.click();
    }

    public boolean isTabPresent(String tab) {
        switch (tab) {
            case "Résumé":
                return utils.isElementPresent(summaryTab);
            case "Alertes":
                return utils.isElementPresent(alertsTab);
            case "Dossiers":
                return utils.isElementPresent(casesTab);
            case "Bénéficiaire":
                return utils.isElementPresent(beneficiaryTab);
            case "Contrepartie (Emetteur)":
                return utils.isElementPresent(counterpartyTab);
            default:
                return false;
        }
    }

    public boolean isSectionPresent(String section) {
        switch (section) {
            case "Synthèse transaction":
                return utils.isElementPresent(transactionSummarySection);
            case "Détails pour Prêt / Assurance / Crédit-Bail / portefeuille Titres":
                return utils.isElementPresent(detailsForLoanSection);
            default:
                return false;
        }
    }
}