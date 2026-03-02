package zw.co.cytex.springboottranslation.controller;

import org.springframework.context.i18n.LocaleContextHolder;
import org.springframework.stereotype.Service;
import zw.co.cytex.springboottranslation.util.MessageUtil;

import java.util.Locale;

@Service
public class TestService {

    private final MessageUtil messageUtil;

    public TestService(MessageUtil messageUtil) {
        this.messageUtil = messageUtil;
    }

    public String getProductAddedMessage() {
        return messageUtil.getMessage("product.added.success", getCurrentLocale());
    }

     public String getWelcomeMessage(String name) {
        return messageUtil.getMessage("welcome.message", getCurrentLocale(), name);
    }


    private Locale getCurrentLocale() {
        return LocaleContextHolder.getLocale();
    }
}
