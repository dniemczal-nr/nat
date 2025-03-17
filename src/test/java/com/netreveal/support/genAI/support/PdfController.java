package com.netreveal.support.genAI.support;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class PdfController {

    private String lastConvertedHtml = "";

    @GetMapping("/convert-html")
    public ResponseEntity<String> viewConvertedHtml() {
        System.out.println("hej");
        lastConvertedHtml = null;
        return ResponseEntity.ok(lastConvertedHtml);
    }
}