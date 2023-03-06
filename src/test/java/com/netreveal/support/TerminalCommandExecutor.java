package com.netreveal.support;

import com.netreveal.pages.CommonNetRevealPage;

import java.io.*;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.function.Consumer;

//FORBEASTCORE
public class TerminalCommandExecutor extends CommonNetRevealPage<TerminalCommandExecutor> {

    public static TerminalCommandExecutor initTerminalCommandExecutor() {
        return new TerminalCommandExecutor().get();
    }

    boolean isWindows = System.getProperty("os.name").toLowerCase().startsWith("windows");
    Process process;

    private static class StreamGobbler implements Runnable {
        private InputStream inputStream;
        private Consumer<String> consumer;

        public StreamGobbler(InputStream inputStream, Consumer<String> consumer) {
            this.inputStream = inputStream;
            this.consumer = consumer;
        }

        @Override
        public void run() {
            new BufferedReader(new InputStreamReader(inputStream)).lines()
                    .forEach(consumer);
        }
    }

    public void runCommand(String command) {

        try {
            if (isWindows) {
                process = Runtime.getRuntime()
                        .exec(command);
            } else {
                System.out.println("Other OS not implemented");
            }

            StreamGobbler streamGobbler = new StreamGobbler(process.getInputStream(), System.out::println);
            Future<?> future = Executors.newSingleThreadExecutor().submit(streamGobbler);

            int exitCode = process.waitFor();
            assert exitCode == 0;

            future.get();
        } catch (IOException | InterruptedException | ExecutionException e) {
            e.printStackTrace();
        }
    }
}