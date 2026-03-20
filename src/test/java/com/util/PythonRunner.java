package com.util;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.List;

public class PythonRunner {
    /**
     * Runs a Python script with the given arguments.
     * Example usage:
     * String result = PythonRunner.runScript("/path/to/script.py", Arrays.asList("arg1", "arg2"));
     * @param scriptPath path to the .py file
     * @param args list of arguments to pass to the script
     * @return output of the script (stdout)
     * @throws IOException if an IO error occurs
     * @throws InterruptedException if the process is interrupted
     */
    public static String runScript(String scriptPath, List<String> args) throws IOException, InterruptedException {
        List<String> command = new ArrayList<>();
        command.add("python3");
        command.add(scriptPath);
        if (args != null) {
            command.addAll(args);
        }
        ProcessBuilder pb = new ProcessBuilder(command);
        pb.redirectErrorStream(true);
        Process process = pb.start();
        StringBuilder output = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream()))) {
            String line;
            while ((line = reader.readLine()) != null) {
                output.append(line).append(System.lineSeparator());
            }
        }
        int exitCode = process.waitFor();
        if (exitCode != 0) {
            throw new IOException("Python script exited with code " + exitCode + ":\n" + output);
        }
        return output.toString();
    }
}
