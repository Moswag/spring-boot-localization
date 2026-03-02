package zw.co.cytex.springboottranslation.config;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.web.servlet.LocaleResolver;

import java.util.Arrays;
import java.util.List;
import java.util.Locale;

public class CustomHeaderLocaleResolver implements LocaleResolver {

    private static final List<Locale> SUPPORTED_LOCALES = Arrays.asList(
            Locale.ENGLISH,
            Locale.FRENCH
    );

    private static final Locale DEFAULT_LOCALE = Locale.ENGLISH;

    @Override
    public Locale resolveLocale(HttpServletRequest request) {
        // First try custom locale header
        String localeHeader = request.getHeader("locale");
        if (localeHeader != null && !localeHeader.trim().isEmpty()) {
            Locale requestedLocale = Locale.forLanguageTag(localeHeader);
            Locale resolved = findBestMatch(requestedLocale);
            if (resolved != null) {
                return resolved;
            }
        }

        return DEFAULT_LOCALE;
    }

    private Locale findBestMatch(Locale requestedLocale) {
        // Exact match
        for (Locale supported : SUPPORTED_LOCALES) {
            if (supported.equals(requestedLocale)) {
                return supported;
            }
        }

        // Language match (ignore country)
        String requestedLanguage = requestedLocale.getLanguage();
        for (Locale supported : SUPPORTED_LOCALES) {
            if (supported.getLanguage().equals(requestedLanguage)) {
                return supported;
            }
        }

        return null;
    }

    @Override
    public void setLocale(HttpServletRequest request, HttpServletResponse response, Locale locale) {
        // Not used in this implementation
    }
}