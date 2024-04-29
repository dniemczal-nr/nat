package com.netreveal.support;

import com.netreveal.pages.CommonNetRevealPage;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;

public class TerminalCommandExecutor extends CommonNetRevealPage<TerminalCommandExecutor> {

    //NOT READY YET - TO DO
    public static TerminalCommandExecutor initTerminalCommandExecutor() {
        return new TerminalCommandExecutor().get();
    }

    public void runCommand() {
        String scriptPath = "TestFiles/scripts/LoadCAT.sh";

        try {
            ProcessBuilder pb = new ProcessBuilder("bash", scriptPath);

            Process process = pb.start();

            BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()));
            String line;
            while ((line = reader.readLine()) != null) {
                System.out.println(line);
            }

            process.waitFor();

        } catch (IOException | InterruptedException e) {
            e.printStackTrace();
        }
    }
}
