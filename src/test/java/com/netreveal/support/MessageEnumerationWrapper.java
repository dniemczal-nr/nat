package com.netreveal.support;

import javax.jms.Connection;
import javax.jms.JMSException;
import javax.jms.QueueBrowser;
import javax.jms.Session;
import java.util.Enumeration;

public class MessageEnumerationWrapper implements AutoCloseable {
    private final Enumeration<?> enumeration;
    private final QueueBrowser browser;
    private final Session session;
    private final Connection connection;

    public MessageEnumerationWrapper(Enumeration<?> enumeration, QueueBrowser browser, Session session, Connection connection) {
        this.enumeration = enumeration;
        this.browser = browser;
        this.session = session;
        this.connection = connection;
    }

    public Enumeration<?> getEnumeration() {
        return enumeration;
    }

    @Override
    public void close() throws JMSException {
        if (browser != null) {
            browser.close();
        }
        if (session != null) {
            session.close();
        }
        if (connection != null) {
            connection.close();
        }
    }
}
