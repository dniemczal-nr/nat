package com.netreveal.support.batchgen;

import org.apache.commons.lang.RandomStringUtils;

public class CustomerFactory {
    private final String CUSTOMER_IFS_TEMPLATE = "20200531000000|${customerId}|11|${customerRefId}|Mr|Tomasz|Wiesiek|Kowalski|Senior|PB1_TC_REYL_01_NAME|CN|CF|RN|20200101|AF|BT|BS1|BS2|Init|20000101|NOB|AD|ZONE|City|PC|FR|FR|FR|POB|GN0003|BRANCH_01|MGRID_01|Y|11|MARRIED|OCC|ES|20200101|20200101|P|ACTIVE|CS1|CS2|CS3|Y|Y|Y|20200101|33|Y|Y|Y|Y|MR|Y|CH|26|Y|IPU|SOF|C|100.00|1|100.00|VAT|BC|Y|DC|Comment|Y|100|100|100|100|100|100|100|100|100|SSN|SSN|${category}|Y|MSL|Y|PT|Y|20000101000000|99991231000000|email@example.com|20000101000000|99991231000000|PL|PL|500511011|PE|20000101000000|99991231000000|AltName|TNT|BCC|BCS|Y|Y|Clei|RCA low|Y|L|Y|Pending|FR|SOI|SOW|COO|100.00|N|N|NNComment|SAR|BR|CB|RN|RS|Y|Y|1|Y|C|C|Y|Y|A|A|Y|Individual|Holding|RB|199991|Trust|MCRN|Poland|Open within REYL &amp; CIE offices|Y|Other|20200101|MP|IB|RWOC|SP|SPJB|10|1|100|EID|Chequer|TON|AF|OBR|Y|10|CZN|100|CZN|100|AAP|Y|CSComment|LSFIC|Y|1000|Real estate|COAComment|SOWE|CWD|SO|RF|Link|LPO|AITV|AIP|Y|CET|Y|Y|Y|C3S|C4S|PS|ISSE|Target Country|Y|RSComment|CCP|CRSI|P|Y|Y|LESR|Y";
    private final String CATEGORY_MANDATE = "RETAIL";
    private final String CATEGORY_CUSTOMER = "CONNECTED_PARTY";
    private final int ID_LENGTH = 16;

    public String produceCustomer() {
        String customerId = generateCustomerId();
        return CUSTOMER_IFS_TEMPLATE
                .replace("${category}", CATEGORY_CUSTOMER)
                .replace("${customerId}", customerId)
                .replace("${customerRefId}", customerId);
    }

    public String produceMandate() {
        String customerId = generateCustomerId();
        return CUSTOMER_IFS_TEMPLATE
                .replace("${category}", CATEGORY_MANDATE)
                .replace("${customerId}", customerId)
                .replace("${customerRefId}", customerId);
    }
    
    private String generateCustomerId() {
        return RandomStringUtils.randomAlphanumeric(ID_LENGTH);
    }
}
