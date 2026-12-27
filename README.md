# Basalt

[Recursos](#catálogo-de-recursos) · [Demonstração](#demonstração-no-studio) · [Uso local](#uso-local) · [Gráficos](#gráficos) · [English](#english) · [Example.lua](Example.lua) · [API](Library.d.luau) · [Testes](TESTAR.md)

![Basalt no Roblox Studio](assets/Basalt.jpg)

## Português

Basalt é um fork de interface do [Obsidian](https://github.com/deividcomsono/Obsidian), baseado no commit `9439493`. A janela usa três colunas como marca, uma barra na aba selecionada e uma régua abaixo do valor dos sliders. O tema inicial combina BuilderSans e RobotoMono.

### Catálogo de recursos

| Categoria | O que dá para fazer | Métodos principais |
| --- | --- | --- |
| Janela | Redimensionar, encaixar nas bordas e compactar a barra lateral | `CreateWindow`, `SetSnapping`, `SetCompact`, `SetSidebarWidth` |
| Navegação | Criar abas comuns, personalizadas, de chave e subabas | `AddTab`, `AddCustomTab`, `AddKeyTab`, `AddSubTab` |
| Organização | Separar controles em colunas, caixas recolhíveis e abas internas | `AddLeftGroupbox`, `AddRightGroupbox`, `AddLeftTabbox`, `AddRightTabbox` |
| Conteúdo condicional | Mostrar uma seção conforme o valor de outro controle | `AddDependencyBox`, `AddDependencyGroupbox`, `SetupDependencies` |
| Texto e ações | Inserir rótulos, divisores com título, botões e sub-botões | `AddLabel`, `AddDivider`, `AddButton` |
| Estados | Alternar opções com interruptores e caixas de seleção | `AddToggle`, `AddCheckbox`, `SetDisabled`, `SetVisible` |
| Valores | Editar texto e números, ajustar intervalos e formatar valores | `AddInput`, `AddSlider`, `SetValue` |
| Listas | Buscar opções, selecionar uma ou várias e separar grupos | `AddDropdown`, `DropdownDivider` |
| Complementos | Associar cor, transparência, atalho ou painel de ajustes a controles compatíveis | `AddColorPicker`, `AddKeyPicker`, `AddSettings` |
| Gráficos | Exibir linhas ou barras, limites, unidade e histórico de até 64 amostras | `AddChart`, `Push`, `SetValues` |
| Mídia | Mostrar imagem, vídeo, modelo 3D ou uma interface própria | `AddImage`, `AddVideo`, `AddViewport`, `AddUIPassthrough` |
| Avisos | Exibir notificações temporizadas, diálogos, dicas e menus de contexto | `Notify`, `AddDialog`, `AddTooltip`, `AddContextMenu` |
| Carregamento | Indicar progresso, trocar mensagens e mostrar erros | `CreateLoading`, `SetMessage`, `SetCurrentStep`, `ShowErrorPage` |
| Sobreposições | Arrastar rótulos e botões ou exibir FPS, ping e hora | `AddDraggableLabel`, `AddDraggableButton`, `AddDraggableImageButton`, `SetWatermarkVisibility` |
| Aparência | Ajustar escala, fonte, cantos, fundo e animações | `SetDPIScale`, `SetFont`, `SetCornerRadius`, `SetBackgroundImage`, `SetAnimations` |
| Eventos e limpeza | Reagir a mudanças, registrar conexões e encerrar a interface | `OnChanged`, `GiveSignal`, `OnUnload`, `Unload` |

Os métodos pertencem a objetos diferentes. Por exemplo, `Library:CreateWindow()` cria a janela, `Window:AddTab()` cria uma aba e `box:AddSlider()` adiciona um controle à caixa. Consulte [as assinaturas da API](Library.d.luau) para ver os parâmetros de cada método.

### Demonstração no Studio

Escolha um dos dois exemplos para iniciar.

- [Charts.lua](examples/Charts.lua) usa apenas a biblioteca. Pressione **Shift direito** para ocultar ou reabrir a janela.
- [Example.lua](Example.lua) apresenta mais componentes e integra os dois gerenciadores opcionais.

| Aba de Charts.lua | O que experimentar |
| --- | --- |
| Painel | Acompanhe FPS e tempo de quadro, ligue as métricas e altere o canal. |
| Controles | Troque o atalho, abra o seletor de cor e selecione várias camadas. |
| Avisos | Compare os quatro tipos de notificação e abra o diálogo de confirmação. |
| Aparência | Ajuste a escala e os cantos. O botão Descarregar encerra a interface. |

### Gerenciadores opcionais

- [ThemeManager](addons/ThemeManager.lua) inclui **27 temas**, verificação de contraste, temas personalizados e importação e exportação em JSON.
- [SaveManager](addons/SaveManager.lua) salva e restaura configurações, permite ignorar controles e define qual perfil carregar automaticamente.

A persistência em disco depende das funções de arquivo disponíveis no ambiente. No Studio, o exemplo completo permite experimentar os temas em memória.

### Uso local

Monte `Library.lua` como ModuleScript chamado `Library` e os dois gerenciadores como ModuleScripts dentro da pasta `addons`. Coloque [Example.lua](Example.lua) como LocalScript ao lado de Library em um contexto de cliente, por exemplo StarterPlayerScripts. Deixe `repo` vazio. Abra a aba Panel para testar notificações, diálogo e watermark. O exemplo oferece temas em memória quando faltam as funções de arquivo usadas pelos addons. Os ícones externos dependem do provedor configurado no Obsidian.

```lua
local Library = require(script.Parent.Library)
local Window = Library:CreateWindow({
    Title = "Basalt",
    Subtitle = "Painel 01",
    Footer = "0.2.0",
    Pattern = "Dots",
    ShowLogo = true,
    CornerMarks = true,
    ActiveMarker = true,
    TabButtonsStyle = { Indicator = true },
})
local box = Window:AddTab("Tela"):AddLeftGroupbox("Leitura")
box:AddDivider("Escala")
box:AddSlider("Scale", { Text = "Valor", Min = 0, Max = 100, Default = 40, Rounding = 0 })
Library:SetWatermarkVisibility(true)
Library:Notify({ Kind = "Info", Title = "Escala", Description = "40 / 100", Time = 4 })
```

### Gráficos

Use [Charts.lua](examples/Charts.lua) como LocalScript ao lado do ModuleScript Library. O exemplo mostra FPS por intervalo e o maior tempo de quadro em cada intervalo de aproximadamente 250 ms. Ao ocultar a janela ou mudar de aba, a coleta pausa. A escala automática se adapta às amostras visíveis. Use Min e Max para fixar os limites.

```lua
-- Continue o exemplo anterior usando a mesma caixa.
local chart = box:AddChart("Latency", {
    Mode = "Line", -- ou "Bars"
    Unit = "ms", Capacity = 32, Decimals = 1,
    Values = { 14, 18, 12, 13, 16 },
})
chart:Push(15.4)
chart:SetValues({}) -- limpa a série
```

Cada gráfico armazena de 2 a 64 amostras. Use um identificador exclusivo por controle. O gráfico não inicia um loop próprio. O exemplo cria uma única conexão gerenciada pela biblioteca para os dois gráficos.

### Opções

| Campo | Uso |
| --- | --- |
| ShowLogo / Icon | false oculta a marca. Um ícone informado tem prioridade. |
| Subtitle | String vazia remove a segunda linha. |
| ActiveMarker / TabButtonsStyle.Indicator | Desligue separadamente o marcador no cabeçalho e a barra lateral. |
| CornerMarks | false remove os cantos decorativos das caixas. |
| Pattern | None, Grid, Dots ou Hatch. O padrão é None. |
| Notify.Kind | Info, Success, Warning ou Error. Omita para o formato original. |
| SetWatermarkVisibility | true inicia as leituras, false oculta e desconecta. SetWatermark(texto) seleciona texto manual. |
| LoadingIconTweenTime | Zero por padrão. Valores positivos reativam a rotação antiga. |

Use `Library:Unload()` ao encerrar. Os controles de cor continuam mostrando o espectro e a cor escolhida. O tema Default é monocromático. O Default anterior se chama Obsidian. Os novos presets são Slate, Lichen, Copper, Fjord, Oxblood, Sand, Ink e Ash. [Verificação de contraste](VERIFICACAO.md).

### Distribuição

Este checkout é local. Depois de publicar em uma conta autorizada, preencha apenas `repo` no exemplo com a raiz raw do fork, terminada em barra. O exemplo passa a raiz à biblioteca para os PNGs. Sem a raiz, a biblioteca usa os IDs de imagem originais. O carregador remoto herdado exige um ambiente que ofereça HTTP e carregamento dinâmico. Para o uso normal no Studio, use ModuleScripts. A publicação e o registro de pacotes não estão configurados.

## English

### Feature guide

| Area | Included |
| --- | --- |
| Layout | Resizable windows, snapping, compact sidebar, tabs, subtabs, groupboxes and conditional sections |
| Controls | Buttons, labels, dividers, toggles, checkboxes, sliders, inputs, searchable dropdowns, color and key pickers |
| Data and media | Line and bar charts, images, videos, 3D viewports and custom UI |
| Feedback | Notifications, dialogs, tooltips, context menus, loading screens and a draggable watermark |
| Appearance | DPI scaling, fonts, corners, animations, patterns and 27 built-in themes |
| Optional managers | Theme and configuration JSON, contrast checks and automatic profile loading where file access is available |

Press **Right Shift** in the chart demo to toggle the window. Explore Painel for live charts, Controles for inputs, Avisos for notifications and Aparência for scaling and cleanup.

Use [Charts.lua](examples/Charts.lua) as a LocalScript next to Library. AddChart accepts Line or Bars. Push appends a finite value to a bounded history and SetValues replaces it. The example samples average FPS and peak frame duration roughly four times per second while its tab is visible.

Basalt is a UI fork of Obsidian at `9439493`. It keeps the original controls, managers and method names. The default skin uses grayscale surfaces, BuilderSans labels and RobotoMono readouts. The code above is a minimal client example.

Place the Library ModuleScript beside the Example LocalScript, with ThemeManager and SaveManager under a sibling addons folder. Leave `repo` empty for local use. If the fork is published, set `repo` to its raw root with a trailing slash in environments supporting the original dynamic loader. Local clients without filesystem functions use in-memory themes. External icons depend on the upstream provider.

Use the Panel tab to preview notifications and dialogs. Set ShowLogo, CornerMarks, ActiveMarker and TabButtonsStyle.Indicator independently. An empty Subtitle removes the second line. Pattern accepts None, Grid, Dots and Hatch. Notify accepts an optional Kind of Info, Success, Warning or Error. SetWatermarkVisibility starts or stops the live readout. SetWatermark switches to manual text. Call Library:Unload() when done.

The previous default is available as Obsidian. The eight additional presets retain the original theme file format. Static checks do not establish in-game layout, input or cleanup behavior. See [manual checks](TESTAR.md) and the [upstream API guide](https://docs.mspaint.cc/obsidian).

## Créditos / Credits

[Obsidian](https://github.com/deividcomsono/Obsidian) by deividcomsono · [LinoriaLib](https://github.com/mstudio45/LinoriaLib) · [MIT](LICENSE) · Copyright (c) 2025 deividcomsono.
