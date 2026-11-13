-- =========================================================================================
--  GESTOR DE IDIOMAS (LOCALES) / LANGUAGE MANAGER
--  Zyra Store
-- =========================================================================================

-- [ES] Aquí se almacenarán todas las traducciones | [EN] All translations will be stored here
Locales = {}

-- [ES] Configuración de escalabilidad de idiomas | [EN] Language scalability configuration
Config.AvailableLocales = {
    ['en'] = { _locale = 'en', localeName = 'English',      rtl = false },
    ['es'] = { _locale = 'es', localeName = 'Español (ES)', rtl = false },
    ['mx'] = { _locale = 'es', localeName = 'Español (LATAM)', rtl = false, fallback = 'es' },
    ['pt'] = { _locale = 'pt', localeName = 'Português (PT)', rtl = false },
    ['br'] = { _locale = 'pt', localeName = 'Português (BR)', rtl = false, fallback = 'pt' },
    ['fr'] = { _locale = 'fr', localeName = 'Français',      rtl = false },
    ['de'] = { _locale = 'de', localeName = 'Deutsch',       rtl = false },
    ['ru'] = { _locale = 'ru', localeName = 'Русский',       rtl = false },
    ['pl'] = { _locale = 'pl', localeName = 'Polski',        rtl = false },
    ['tr'] = { _locale = 'tr', localeName = 'Türkçe',        rtl = false },
    ['it'] = { _locale = 'it', localeName = 'Italiano',      rtl = false },
    ['zh'] = { _locale = 'zh', localeName = '中文 (简体)',    rtl = false },
    ['ar'] = { _locale = 'ar', localeName = 'العربية',       rtl = true  }, -- RTL
    ['ko'] = { _locale = 'ko', localeName = '한국어',        rtl = false },
    ['th'] = { _locale = 'th', localeName = 'ไทย',           rtl = false },
}

-- [ES] Función auxiliar para obtener la traducción correcta con fallbacks
-- [EN] Helper function to get the correct translation with fallbacks
function _U(str, ...)
    local lang = Config.Locale or 'en'
    
    -- Si el idioma existe en los Locales cargados
    if Locales[lang] and Locales[lang][str] then
        if select('#', ...) > 0 then
            return string.format(Locales[lang][str], ...)
        end
        return Locales[lang][str]
    end
    
    -- Fallback 1: Buscar en el idioma de fallback definido en AvailableLocales (ej: mx -> es)
    local langConfig = Config.AvailableLocales[lang]
    if langConfig and langConfig.fallback then
        local fallbackLang = langConfig.fallback
        if Locales[fallbackLang] and Locales[fallbackLang][str] then
            if select('#', ...) > 0 then
                return string.format(Locales[fallbackLang][str], ...)
            end
            return Locales[fallbackLang][str]
        end
    end
    
    -- Fallback 2: Buscar en Inglés ('en') por defecto
    if lang ~= 'en' and Locales['en'] and Locales['en'][str] then
        if select('#', ...) > 0 then
            return string.format(Locales['en'][str], ...)
        end
        return Locales['en'][str]
    end
    
    -- Si no existe en ningún lado
    return 'Translation missing: ' .. str
end
