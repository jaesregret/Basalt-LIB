local Library = require(script.Parent.Library)
local Window = Library:CreateWindow({
    Title = "Basalt",
    Subtitle = "Monitor do cliente",
    Footer = "BASALT   /   0.2.0",
    Size = UDim2.fromOffset(824, 548),
    Center = true,
    ShowCustomCursor = false,
    Pattern = "None",
    Animations = { TabSwitch = true, Dropdown = true, Groupbox = true, ToggleWindow = true, ColorPicker = true },
})
local panel = Window:AddTab("Painel")
local inputs = Window:AddTab("Controles")
local alerts = Window:AddTab("Avisos")
local view = Window:AddTab("Aparência")
local rate = panel:AddLeftGroupbox("Taxa de quadros")
local frame = panel:AddRightGroupbox("Tempo de quadro")
local fps = rate:AddChart("Rate", { Unit = "FPS", StartLabel = "−8 s", EndLabel = "agora", Capacity = 33 })
local ms = frame:AddChart(
    "Frame",
    { Mode = "Bars", Unit = "ms", Decimals = 1, StartLabel = "−8 s", EndLabel = "pico", Capacity = 32 }
)
local elapsed, frames, peak = 0, 0, 0
Library:GiveSignal(game:GetService("RunService").RenderStepped:Connect(function(dt)
    if not Library.Toggled or Library.ActiveTab ~= panel then
        elapsed, frames, peak = 0, 0, 0
        return
    end
    elapsed += dt
    frames += 1
    peak = math.max(peak, dt)
    if elapsed >= 0.25 then
        fps:Push(frames / elapsed)
        ms:Push(peak * 1000)
        elapsed, frames, peak = 0, 0, 0
    end
end))
local left = panel:AddLeftGroupbox("Monitor")
local right = panel:AddRightGroupbox("Leitura")
left:AddToggle("Live", {
    Text = "Exibir métricas",
    Default = false,
    Callback = function(value)
        Library:SetWatermarkVisibility(value)
    end,
})
left:AddCheckbox("Trace", { Text = "Marcar amostras", Default = true })
left:AddSlider("Level", { Text = "Intensidade", Min = 0, Max = 100, Default = 64, Rounding = 0, Suffix = "%" })
right:AddDropdown("Channel", { Text = "Canal", Values = { "Principal", "Auxiliar", "Retorno" }, Default = 1 })
right:AddInput("Name", { Text = "Identificação", Default = "Estação 01", Finished = true })
right:AddButton({
    Text = "Aplicar",
    Func = function()
        Library:Notify({ Kind = "Success", Title = "Aplicado", Description = Library.Options.Name.Value, Time = 3 })
    end,
})
local keys = inputs:AddLeftGroupbox("Atalhos")
keys:AddLabel("Abrir painel"):AddKeyPicker("Shortcut", { Default = "RightShift", NoUI = true })
Library.ToggleKeybind = Library.Options.Shortcut
keys:AddDivider("Amostra")
keys:AddLabel("Cor"):AddColorPicker("Sample", { Default = Library.Scheme.AccentColor })
local selection = inputs:AddRightGroupbox("Seleção")
selection:AddDropdown(
    "Layers",
    { Text = "Camadas", Values = { "Grade", "Pontos", "Linhas" }, Multi = true, Default = { "Grade" } }
)
selection:AddToggle("Locked", { Text = "Bloqueado", Disabled = true })
local notes = alerts:AddLeftGroupbox("Notificações")
for _, kind in { "Info", "Success", "Warning", "Error" } do
    notes:AddButton({
        Text = kind,
        Func = function()
            Library:Notify({ Kind = kind, Title = kind, Description = "Teste do painel", Time = 4, Closable = true })
        end,
    })
end
alerts:AddRightGroupbox("Confirmação"):AddButton({
    Text = "Abrir diálogo",
    Func = function()
        Window:AddDialog(
            "Demo",
            {
                Title = "Revisão",
                Description = "Conferir a leitura do painel.",
                FooterButtons = { Close = { Title = "Fechar", Variant = "Primary" } },
            }
        )
    end,
})
local layout = view:AddLeftGroupbox("Escala")
layout:AddSlider("Scale", {
    Text = "DPI",
    Min = 75,
    Max = 125,
    Default = 100,
    Rounding = 0,
    Suffix = "%",
    Callback = function(value)
        Library:SetDPIScale(value)
    end,
})
layout:AddSlider("Corners", {
    Text = "Cantos",
    Min = 0,
    Max = 8,
    Default = 3,
    Rounding = 0,
    Callback = function(value)
        Window:SetCornerRadius(value)
    end,
})
view:AddRightGroupbox("Sessão"):AddButton({
    Text = "Descarregar",
    Func = function()
        Library:Unload()
    end,
})
print("BasaltLab: pronto")
