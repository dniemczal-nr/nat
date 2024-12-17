package com.netreveal.support.genAI.support;

import org.springframework.boot.WebApplicationType;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.context.ConfigurableApplicationContext;

@SpringBootApplication
public class DocsOperationsServer {

    private ConfigurableApplicationContext context;

    public void runServer() {
        System.out.println("Attempting to start server...");
        if (context == null) {
            Thread serverThread = new Thread(() -> {
                System.out.println("Inside server thread...");
                try {
                    context = new SpringApplicationBuilder(DocsOperationsServer.class)
                            .web(WebApplicationType.SERVLET)
                            .run();
                    System.out.println("Server started successfully.");
                } catch (Exception e) {
                    System.err.println("Failed to start the server.");
                    e.printStackTrace();
                }
            });
            serverThread.setDaemon(false);
            serverThread.start();
            System.out.println("Server thread has been started.");
        } else {
            System.out.println("Context already initialized.");
        }
    }

    public void stopServer() {
        if (context != null) {
            context.close();
        }
    }
}
