package com.netreveal.support.batchgen;

import com.netreveal.support.CommonDataHolder;

public class AccountsBatchGenerator extends BaseBatchGenerator {

    public AccountsBatchGenerator(String ifsTemplate) {
        super(ifsTemplate);
    }

    public String createAccountForHeldCustomer(String definition, String suffix) {
        super.generateRowFromTemplate(definition);
        String customerId = CommonDataHolder.getInstance().getCustomerId();
        String accountId = customerId + suffix;
        CommonDataHolder.getInstance().setAccountId(accountId);
        editField(0, accountId);
        editField(1, accountId);
        editField(2, accountId);
        editField(3, customerId);
        //        editField(18, product source type code);
        editField(28, CommonDataHolder.getInstance().getOrgUnit());
        //        editField(65, account purpose);
        //        editField(74, account nature);
        String account = buildRow();
        CommonDataHolder.getInstance().appendToAccounts(account);
        return account;
    }

}
