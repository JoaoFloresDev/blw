"""60 ASO-optimized headlines for the BLW A/B PPO experiment.

Each headline is a string with one **highlighted** segment that becomes the
underlined ASO keyword in the rendered image.

Structure: HEADLINES[treatment][locale] -> list[str] of length 5
(one per slot: Home, Foods, Diary, FirstTime, Tips).
"""

SLOTS = ["home", "foods", "diary", "firsttime", "tips"]
LOCALES = ["en-US", "pt-BR", "es-ES", "es-MX"]
TREATMENTS = ["A", "B", "C"]

HEADLINES = {
    "A": {
        "en-US": [
            "Track your baby's **first foods**",
            "Discover 100+ **baby foods**",
            "Log every meal in your **food diary**",
            "Add every **first food**",
            "Learn **BLW** the safe way",
        ],
        "pt-BR": [
            "Acompanhe a **introdução alimentar**",
            "Descubra +100 **comidas de bebê**",
            "Anote tudo no **diário alimentar**",
            "Adicione cada **primeiro alimento**",
            "Aprenda **BLW** com segurança",
        ],
        "es-ES": [
            "Sigue la **alimentación complementaria**",
            "Descubre +100 **comidas de bebé**",
            "Anota cada comida en tu **diario**",
            "Añade cada **primer alimento**",
            "Aprende **BLW** con seguridad",
        ],
        "es-MX": [
            "Sigue la **alimentación complementaria**",
            "Descubre +100 **comidas de bebé**",
            "Anota cada comida en tu **diario**",
            "Añade cada **primer alimento**",
            "Aprende **BLW** con seguridad",
        ],
    },
    "B": {
        "en-US": [
            "Your baby's **food journey**",
            "Every **food**, age by age",
            "Never forget a **meal** again",
            "Tiny **firsts**, big memories",
            "Feed with **confidence**",
        ],
        "pt-BR": [
            "A **jornada alimentar** do seu bebê",
            "Cada **alimento**, no tempo certo",
            "Cada **refeição** registrada",
            "Pequenas **primeiras vezes**, grandes lembranças",
            "Alimente com **tranquilidade**",
        ],
        "es-ES": [
            "El viaje **alimentario** de tu bebé",
            "Cada **alimento**, a su edad",
            "Cada **comida** recordada",
            "Pequeñas **primeras veces**, grandes recuerdos",
            "Alimenta con **confianza**",
        ],
        "es-MX": [
            "El viaje **alimentario** de tu bebé",
            "Cada **alimento**, a su edad",
            "Cada **comida** recordada",
            "Pequeñas **primeras veces**, grandes recuerdos",
            "Alimenta con **confianza**",
        ],
    },
    "C": {
        "en-US": [
            "Complete **BLW** tracker",
            "100+ foods, by **age**",
            "Daily **food log** for every meal",
            "**First-time** food tracker",
            "**Allergens** & safety guides",
        ],
        "pt-BR": [
            "Rastreador completo de **BLW**",
            "+100 alimentos, filtrados por **idade**",
            "**Diário alimentar** completo",
            "Rastreie cada **primeiro alimento**",
            "Guia de **alergênicos** e segurança",
        ],
        "es-ES": [
            "Rastreador **BLW** completo",
            "+100 alimentos, por **edad**",
            "**Diario** completo, día a día",
            "Rastrea cada **primer alimento**",
            "Guía de **alérgenos** y seguridad",
        ],
        "es-MX": [
            "Rastreador **BLW** completo",
            "+100 alimentos, por **edad**",
            "**Diario** completo, día a día",
            "Rastrea cada **primer alimento**",
            "Guía de **alérgenos** y seguridad",
        ],
    },
}

# Mapping slot -> source PNG filename in blw_screens/
SLOT_PNG = {
    "home":      "0x0ss (4).png",
    "foods":     "0x0ss.png",
    "diary":     "0x0ss (3).png",
    "firsttime": "0x0ss (1).png",
    "tips":      "0x0ss (2).png",
}
