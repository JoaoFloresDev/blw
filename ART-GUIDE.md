# ART-GUIDE — BLW (Baby Led Weaning)

> Guia de direção de arte do app. **Todo produtor de arte lê isto ANTES de gerar ou compor qualquer imagem**
> (ícone, splash, onboarding, estado vazio, paywall, prints da loja, vídeo social) e segue à risca.
> Regra e formato: `_GambitStudio/spec/art-direction.md`. Oráculo: `_GambitStudio/scripts/art/art_guide_check.py`.
> Dono do arquivo: `app-artist` (cria/atualiza). Os outros fluxos LEEM; mudança de paleta nasce no código
> do app e só depois entra aqui.

- **Esquema de cor:** light — fixo (`themeMode: ThemeMode.light` em `blw/lib/main.dart:116`, `brightness: Brightness.light` em `blw/lib/main.dart:145`).
- **Fonte da paleta:** `blw/lib/main.dart:87-97` (`AppColors`, app Flutter). Hex aqui = hex do código. As cores `art-*` são derivadas: medidas nas ilustrações já instaladas, que o João aprovou em 09/12/2026 ("as artes dos dois que tem hoje são boas"), com o arquivo na coluna Fonte.
- **Última leitura do código:** 2026-12-09 (commit `028b05e`, branch `feature/b33-feedback`).

## 1. Paleta

| Papel | Hex | Fonte no código | Uso na arte |
|---|---|---|---|
| `background` | `#F2F2F7` | `blw/lib/main.dart:91` `AppColors.background` | fundo das telas; fundo de composição das peças com alpha fora do onboarding |
| `surface` | `#FFFFFF` | `blw/lib/main.dart:92` `AppColors.cardBackground` | cartões; botão do onboarding; moldura de polaroid dentro da arte |
| `primary` | `#34C759` | `blw/lib/main.dart:88` `AppColors.primary` | verde de marca: CTA, cartão do topo da home, fundo da splash |
| `accent` | `#FF9500` | `blw/lib/main.dart:90` `AppColors.secondary` (= `ColorScheme.secondary`, `main.dart:151`) | laranja: selo PRO, alérgenos, detalhe quente; nunca fundo inteiro |
| `text-on-bg` | `#1C1C1E` | `blw/lib/main.dart:93` `AppColors.textPrimary` | texto sobre o fundo |
| `text-on-primary` | `#FFFFFF` | `blw/lib/main.dart:228` (rótulo do `ElevatedButton` sobre `primary`) | texto sobre o verde — **2,22:1, reprova** (ver §8 #1) |
| `primary-light` | `#E8F8EB` | `blw/lib/main.dart:89` `AppColors.primaryLight` | fundo de selo/ícone verde claro |
| `text-secondary` | `#8E8E93` | `blw/lib/main.dart:94` `AppColors.textSecondary` | texto de apoio |
| `onboarding-top` | `#3FD168` | `blw/lib/screens/onboarding_screen.dart:253` (1ª cor do gradiente) | canto de cima-esquerda do onboarding e do paywall |
| `onboarding-mid` | `#2BB554` | `blw/lib/screens/onboarding_screen.dart:253` (2ª cor) | meio do gradiente: é onde a arte do onboarding fica |
| `brand-deep` | `#1B9A43` | `blw/lib/screens/onboarding_screen.dart:253` (3ª cor; fundo do paywall `paywall_view.dart:194`) | canto de baixo-direita do onboarding; texto do botão branco |
| `print-bg` | `#15A04D` | `screenshots-tool/Sources/BLWScreenshots/main.swift:294` `blwTheme.baseColor` | fundo sólido dos prints da loja |
| `print-headline` | `#FFFFFF` | `screenshots-tool/Sources/BLWScreenshots/main.swift:301` `headlineTop` | título dos prints — **3,41:1, abaixo de 7** (ver §8 #2) |
| `art-sage` | `#9BB878` | medido em `blw/assets/images/home_hero.png` | verde macio: roupa do bebê, folhas, brócolis claro |
| `art-leaf-pale` | `#C3CFA0` | medido em `blw/assets/images/recipes_hero.png` | verde pálido: panela, mancha de fundo, folha clara |
| `art-forest` | `#396140` | medido em `blw/assets/images/onb3.png` | verde fundo: cabelo do bebê do onboarding, moldura do celular, sombra do brócolis (detalhe) |
| `art-peach` | `#F8A664` | medido em `blw/assets/images/home_hero.png` | pele (pêssego quente) e bochecha um tom acima |
| `art-carrot` | `#F4842B` | medido em `blw/assets/images/onb2.png` | laranja de comida: cenoura, batata-doce, colher laranja |
| `art-banana` | `#F9CE58` | medido em `blw/assets/images/onb2.png` | amarelo de comida: banana, milho, estrela |
| `art-butter` | `#F4F3B5` | medido em `blw/assets/images/onb3.png` | amarelo-manteiga pálido: a mancha orgânica atrás do sujeito |
| `art-cream` | `#FEF3CD` | medido em `blw/assets/images/home_hero.png` | creme: bandeja do cadeirão, tigela, babador |
| `art-wood` | `#CA8B56` | medido em `blw/assets/images/onb2.png` | madeira clara: prato, colher, cadeirão |
| `art-wood-deep` | `#A95E1E` | medido em `blw/assets/images/home_hero.png` | madeira funda: pernas e sombra do cadeirão |
| `art-cocoa` | `#6D3C1D` | medido em `blw/assets/images/home_hero.png` | marrom: cabelo castanho, linha de detalhe (pouco) |

**Contraste (WCAG, medido pelo script):** `text-on-bg`/`background` 15,25:1 · `text-on-bg`/`surface` 17,01:1 ·
`text-on-primary`/`primary` **2,22:1 (FALHA, mín. 4,5)** · `print-headline`/`print-bg` **3,41:1 (FALHA, mín. 7)**.
Referência: branco sobre `brand-deep` `#1B9A43` dá 3,65:1; `text-on-bg` `#1C1C1E` sobre `primary` dá 7,7:1.

**Uma família:** verde de marca + laranja/amarelo de comida + madeira. O laranja `#FF9500` é o `secondary` do tema e
aparece no app inteiro (26 usos em `blw/lib`), então é papel, não cor perdida. Azul `#007AFF`, roxo `#AF52DE`,
índigo `#5856D6` e rosa `#FF2D55` do código (categorias e dicas) NÃO são papel de arte (ver §8 #5).

**Proibido:** deepPurple genérico; azul, roxo, rosa, vermelho, cinza ou preto como cor dominante de uma peça; verde
neon dentro da ilustração (o `primary` `#34C759` é do fundo e da UI, a arte usa os verdes macios `art-*` pra não
sumir no gradiente); uma cor por print; sombra colorida (só `.black.opacity`); qualquer peça escura (o app é light).

## 2. Forma e formato

- **Preenchimento:** formas CHEIAS, redondas e orgânicas, separadas por cor. Sem contorno escuro em volta do sujeito; só algumas linhas finas de detalhe num tom mais fundo da própria cor (veio da madeira, dobra da roupa, olhos e boca).
- **Cantos:** tudo arredondado — 12 pt botões (`main.dart:232`), 16 pt o botão do onboarding (`onboarding_screen.dart`), círculos atrás da arte do onboarding (196 pt e 164 pt, branco a 13% e 20%). A arte não tem quina viva.
- **Traço:** sem contorno; linha de detalhe ≤ 1% da largura da peça.
- **Gradiente:** ilustração chapada com sombreado bem suave do mesmo matiz (como `onb2.png` e `home_hero.png`); nunca 3D, nunca massinha, nunca brilho glossy. O único gradiente de tela é o verde do onboarding/paywall, diagonal de cima-esquerda pra baixo-direita: `#3FD168` → `#2BB554` → `#1B9A43`.
- **Luz:** de cima, suave; a peça pode ter UMA mancha orgânica pálida atrás do sujeito (`art-butter` ou `art-leaf-pale`), que é o que solta a arte do gradiente verde.
- **Profundidade/sombra:** só `.black.opacity(...)` no código; nada de sombra projetada dentro da ilustração.
- **Margens / área segura por asset:** ilustração do app: canvas 600×600 com alpha real, o sujeito (com a mancha) ocupa ~90-100% do canvas, porque a tela mostra o PNG a 188 pt dentro do círculo de 196 pt (`onb2.png` ocupa 600×480, `onb3.png` 578×589); o original do GPT fica a 1024 em `art/<data>_custom/`. Ícone: motivo em ~60-70% do tile. Print: conteúdo no centro 70% de cada quinto. Vídeo social: nada essencial nos 480 px de baixo, 140 px da direita, acima de y=130.

## 3. O motivo

- **Motivo do ícone:** um bebê sorridente segurando um brócolis e uma cenoura atrás de um prato dividido com comida, garfo e colher de madeira (`blw/ios/Runner/Assets.xcassets/AppIcon.appiconset/ios-marketing.png`).
- **O que se repete no app:** o bebê feliz comendo sozinho (cadeirão, mãozinha segurando a comida), a madeira (prato, colher, cadeirão) e a comida em pedaços que o bebê pega (brócolis, cenoura, banana, abacate, batata-doce).
- **Reuso:** splash = bebê no cadeirão com alpha real (`LaunchImage.imageset`) sobre `primary` · herói do paywall = bebê alcançando a estrela (`paywall_hero.png`) · onboarding = 1 objeto ou cena por tela, sem repetir (prato de madeira com comida `onb2.png`; celular fotografando o bebê `onb3.png`; bebê pegando a comida com a mão `onb_recipes.png`) · home = bebê no cadeirão de madeira (`home_hero.png`) · estados vazios = a louça vazia (tigela, prato) com um ramo verde · fundo dos prints = `print-bg` sólido, a arte aparece dentro das telas · vídeo social = ícone no CTA final.

## 4. Prefixo de estilo das ilustrações (verbatim em TODO prompt de GPT)

```
Flat 2D vector illustration for a baby food app, warm and cozy, soft rounded organic shapes, flat colors with only very subtle soft same-hue shading, no 3D, no clay, no glossy highlights, no drop shadows, no dark outline around the shapes (shapes are separated by color, with only a few thin detail lines in a deeper tone of the same color). Palette strictly: soft sage green #9BB878, pale leaf green #C3CFA0, deep forest green #396140 (small details only), warm peach skin #F8A664, carrot orange #F4842B, banana yellow #F9CE58, pale butter yellow #F4F3B5, cream #FEF3CD, light wood #CA8B56, deep wood #A95E1E, cocoa brown #6D3C1D (small details only); no blue, no purple, no pink, no red, no grey, no black, no neon green. Every person, baby or character has a friendly cute cartoon face: closed happy curved eyes (or simple dot eyes), a small open smile, round rosy-peach cheeks; never a blank or faceless face, never a silhouette, never photorealistic. One clear subject, centered, large in the frame with a small even margin, the subject does not touch the borders; at most one soft pale butter-yellow organic blob behind the subject and a few tiny sparkles or leaves. Solid uniform pure white (#FFFFFF) background with nothing on it, no shadow on the background, no white outline or sticker border around the subject. No text, no words, no letters, no numbers, no logos, no UI text. Subject:
```

Gerar com `gen_image.py --model gpt-image-2 --bg opaque --size 1024x1024 --quality high` e tirar o fundo branco com
`scripts/ai/key.py` (alpha real). `--bg transparent` não existe no `gpt-image-2`: a API devolve 400 "Transparent
background is not supported for this model" (testado em 09/12/2026). Depois do key, conferir a borda sobre o gradiente
verde (halo claro de 1 px some com 1 px de erosão do alpha). A peça final do app é o original com alpha reduzido pra
600×600 (`sips -z 600 600`).

## 5. Spec por asset

| Asset | Arquivo (padrão) | Tamanho | Alpha | Fundo | Papéis |
|---|---|---|---|---|---|
| Ícone | `*AppIcon.appiconset/ios-marketing.png` · `art/icon-*/[A-Z].png` | 1024×1024 | não | full-bleed opaco, sem canto arredondado | todos |
| Splash (LaunchImage) | `*LaunchImage.imageset/*.png` | ≥ 250 | sim | sobre `primary` (`LaunchScreen.storyboard:31`) | `art-sage` `art-leaf-pale` `art-forest` `art-peach` `art-carrot` `art-banana` `art-butter` `art-cream` `art-wood` `art-wood-deep` `art-cocoa` `surface` `primary-light` |
| Herói do onboarding | `blw/assets/images/onb*.png` | 600×600 | sim | sobre o gradiente `onboarding-top` → `onboarding-mid` → `brand-deep` | `art-sage` `art-leaf-pale` `art-forest` `art-peach` `art-carrot` `art-banana` `art-butter` `art-cream` `art-wood` `art-wood-deep` `art-cocoa` `surface` `primary-light` |
| Estado vazio | `blw/assets/images/*empty*.png` | 600×600 | sim | sobre `background` | `art-sage` `art-leaf-pale` `art-forest` `art-peach` `art-carrot` `art-banana` `art-butter` `art-cream` `art-wood` `art-wood-deep` `art-cocoa` `surface` `primary-light` |
| Herói do paywall | `blw/assets/images/paywall*.png` | 600×600 | sim | sobre o gradiente do paywall (igual ao do onboarding) | `art-sage` `art-leaf-pale` `art-forest` `art-peach` `art-carrot` `art-banana` `art-butter` `art-cream` `art-wood` `art-wood-deep` `art-cocoa` `surface` `primary-light` |
| Herói de tela | `blw/assets/images/*_hero.png` | 600×600 | sim | sobre `primary` (cartão da home) ou `background` | `art-sage` `art-leaf-pale` `art-forest` `art-peach` `art-carrot` `art-banana` `art-butter` `art-cream` `art-wood` `art-wood-deep` `art-cocoa` `surface` `primary-light` |
| Original do GPT com alpha | `art/*_custom/keyed/*.png` | ≥ 1024 | sim | transparente (o `raw/` é o original de fundo branco, não se confere) | `art-sage` `art-leaf-pale` `art-forest` `art-peach` `art-carrot` `art-banana` `art-butter` `art-cream` `art-wood` `art-wood-deep` `art-cocoa` `surface` `primary-light` |
| Print da loja (só imagem) | `*APP_IPHONE_67/*.png` · `*APP_IPHONE_65/*.png` | 1320×2868 · 1284×2778 | não | `print-bg` sólido; título `print-headline` | todos |
| Vídeo social TikTok/Reels (não é loja) | `*video-pipeline/*/cover*.png` | 1080×1920 | não | `print-bg`/`brand-deep`; acento `accent` | todos |

**A página da App Store é só print — nunca App Preview (vídeo) nos screenshots** (João 04/12/2026: "na app store
é só print, sem vídeo nos screenshots"). Vídeo existe só como social (TikTok/Reels, `video-builder`).

## 6. Faça / Não faça

| Faça | Não faça (falha real) |
|---|---|
| Flat 2D quente, formas cheias e redondas, como `onb2.png` e `onb3.png` ("as artes dos dois que tem hoje são boas", João 09/12/2026) | 3D de massinha ou brilho glossy numa ilustração de tela (isso é dos botões `btn_*`/`tab_*`, outra família) |
| Bebê e adulto com carinha: olhos fechados felizes ou de ponto, sorriso, bochecha | Gente sem rosto ou silhueta ("coloca uma carinha", 31/10/2026) |
| Arte sem nenhum texto; texto vem do `l10n` | Letra, número ou pseudo-texto dentro da imagem |
| Alpha real, conferido sobre o gradiente verde `#3FD168` → `#1B9A43` | Halo branco ou fundo branco em volta do sujeito (no verde aparece na hora) |
| Mancha pálida (`art-butter`) atrás do sujeito quando ele tem verde | Sujeito verde solto direto no gradiente verde (some) |
| Um assunto por tela do onboarding, sem repetir (prato · celular · bebê pegando a comida) | Três vezes o mesmo bebê no cadeirão |
| Verdes macios `art-*` dentro da ilustração | Verde neon `#34C759` como cor da roupa ou da comida |

## 7. Folha de referência

Montada por `art_guide_check.py sheet <app-dir>` → `art/ART-GUIDE_sheet.png`. Caminhos relativos ao app.

- ícone: `blw/ios/Runner/Assets.xcassets/AppIcon.appiconset/ios-marketing.png`
- splash: `blw/ios/Runner/Assets.xcassets/LaunchImage.imageset/LaunchImage@3x.png` sobre `#34C759`
- peça: `blw/assets/images/onb2.png` sobre `#2BB554` — Onboarding: prato
- peça: `blw/assets/images/onb3.png` sobre `#2BB554` — Onboarding: fotos
- peça: `blw/assets/images/onb_recipes.png` sobre `#2BB554` — Onboarding: receitas (09/12/2026)
- peça: `blw/assets/images/home_hero.png` sobre `#34C759` — Home
- peça: `blw/assets/images/paywall_hero.png` sobre `#2BB554` — Paywall

## 8. Incoerências abertas (09/12/2026)

Só registro; nenhuma é corrigida por este guia (app em produção: entra quando o app for mexido por motivo próprio).

| # | O quê (hoje) | Correção | Fluxo dono |
|---|---|---|---|
| 1 | Rótulo branco sobre `primary` `#34C759` nos botões (`main.dart:226-228`): 2,22:1 < 4,5 | rótulo `#1C1C1E` (7,7:1) ou preenchimento `brand-deep` com branco (3,65:1, ainda abaixo) | código do app |
| 2 | Título branco dos prints sobre `print-bg` `#15A04D`: 3,41:1 < 7 | verde mais fundo no `blwTheme.baseColor` quando o set de prints for refeito | /code-driven-prints · /panorama-ppo |
| 3 | Splash com o nome "BLW Baby" em texto (`LaunchScreen.storyboard:23`) | splash só com a arte (`spec/launch-screen.md`: nunca o nome do app) | código do app (storyboard) |
| 4 | Duas famílias de arte no app: ilustrações flat 2D (`onb*`, `*_hero`, `*empty*`) e ícones 3D de massinha (`btn_*.png`, `tab_*.png`); `btn_recipes.png` tem um livro roxo | os botões seguem como estão; arte nova de tela é sempre flat 2D deste guia | app-artist |
| 5 | Azul, roxo, índigo e rosa do iOS no código (`tips_screen.dart`, `recipes_screen.dart`, `food_detail_screen.dart`; 29 usos) fora da família verde/laranja | cores de categoria: conferir tela a tela quando forem mexidas; não entram em arte | código do app (ux-decider) |
| 6 | Ícone com as letras "BLW" e contorno marrom, estilo cartoon diferente das ilustrações flat | só por teste A/B de ícone com OK do João | app-artist modo `icon` + PPO |
| 7 | Ilustrações do app a 600×600, abaixo do padrão ≥ 1024 do lab | aceito: a tela mostra a 188 pt (564 px @3x); o original 1024 da peça nova fica em `art/<data>_custom/` | app-artist |
| 8 | `tips_hero.png` reprova no `check`: cabelo quase preto `#39361F` em 8% da peça (ΔE 16 do `art-forest`); as outras 9 ilustrações flat passam | cabelo em `art-cocoa` ou `art-forest` se a peça for refeita | app-artist |

## 9. Changelog

- 2026-12-09 — criado pelo `app-artist` a partir de `blw/lib/main.dart` @ `028b05e` (`AppColors`), do gradiente do onboarding (`onboarding_screen.dart:253`), do tema dos prints (`screenshots-tool/.../main.swift:294`) e das ilustrações instaladas (`onb2`, `onb3`, `recipes_hero`, `home_hero`, `empty_diary`, `paywall_hero`), que deram os papéis `art-*` e o prefixo do §4. Peça nova do dia: `blw/assets/images/onb_recipes.png` (tela de receitas do onboarding; original, prompt e acabamento em `art/2026-12-09_custom/`), `check` PASS junto de `onb2` e `onb3`. O prefixo do §4 pede fundo branco + `key.py` porque o `gpt-image-2` recusa `--bg transparent`.
