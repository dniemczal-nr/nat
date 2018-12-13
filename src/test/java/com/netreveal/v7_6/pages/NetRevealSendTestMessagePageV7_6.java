package com.netreveal.v7_6.pages;

import com.netreveal.common.pages.AbstractNetRevealSendTestMessagePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class NetRevealSendTestMessagePageV7_6 extends AbstractNetRevealSendTestMessagePage {

    @FindBy(id = "acq_send_realtime_message_section__acq_message_text")
    private WebElement messageTextField;

    @Override
    public void fillMessageFieldHardcoded() {
        String hardcodedMessage =
                "  <?xml version=\"1.0\" encoding=\"UTF-8\" ?> \n"
                        + "- <Message>\n"
                        + "  <Id>1#2#3#4</Id> \n"
                        + "  <Type>SWIFT</Type> \n"
                        + "  <Channel>SWIFT-IN</Channel> \n"
                        + "- <Data>\n"
                        + "- <![CDATA[ \n"
                        + "{1:F01WPACAU2FAXXX2925539860}{2:I103IRVTBEBBXXXXN}{3:{119:STP}}{4:\n"
                        + ":20:T05+2916/2685489\n"
                        + ":23B:CRED\n"
                        + ":32A:030826EUR2439786,71\n"
                        + ":50K:FARC\n"
                        + ":53A:MIDLGB22\n"
                        + ":54A:DEUTDEFF\n"
                        + ":57A:/922-1292-00\n"
                        + "IRVTBEBB\n"
                        + ":59:/5366759780\n"
                        + "MORGAN GUARANTY TRUST COMPANY\n"
                        + "LONDON\n"
                        + "UNITED KINGDOM\n"
                        + ":71A:SHA\n"
                        + ":72:/ACC/REF J536675 ACCT 536675\n"
                        + "//MGT INTERNATIONAL EQUITY\n"
                        + "//OPPORTUNITY FUND\n"
                        + "//FUTURES CENTRAL\n"
                        + "-}\n"
                        + "    \n"
                        + "\n"
                        + "  ]]> \n"
                        + "  </Data>\n"
                        + "  </Message>";
        messageTextField.sendKeys(hardcodedMessage);
    }
}