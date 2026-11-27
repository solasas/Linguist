package com.linguist.review;

import java.io.IOException;
import java.nio.charset.StandardCharsets;

import org.springframework.http.ContentDisposition;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import com.linguist.config.InvalidRequestException;
import com.linguist.review.ReviewDtos.ReviewReport;

/** Quality review of AI output by a human (admins only, see SecurityConfig.ADMIN_PATHS). */
@RestController
@RequestMapping("/api/admin")
class ReviewController {

    private final ReviewExportService exporter;
    private final ReviewImportService importer;

    ReviewController(ReviewExportService exporter, ReviewImportService importer) {
        this.exporter = exporter;
        this.importer = importer;
    }

    /** review.csv for the newest READY articles; can take a few minutes the first time (model calls). */
    @GetMapping(value = "/review-export", produces = "text/csv")
    ResponseEntity<byte[]> export(@RequestParam(defaultValue = "de") String lang,
                                  @RequestParam(defaultValue = "en") String explanationLanguage,
                                  @RequestParam(defaultValue = "10") int count) {
        byte[] csv = exporter.export(lang, explanationLanguage, count).getBytes(StandardCharsets.UTF_8);
        return ResponseEntity.ok()
                .contentType(new MediaType("text", "csv", StandardCharsets.UTF_8))
                .header(HttpHeaders.CONTENT_DISPOSITION,
                        ContentDisposition.attachment().filename("review.csv").build().toString())
                .body(csv);
    }

    /** multipart/form-data with the reviewed CSV in part "file". */
    @PostMapping(value = "/review-import", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    ReviewReport importCsv(@RequestPart("file") MultipartFile file) throws IOException {
        if (file.isEmpty()) {
            throw new InvalidRequestException("The uploaded file is empty");
        }
        return importer.importCsv(new String(file.getBytes(), StandardCharsets.UTF_8));
    }
}
