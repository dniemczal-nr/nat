package com.netreveal.support;

import java.io.IOException;
import java.nio.file.*;
import java.nio.file.attribute.BasicFileAttributes;

public class Finder extends SimpleFileVisitor<Path> {
    private final PathMatcher matcher;
    private Path file;

    public Finder(String fileName) {
        matcher = FileSystems.getDefault().getPathMatcher("glob:" + fileName);
    }

    @Override
    public FileVisitResult visitFile(Path file, BasicFileAttributes attrs)
            throws IOException {
        Path name = file.getFileName();
        if (name != null && matcher.matches(name)) {
            this.file = file; // found
            return FileVisitResult.TERMINATE;
        }
        return FileVisitResult.CONTINUE;
    }

    public Path done() {
        return file;
    }
}