package zw.co.cytex.springboottranslation.controller;

import org.springframework.context.i18n.LocaleContextHolder;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import zw.co.cytex.springboottranslation.util.MessageUtil;

import java.util.Locale;

@RestController
@RequestMapping("/api/test")
public class TestController {

    private final TestService testService;

    public TestController(TestService testService) {
        this.testService = testService;
    }


    @PostMapping
    public ResponseEntity<String> addProduct(){
        return ResponseEntity.ok(testService.getProductAddedMessage());
    }

    @GetMapping("/welcome")
    public ResponseEntity<String> welcome(@RequestParam  String name){
        return ResponseEntity.ok(testService.getWelcomeMessage(name));
    }
}
