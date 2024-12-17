import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.pdmodel.PDPage;
import org.apache.pdfbox.pdmodel.interactive.annotation.PDAnnotation;
import org.apache.pdfbox.pdmodel.interactive.annotation.PDAnnotationLink;
import org.apache.pdfbox.pdmodel.interactive.action.PDActionURI;

import java.io.File;
import java.io.IOException;
import java.util.List;

public class PDFViewerApp extends Application {

    @Override
    public void start(Stage primaryStage) {
        StackPane root = new StackPane();

        // Ustaw tu swój plik PDF
        String filePath = "path/to/your/document.pdf";
        try (PDDocument document = PDDocument.load(new File(filePath))) {
            for (PDPage page : document.getPages()) {
                List<PDAnnotation> annotations = page.getAnnotations();
                for (PDAnnotation annotation : annotations) {
                    if (annotation instanceof PDAnnotationLink) {
                        PDAnnotationLink link = (PDAnnotationLink) annotation;
                        if (link.getAction() instanceof PDActionURI) {
                            PDActionURI uriAction = (PDActionURI) link.getAction();
                            System.out.println("Found URI: " + uriAction.getURI());
                            // Możesz tutaj obsługiwać kliknięcie
                            Alert alert = new Alert(Alert.AlertType.INFORMATION);
                            alert.setTitle("Link Found");
                            alert.setHeaderText(null);
                            alert.setContentText("Found link: " + uriAction.getURI());
                            alert.showAndWait();
                        }
                    }
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }

        Scene scene = new Scene(root, 800, 600);
        primaryStage.setTitle("PDF Viewer");
        primaryStage.setScene(scene);
        primaryStage.show();
    }

    public static void main(String[] args) {
        launch(args);
    }
}