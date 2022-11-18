package com.netreveal.support;

import javax.jms.JMSException;
import javax.jms.Message;

public class MqMessage {
    private String jmsBody;

    public String getBody() {
        return jmsBody;
    }

    public void setBody(String jmsBody) {
        this.jmsBody = jmsBody;
    }

    public MqMessage(String jmsBody) {
        this.jmsBody = jmsBody;
    }

    public MqMessage(Message message) throws JMSException {
        jmsBody = message.getBody(String.class);
    }
}
