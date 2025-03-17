package com.netreveal.support.genAI.support;

import com.netreveal.support.TestDataHandler;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationContext;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.io.File;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@RestController
public class DocOperationsController {

    private final ApplicationContext context;
    private final Map<String, DocOperations> docOperationsMap = new ConcurrentHashMap<>();

    @Autowired
    public DocOperationsController(ApplicationContext context) {
        this.context = context;
    }

    @GetMapping("/")
    public ResponseEntity<String> home() {
        System.out.println("Home endpoint has been accessed.");
        return ResponseEntity.ok("GOOD NEWS -> Docs Operations Server is running! :)");
    }

    @PostMapping("/create-doc-operations")
    public ResponseEntity<String> createDocOperations(@RequestParam String documentAbbreviation) {
        if (docOperationsMap.containsKey(documentAbbreviation)) {
            return ResponseEntity.ok("DocOperations with id: " + documentAbbreviation + " already exists.");
        }
        DocOperations docOperations = context.getBean(DocOperations.class);
        docOperations.setDocOperationsParameters(documentAbbreviation);
        docOperationsMap.put(documentAbbreviation, docOperations);
        return ResponseEntity.ok("DocOperations created with id: " + documentAbbreviation);
    }

    @GetMapping("/extract-chapter")
    public ResponseEntity<String> useDocOperations(@RequestParam String documentAbbreviation,
                                                   @RequestParam String startTocId) {
        DocOperations docOperations = docOperationsMap.get(documentAbbreviation);
        if (docOperations == null) {
            return ResponseEntity.badRequest().body("No such DocOperations with id: " + documentAbbreviation);
        }
        Map<String, String> tocMap = docOperations.extractTocIdsFromTocHtml();
        String selectedChapterName = DocOperations.getChapterTitleByTocId(startTocId, tocMap);

        String extractedChapterDestinationPath = "./testFiles/forGenAiPurposes/docReadingAssistant/ExtractedDocFiles"
                + File.separator + documentAbbreviation;
        TestDataHandler.createFolderIfNotExists(extractedChapterDestinationPath);
        String extractedChapterFilePath = extractedChapterDestinationPath
                + File.separator + selectedChapterName + ".html";
        String endTocId = docOperations.findNextEquivalentChapterTocId(tocMap, startTocId);
        docOperations.copyPartOfFullHtmlDocByTocId(extractedChapterFilePath, startTocId, endTocId);

        return ResponseEntity.ok("SUCCESS - chapter extracted to: " + extractedChapterFilePath);
    }
}