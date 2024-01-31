package com.netreveal.support;

import com.util.ifs.CustomersFields;

public class CustomerBatchGenerator extends BaseBatchGenerator {
    public CustomerBatchGenerator(String template) {
        super(template);
    }

    public void editFieldBySMName(String smName, String value) {
        try {
            CustomersFields fields = CustomersFields.valueOf(smName.toUpperCase());
            editField(fields.getValue(), value);
            System.out.println(String.format("{0}:{1} value added to the customer", smName, value));
        } catch (IllegalArgumentException e) {
            System.out.println("Not a valid services manager name, exiting the test... ");
            e.printStackTrace();
        }
    }

    public void resetFields() {
        listOfFields = this.ifsTemplate.split("\\|");
    }
}
